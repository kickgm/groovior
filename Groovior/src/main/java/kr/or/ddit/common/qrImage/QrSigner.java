package kr.or.ddit.common.qrImage;

import java.nio.charset.StandardCharsets;
import java.util.Base64;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

public class QrSigner {
  private final byte[] secret;
  public QrSigner(String secret) {
    this.secret = secret.getBytes(StandardCharsets.UTF_8);
  }
  public String sign(String data) {
    try {
      Mac mac = Mac.getInstance("HmacSHA256");
      mac.init(new SecretKeySpec(secret, "HmacSHA256"));
      byte[] raw = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
      return Base64.getUrlEncoder().withoutPadding().encodeToString(raw);
    } catch (Exception e) { throw new RuntimeException(e); }
  }
  public boolean verify(String data, String sig) { return sign(data).equals(sig); }
}

