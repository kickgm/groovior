package kr.or.ddit.controller.notice;

import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import kr.or.ddit.vo.BlogMemberVO;
import kr.or.ddit.vo.CustomUser;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/notice")
public class NoticePageController {

	@PreAuthorize("hasRole('ROLE_MEMBER')")
	@GetMapping("list.do")
	public String list() {
		CustomUser user =  (CustomUser) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
		BlogMemberVO member = user.getMember();
		log.info("################### member : " + member.toString());
		return "notice/list";
	}
	
}
