package kr.or.ddit.controller.chapt05;

import java.io.Writer;
import java.util.HashMap;
import java.util.Map;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import lombok.extern.slf4j.Slf4j;

@Controller
@Slf4j
@RequestMapping("/chapt05/test02")
public class Chapter05TestController {
	
	// 비동기 이벤트로 파일 데이터 전송 후 , 결과 출력을 위한 테스트 페이지
	@GetMapping("ajaxForm")
	public String testAjaxForm() {
		return "chapt05/test02/ajaxForm";
	}
	
	// 위 테스트 페이지에서 비동기 요청 시, 목적지로 사용할 메서드
	// 리턴 반환 타입, 요청을 받을 메서드 방식은 여러분들이 자유롭게 설정
	// 요청 URL : /chapt05/test02/upload 로 목적지 설정
	@PostMapping("/upload")
	@ResponseBody
	public ResponseEntity<Map<String, Object>> testUpload(MultipartFile file) {
		log.info("testUpload() 실행 ...!");
		String fileName =  file.getOriginalFilename();
		log.info("fileName : " + fileName);
		file.getContentType();
		log.info("getContentType : " + file.getContentType());
		Map<String, Object> fileMap= new HashMap<>();
		fileMap.put("fileName", fileName);
		fileMap.put("getContentType", file.getContentType());
		fileMap.put("fileSize", file.getSize());
		return new ResponseEntity<Map<String,Object>>(fileMap,HttpStatus.OK);
	}
}
