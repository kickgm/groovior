package kr.or.ddit.service;

import java.time.Duration;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import jakarta.annotation.PostConstruct;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.mapper.IBlogMemberMapper;
import kr.or.ddit.util.TokenProvider;
import kr.or.ddit.vo.BlogMemberVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Service
public class BlogMemberServiceImpl implements IBlogMemberService{

	@Autowired
    private final TokenProvider tokenProvider;

	@Autowired
	private IBlogMemberMapper mapper;

	@Autowired
	private PasswordEncoder pe;
	
	@PostConstruct
	public void init() {
		log.info("####### : " + pe.encode("1234"));
		log.info("####### : " + pe.encode("1234"));
		log.info("####### : " + pe.encode("1234"));
		log.info("####### : " + pe.encode("1234"));
		log.info("####### : " + pe.encode("1234"));
		log.info("####### : " + pe.encode("1234"));
	}
	
    BlogMemberServiceImpl(TokenProvider tokenProvider) {
        this.tokenProvider = tokenProvider;
    }
	
	@Override
	public ServiceResult checkId(String memId) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		
		BlogMemberVO member = mapper.checkId(memId);
		if(member != null) {
			result = ServiceResult.EXIST;
		}else {
			result = ServiceResult.NOTEXIST;
		}
		
		return result;
	}

	@Override
	public ServiceResult signup(BlogMemberVO memberVO) {
		// TODO Auto-generated method stub
		ServiceResult result = null;
		int status = mapper.signup(memberVO);
		if(status > 0) {
			mapper.addAuth(memberVO.getMemNo());
			result = ServiceResult.OK;
		}else {
			result = ServiceResult.FAILED;
		}
		
		return result;
	}

	@Override
	public String signin(BlogMemberVO memberVO) {
		// TODO Auto-generated method stub
		String token = null;
		
		BlogMemberVO member = mapper.signin(memberVO);
		if(member != null && pe.matches(memberVO.getMemPw(), member.getMemPw())) {
			token = tokenProvider.generateToken(member, Duration.ofMinutes(30));
		}
		
		return token;
	}

}
