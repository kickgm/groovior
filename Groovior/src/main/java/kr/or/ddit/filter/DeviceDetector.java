package kr.or.ddit.filter;

import java.util.Locale;

import jakarta.servlet.http.HttpServletRequest;
import kr.or.ddit.DeviceType;

public class DeviceDetector {
	  public static DeviceType detect(HttpServletRequest req){
		    String ua = String.valueOf(req.getHeader("User-Agent")).toLowerCase(Locale.ROOT);
		    if (ua.isEmpty()) return DeviceType.UNKNOWN;
		    if (ua.contains("bot") || ua.contains("spider") || ua.contains("crawl")) return DeviceType.BOT;

		    boolean isTablet = ua.contains("ipad") || ua.contains("tablet") || ua.contains("sm-t") || ua.contains("tab");
		    boolean isMobile = ua.contains("mobi") || ua.contains("iphone") || ua.contains("android");

		    if (isTablet) return DeviceType.TABLET;
		    if (isMobile) return DeviceType.MOBILE;
		    return DeviceType.DESKTOP;
		  }
}
