package kr.or.ddit.filter;

import java.io.IOException;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.web.filter.OncePerRequestFilter;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import kr.or.ddit.util.TokenProvider;
import lombok.extern.slf4j.Slf4j;

/*
 * TokenAuthenticationFilter는 OncePerRequestFilter를 상속받아 작성합니다.
 * OncePerRequestFilter는 하나의 요청당 단일 실행을 보장하는 것을 목표로 하는 필터 기본 클래스입니다.
 * HttpServletRequest와 HttpServletResponse 인수와 함께 doFilterInternal메소드를 제공합니다.
 */
@Slf4j
public class TokenAuthenticationFilter extends OncePerRequestFilter {

	private TokenProvider tokenProvider;

	public TokenAuthenticationFilter(TokenProvider tokenProvider) {
		this.tokenProvider = tokenProvider;
	}
	
	// 토큰 검증 시 사용할 토큰 KEY와 식별자
	private final static String HEADER_AUTHORIZATION = "Authorization";
	private final static String TOKEN_PREFIX = "Bearer ";
	
	@Override
	protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain filterChain)
			throws ServletException, IOException {
		log.info("# TokenAuthenticationFilter.doFilterInternal() 실행...!");
		// 요청 헤더의 Authorization 키의 값 조회
		// {"Authorization" : "Bearer token값"} 에서 'Bearer Token값' 추출
		String authorizationHeader = request.getHeader(HEADER_AUTHORIZATION);
		// 가져온 값에서 접두사 제거('Bearer '제거)
		String token = getAccessToken(authorizationHeader);
		
		if(token != null && tokenProvider.validToken(token)) { 
			log.info("# TokenAuthenticationFilter.doFilterInternal->msg: This is a valid token, token : " + token);
			
			// 토큰 검증 완료 후 인증 객체 생성
			// token을 전달하면, 토큰 내 저장된 사용자 아이디를 통해서 loadUserByUsername 메서드를 통해 조회된 회원정보(BlogMemberVO)
			// 를 얻을 수 있다. 조회된 회원정보를 이용하여 UsernamePasswordAuthenticationToken 객체를 이용해 Authentication 객체를
			// 반환받는다.
			Authentication authentication = tokenProvider.getAuthentication(token);
			SecurityContextHolder.getContext().setAuthentication(authentication);	// 인증 객체 설정
		}
		filterChain.doFilter(request, response);
	}

	// header에서 가져온 'Authorization' 값에서 token 분리
	private String getAccessToken(String authorizationHeader) {
		if(authorizationHeader != null && authorizationHeader.startsWith(TOKEN_PREFIX)) {
			return authorizationHeader.substring(TOKEN_PREFIX.length());
		}
		return null;
	}

}











