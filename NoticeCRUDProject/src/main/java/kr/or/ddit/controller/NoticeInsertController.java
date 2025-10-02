package kr.or.ddit.controller;

import java.util.HashMap;
import java.util.Map;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import kr.or.ddit.ServiceResult;
import kr.or.ddit.service.INoticeService;
import kr.or.ddit.vo.NoticeMemberVO;
import kr.or.ddit.vo.NoticeVO;

@Controller
@RequestMapping("/notice")
public class NoticeInsertController {

	@Autowired
	private INoticeService noticeService;
	
	@GetMapping("/form.do")
	public String noticeForm() {
		return "notice/form";
	}
	
	// 공지사항 게시판 등록 기능
	@PostMapping("/insert.do")
	public String noticeInsert(HttpServletRequest req,
			RedirectAttributes ra,
			NoticeVO noticeVO,
			Model model) {
		String goPage = "";
		Map<String, String> errors = new HashMap<>();
		if(StringUtils.isBlank(noticeVO.getBoTitle())) {
			errors.put("boTitle", "제목을 입력해 주세요!");
		}
		
		if(StringUtils.isBlank(noticeVO.getBoContent())) {
			errors.put("boContent", "내용을 입력해 주세요!");
		}
		
		if(errors.size() > 0) {	// 에러가 발생
			model.addAttribute("errors", errors);
			model.addAttribute("notice", noticeVO);
			goPage = "notice/form";
		}else {				// 정상
			HttpSession session = req.getSession();
			NoticeMemberVO memberVO =  (NoticeMemberVO) session.getAttribute("SessionInfo");
			
			// 로그인 사용자만 글 등록 가능
			if(memberVO != null) {
				noticeVO.setBoWriter(memberVO.getMemId());
				ServiceResult result = noticeService.insertNotice(noticeVO);
				if(result.equals(ServiceResult.OK)) {
					ra.addFlashAttribute("message", "게시글 등록 완료!");
					goPage= "redirect:/notice/detail.do?boNo="+noticeVO.getBoNo();
				}else {
					model.addAttribute("message", "서버에러, 다시 시도해주세요");
					goPage = "notice/form";
				}
			}else {  // 로그인 하지 않음
				ra.addFlashAttribute("message", "로그인 후에 사용 가능합니다!");
				goPage = "redirect:/notice/login.do";
			}
		}
		return goPage;
		
	}
}
