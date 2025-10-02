package kr.or.ddit.controller;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import kr.or.ddit.service.INoticeService;
import kr.or.ddit.vo.NoticeVO;
import kr.or.ddit.vo.PagenationInfoVO;

@Controller
@RequestMapping("/notice")
public class NoticeRetrieveController {

	@Autowired
	private INoticeService noticeService;
	
	
		@RequestMapping("list.do")
		public String noticeList(@RequestParam(name="page",required = false,defaultValue = "1")int currentPage,
				@RequestParam(required = false,defaultValue = "title") String searchType,
				@RequestParam(required = false) String searchWord,
				Model model
				)
				{
			PagenationInfoVO<NoticeVO> pagingVO = new PagenationInfoVO<>();
					
					
			if(StringUtils.isNotBlank(searchWord)) {
				pagingVO.setSearchType(searchType);
				pagingVO.setSearchWord(searchWord);
				
				// 검색 후, 목록 페이지로 이동할 때 검색된 내용들 적용시키기 위한 데이터 전달
				model.addAttribute("searchType", searchType);
				model.addAttribute("searchWord", searchWord);
			}
					
			pagingVO.setCurrentPage(currentPage);
			
			int totalRecord = noticeService.selectNoticeCount(pagingVO);
			
			pagingVO.setTotalRecord(totalRecord);
			
			List<NoticeVO> dataList = noticeService.selectNoticeList(pagingVO);
			pagingVO.setDataList(dataList);
			model.addAttribute("pagingVO", pagingVO);
			return "notice/list";
		}
		@GetMapping("detail.do")
		public String noticeDetail(int boNo, Model model) {
			NoticeVO noticeVO = noticeService.selectNotice(boNo);
			model.addAttribute("notice", noticeVO);
			return "notice/detail";
		}
}
