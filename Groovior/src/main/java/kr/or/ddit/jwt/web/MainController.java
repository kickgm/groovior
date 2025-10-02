package kr.or.ddit.jwt.web;

import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.*;

import com.github.gavlyukovskiy.boot.jdbc.decorator.flexypool.FlexyPoolProperties.Metrics.Reporter.Log;
import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.qrcode.QRCodeWriter;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;

import groovy.util.logging.Slf4j;
import kr.or.ddit.common.qrImage.QrNonceService;
import kr.or.ddit.common.qrImage.QrSigner;
import kr.or.ddit.employee.main.service.ICommuteService;
import kr.or.ddit.vo.attendance.WorkRcordVO;

import kr.or.ddit.jwt.service.IEmpService;

import lombok.RequiredArgsConstructor;

@CrossOrigin(origins="*")
@RestController
@RequestMapping("/api/react")
@RequiredArgsConstructor
@Slf4j
public class MainController {

  private final IEmpService service;         // 기존 로그인 서비스

	@Autowired
	private ICommuteService commuteService;
  
  // ★ QR 서명키는 application.yml 등에 보관
  @Value("${qr.secret:dev-secret-change-me}")
  private String qrSecret;

  // 개발용 인메모리 Nonce(120초)
  private final QrNonceService qrNonceService = new QrNonceService(120);

  private QrSigner signer() { return new QrSigner(qrSecret); }

  /* ===== (1) 현장 QR 이미지 생성 (모니터/키오스크) ===== */
  @GetMapping(value="/attendance/qr", produces=MediaType.IMAGE_PNG_VALUE)
  public @ResponseBody byte[] qr(@RequestParam String site) throws Exception {
    long ts = System.currentTimeMillis()/1000;
    String nonce = java.util.UUID.randomUUID().toString().substring(0,8);
    String data  = "site="+site+"|ts="+ts+"|nonce="+nonce;
    String sig   = signer().sign(data);
    String payload = "v=1|"+data+"|sig="+sig;

    // ✅ 인코딩 힌트: 여백(quiet zone) + 오류정정 + charset
    var hints = new java.util.EnumMap<EncodeHintType,Object>(EncodeHintType.class);
    hints.put(EncodeHintType.CHARACTER_SET, "UTF-8");
    hints.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.M); // L<M<Q<H
    hints.put(EncodeHintType.MARGIN, 2); // 기본 4 → 2로 줄여도 충분히 인식, 필요시 4로

    int size = 480; // 320 → 480~600 권장 (현장 모니터면 600)
    var writer = new com.google.zxing.qrcode.QRCodeWriter();
    var matrix = writer.encode(payload, com.google.zxing.BarcodeFormat.QR_CODE, size, size, hints);

    var baos = new java.io.ByteArrayOutputStream();
    com.google.zxing.client.j2se.MatrixToImageWriter.writeToStream(matrix, "PNG", baos);
    return baos.toByteArray();
  }

  /* ===== (2) 스캔 → 출근 처리 ===== */
  @PostMapping("/attendance/start")
  public ResponseEntity<?> start(@AuthenticationPrincipal Jwt jwt,
                                 @RequestBody Map<String,Object> body) {
    if (jwt == null) return ResponseEntity.status(401).build();
    String empNo = jwt.getSubject();
    System.out.println("body::::::::::::::::"+body);
    String qr  = (String) body.get("qr");
    Double lat = body.get("lat") instanceof Number ? ((Number) body.get("lat")).doubleValue() : null;
    Double lng = body.get("lng") instanceof Number ? ((Number) body.get("lng")).doubleValue() : null;
    if (qr == null) return ResponseEntity.badRequest().body(Map.of("error","missing_qr"));

    // "v=1|site=HQ-01|ts=...|nonce=...|sig=..."
    Map<String,String> p = new HashMap<>();
    for (String part : qr.split("\\|")) {
      int i = part.indexOf('=');
      if (i > 0) p.put(part.substring(0,i), part.substring(i+1));
    }
    String site = p.get("site");
    String tsStr = p.get("ts");
    String nonce = p.get("nonce");
    String sig = p.get("sig");
    if (site==null||tsStr==null||nonce==null||sig==null)
      return ResponseEntity.badRequest().body(Map.of("error","invalid_qr"));

    long now = System.currentTimeMillis()/1000;
    long ts;
    try { ts = Long.parseLong(tsStr); } catch (Exception e) {
      return ResponseEntity.badRequest().body(Map.of("error","invalid_ts"));
    }
    if (Math.abs(now - ts) > 90) // ±90초 유효
      return ResponseEntity.status(400).body(Map.of("error","expired"));

    // Nonce 재사용 불가(120초)
    if (!qrNonceService.consume(nonce))
      return ResponseEntity.status(409).body(Map.of("error","replay"));

    String data = "site="+site+"|ts="+ts+"|nonce="+nonce;
    if (!signer().verify(data, sig))
      return ResponseEntity.status(400).body(Map.of("error","bad_signature"));

    // (선택) 지오펜스 검증은 여기서 site 좌표와 lat/lng 비교하면 됨

    WorkRcordVO rec = commuteService.startWork(empNo); // 필요 시 site, lat/lng 전달하도록 시그니처 확장
    if (rec == null) return ResponseEntity.badRequest().body(Map.of("error","already_started"));
    return ResponseEntity.ok(rec);
  }

  /* ===== (3) 퇴근도 동일 구조로 만들고 싶으면 /attendance/end 추가 ===== */
}
