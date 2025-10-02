package kr.or.ddit.config;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.autoconfigure.security.servlet.PathRequest;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.ProviderManager;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configuration.WebSecurityCustomizer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

import jakarta.servlet.DispatcherType;
import kr.or.ddit.filter.TokenAuthenticationFilter;
import kr.or.ddit.security.CustomAccessDeniedHandler;
import kr.or.ddit.security.CustomLoginFailureHandler;
import kr.or.ddit.security.CustomLoginSuccessHandler;
import kr.or.ddit.security.CustomUserDetailsService;
import kr.or.ddit.util.TokenProvider;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class SecurityConfig {
	
	@Autowired
	private CustomUserDetailsService customUserDetailsService;
	
	@Autowired
	private TokenProvider tokenProvider;
	
	private static final String[] PASS_URL = {
			"/",
			"/login.do",
			"/error",
			"/.well-known/**"
	};
	
	@Bean
	public WebSecurityCustomizer configure() {
		return (web) -> web.ignoring()
				// 정적 리소스 요청부 모두를 우회할 수 있도록 요청 경로 설정
				.requestMatchers(PathRequest.toStaticResources().atCommonLocations())
				.requestMatchers("/resources/**");
		
	}
	
	
	
	// JWT 토큰 방식의 필터체인 구성
	@Order(1)
	@Bean
	protected SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
		http.csrf((csrf) -> csrf.disable());
		http.formLogin((login) -> login.disable());
		http.httpBasic((basic) -> basic.disable());
		http.headers((config) -> config.frameOptions((fOpt) -> fOpt.sameOrigin()));
		http.sessionManagement(
				(management) -> management.sessionCreationPolicy(SessionCreationPolicy.STATELESS)
		);
		
		http.addFilterBefore(new TokenAuthenticationFilter(tokenProvider), UsernamePasswordAuthenticationFilter.class);
		http.securityMatcher("/api/react/**")
			.authorizeHttpRequests(
			(authorize) ->
				// forward 모두 접근 가능
				authorize.requestMatchers("/api/react/checkId.do",
									"/api/react/signup.do",
									"/api/react/signin.do",
									"/api/react/notice/list"
								).permitAll()
						.anyRequest().authenticated()
		);
		
		
		
		return http.build();
	}
	// 세션 기반의 필터체인 등록
	@Order(2)
	@Bean
	public SecurityFilterChain filterChain2(HttpSecurity http) throws Exception{
		http.csrf((csrf)->csrf.disable());
		http.securityMatcher("/**")
				.authorizeHttpRequests(
						(authorize)->authorize.dispatcherTypeMatchers(DispatcherType.FORWARD,DispatcherType.ASYNC).permitAll()
						.requestMatchers(PASS_URL).permitAll()
						.anyRequest().authenticated()
						);
				
		http.exceptionHandling((exception) -> exception.accessDeniedHandler(new CustomAccessDeniedHandler()));
		http.httpBasic((hbasic)-> hbasic.disable());
		http.formLogin(
				(login)->login.loginPage("/login.do")
						.loginProcessingUrl("/login")
						.successHandler(new CustomLoginSuccessHandler())
						.failureHandler(new CustomLoginFailureHandler())
				);
		http.logout(
				(logout)-> logout.logoutUrl("/logout")
							.invalidateHttpSession(true)
							.logoutSuccessUrl("/login.do")
							.deleteCookies("JSESSION_ID","remember-me")
				);

		return http.build();
	}
	
	@Bean
	protected AuthenticationManager authenticationManager(
			HttpSecurity http, BCryptPasswordEncoder bCryptPasswordEncoder,
			UserDetailsService userDetailsService
			) {
		DaoAuthenticationProvider authProvider = new DaoAuthenticationProvider();
		authProvider.setUserDetailsService(customUserDetailsService);
		authProvider.setPasswordEncoder(bCryptPasswordEncoder);
		return new ProviderManager(authProvider);
	}	
	
	@Bean
	protected PasswordEncoder passwordEncoder() {
		return new BCryptPasswordEncoder();
	}
	
}
