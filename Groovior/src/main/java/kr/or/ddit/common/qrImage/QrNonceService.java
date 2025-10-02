package kr.or.ddit.common.qrImage;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

public class QrNonceService {
	  private final Map<String, Long> store = new ConcurrentHashMap<>();
	  private final long ttlMillis;

	  public QrNonceService(long ttlSeconds) { this.ttlMillis = ttlSeconds * 1000; }

	  /** 처음 쓰면 true(저장), 재사용이면 false */
	  public boolean consume(String nonce) {
	    long now = System.currentTimeMillis();
	    store.entrySet().removeIf(e -> now - e.getValue() > ttlMillis); // 만료 정리
	    return store.putIfAbsent(nonce, now) == null;
	  }
}
