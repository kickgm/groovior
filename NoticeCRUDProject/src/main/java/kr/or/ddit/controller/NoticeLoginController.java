package kr.or.ddit.controller;

import java.net.InetAddress;
import java.net.UnknownHostException;
import java.util.HashMap;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.service.INoticeService;
import kr.or.ddit.vo.NoticeMemberVO;
import lombok.extern.slf4j.Slf4j;


/**
 *	<pre>
 *	PROJ : NoticeCRUDProject
 *	NAME : NoticeLoginController
 *	DESC : 공지사항 게시판 로그인/회원가입/idpw찾기 관련 클래스
 * 	</pre>
 * 
 * @author [대덕인재개발원/능력개발팀] jhj
 * @version 1.0, 2025.07.18
 */

@Slf4j
@Controller
@RequestMapping("/notice")
public class NoticeLoginController {

	
	@Autowired
	private INoticeService noticeService;
	
	//로그인 페이지
	@GetMapping("/login.do")
	public String noticeLogin(Model model,HttpServletRequest req) {
		System.out.println(req.getHeader("X-Forwarded-For"));
		model.addAttribute("bodyText", "login-page");
		return "notice/login";
	}
	// 회원가입 페이지
	@GetMapping("/signup.do")
	public String noticeSignupForm(Model model) {
		model.addAttribute("bodyText", "register-page");
		return "notice/register";
	}
	
	// 아이디 중복확인
	@ResponseBody
	@PostMapping("/idCheck.do")
	public ResponseEntity<ServiceResult> idCheck(@RequestBody Map<String, String> map){
		log.info("LoginController.idCheck->id : " + map.get("memId"));
		// 입력받은 id와 일치하는 아이디가 존재할 때 'EXIST'를, 아이디가 존재하지 않을 때 'NOTEXIST'를 결과로 받아온다.
		ServiceResult result = noticeService.idCheck(map.get("memId"));
		return new ResponseEntity<ServiceResult>(result,HttpStatus.OK);
	}
	
	@PostMapping("/signup.do")
	public String signup(NoticeMemberVO memberVO, Model model,RedirectAttributes ra) {
		String goPage = "";
		Map<String, String> errors = new HashMap<>();
		if(StringUtils.isBlank(memberVO.getMemId())) {
			errors.put("memId", "아이디를 입력해주세요!");
		}
		if(StringUtils.isBlank(memberVO.getMemPw())) {
			errors.put("memPw", "비밀번호를 입력해주세요!");
		}
		if(StringUtils.isBlank(memberVO.getMemName())) {
			errors.put("memName", "이름를 입력해주세요!");
		}
		
		if(errors.size() > 0) {	// 에러 발생
			model.addAttribute("bodyText", "register-page");
			model.addAttribute("errors", errors);
			model.addAttribute("member", memberVO);
			goPage = "notice/register";
		}else {	// 정상적인 데이터
			ServiceResult result = noticeService.signup(memberVO);
			if(result.equals(ServiceResult.OK)) {	// 회원가입 성공
				ra.addFlashAttribute("message", "회원가입에 성공하였습니다.");	// 일회성 메시지 전달
				goPage = "redirect:/notice/login.do";
			}else {		// 회원 가입 실패
				model.addAttribute("bodyText", "register-page");
				model.addAttribute("message", "서버에러, 다시 시도해주세요!");
				model.addAttribute("member", memberVO);
				goPage = "notice/register";
			}
		}
		return goPage;
	}
	
	@PostMapping("/loginCheck.do")
	public String loginCheck(HttpServletRequest req,NoticeMemberVO member,RedirectAttributes ra, Model model) {
		String goPage = "";
		Map<String, String> errors = new HashMap<>();
		
		if(StringUtils.isBlank(member.getMemId())) {
			errors.put("memId", "아이디를 입력해주세요!.");
		}
		if(StringUtils.isBlank(member.getMemPw())) {
			errors.put("memPw", "비밀번호를 입력해주세요!.");
		}
		
		if(errors.size() > 0) {	// 입력된 데이터 에러 발생
			model.addAttribute("bodyText", "login-page");
			model.addAttribute("member", "member");
			model.addAttribute("errors", errors);
			goPage="notice/login";
		}else {
			NoticeMemberVO memberVO = noticeService.loginCheck(member);	// 로그인 이벤트 요청
			if(memberVO != null) {		// 로그인 성공
				// 로그인 성공 후, 세션 처리
				HttpSession session =  req.getSession();
				session.setAttribute("SessionInfo", memberVO);
				
				ra.addFlashAttribute("message", member.getMemId() + "님! 반갑습니다.");
				goPage="redirect:/notice/list.do";
			}else {				// 로그인 실패
				model.addAttribute("bodyText", "login-page");
				model.addAttribute("member", member);
				model.addAttribute("message", "서버에러, 로그인 정보를 정확하게 입력해주세요!");
				goPage = "notice/login";
			}
		}
		return goPage;
	}
	
	@GetMapping("/logout.do")
	public String noticeLogout(
			HttpSession session, RedirectAttributes ra
			) {
		session.invalidate();	// 세션 초기화
		ra.addFlashAttribute("message", "정상적으로 로그아웃 되었습니다.");
		return "redirect:/notice/login.do";
	}
	
	
	// 아이디 & 비밀번호 찾기 페이지
	@GetMapping("/forget.do")
	public String noticeForgetIdAndPw() {
		return "notice/forget";
	}
	// 아이디 & 비밀번호 찾기 페이지
	@PostMapping("/forgetId.do")
	public String noticeForgetId(NoticeMemberVO memberVO,Model model) {
		
		String memId = noticeService.findId(memberVO);
		if(memId == null) {
			model.addAttribute("message", "조회하신 정보가 없습니다.");
		}else {
			model.addAttribute("member", memberVO);
			model.addAttribute("message", "조회하신 아이디는 : "+memId + " 입니다.");
		}
		return "notice/forget";
	}
	
	// 아이디 & 비밀번호 찾기 페이지
	@PostMapping("/forgetPw.do")
	public String noticeForgetPw(NoticeMemberVO memberVO,Model model) {
		
		String memPw = noticeService.findPw(memberVO);
		if(memPw == null) {
			model.addAttribute("messagePw", "조회하신 정보가 없습니다.");
		}else {
			model.addAttribute("memberVO", memberVO);
			model.addAttribute("messagePw", "조회하신 비밀번호 : "+memPw + " 입니다.");
		}
		return "notice/forget";
	}
	
}
