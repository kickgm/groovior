package kr.or.ddit.jwt.service;

import java.time.Duration;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import jakarta.annotation.PostConstruct;
import kr.or.ddit.jwt.mapper.IEmpMapper;
import kr.or.ddit.util.TokenProvider;
import kr.or.ddit.vo.BlogMemberVO;
import kr.or.ddit.vo.EmpVO;
import lombok.extern.slf4j.Slf4j;


@Service
@Slf4j
public class EmpServiceImpl implements IEmpService{
	
	@Autowired
	private IEmpMapper mapper;
	
	@Autowired
	private PasswordEncoder pe;
	
	@Autowired
	private TokenProvider tokenProvider;
	
	@PostConstruct
	public void init() {
		log.info("###### : " + pe.encode("1234"));
		log.info("###### : " + pe.encode("1234"));
		log.info("###### : " + pe.encode("1234"));
		log.info("###### : " + pe.encode("1234"));
		log.info("###### : " + pe.encode("1234"));
		log.info("###### : " + pe.encode("1234"));
	}
	
	@Override
	public String signin(EmpVO memberVO) {
		String token = null;
		
		EmpVO member = mapper.signin(memberVO);
		
		// 로그인을 진행할 때, 넘겨준 아이디 비밀번호 중 아이디로 회원 정보를 조회 후 일치하는 회원정보를 가져옵니다.
		// 이때, 아이디로만 회원정보를 조회해서 가져오는 이유는 암호화된 비밀번호를 평문으로 입력한 비밀번호와 비교할 수 있는 프로세스를
		// 시큐리티가 제공해주는데 우리는 해당 프로세스를 직접 핸들링 할 수 없기 때문에 아이디와 일치하는 회원정보를 먼저 가져와서
		// 아래 조건처럼 전달한 비밀번호의 평문과 암호화된 비밀번호가 저장된 데이터를 비교할 수 있도록 PasswordEncoder 객체의 matches()
		// 메소드를 활용합니다.
		// 회원정보가 null이 아니고, 입력한 비밀번호의 평문과 암호화된 비밀번호를 비교했을 때 일치하다면 정말로 일치하는 회원정보니까 인증 성공으로
		// 보고 토큰을 발행해서 응답으로 전달할 준비를 합니다.
		if(member != null && pe.matches(memberVO.getPassword(), member.getPassword())) {
			// JWT 토큰 생성 시, 유효시간을 현재 시간 + 30분으로 설정
			token = tokenProvider.generateToken(member, Duration.ofMinutes(30));
		}
		
		return token;
	}
	
	
}
