package kr.or.ddit.service;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.vo.BlogMemberVO;

public interface IBlogMemberService {

	public ServiceResult checkId(String memId);

	public ServiceResult signup(BlogMemberVO memberVO);

	public String signin(BlogMemberVO memberVO);

}
