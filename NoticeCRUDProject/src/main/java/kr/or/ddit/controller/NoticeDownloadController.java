package kr.or.ddit.controller;

import java.util.HashMap;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.servlet.View;

import kr.or.ddit.service.INoticeService;
import kr.or.ddit.vo.NoticeFileVO;

@Controller
public class NoticeDownloadController {

	@Autowired
	private INoticeService noticeService;
	
	// 파일 다운로드 요청
	@GetMapping("/notice/download.do")
	public View noticeDownload(int fileNo, ModelMap model) {
		// file 번호와 일치하는 파일 객체 가져오기
		NoticeFileVO noticeFileVO = noticeService.noticeDownload(fileNo);
		
		Map<String, Object> noticeFileMap = new HashMap<>();
		noticeFileMap.put("fileName", noticeFileVO.getFileName());	// 파일명 추가
		noticeFileMap.put("fileSize", noticeFileVO.getFileSize());	// 파일크기 추가
		noticeFileMap.put("fileSavepath", noticeFileVO.getFileSavepath());	// 파일저장경로 추가
		
		model.addAttribute("noticeFileMap", noticeFileMap);
		
		// 리턴되는 noticeDownloadView는 jsp페이지로 존재하는 페이지 name을 요청하는게 아니라,
		// 클래스를 요청하는 것인데 해당 클래스가 스프링에서 제공하는 AbstractView 클래스를 상속받은 클래스인데
		// 그 클래스는 AbstractView를 상속받아 renderMergeOutputModel 함수를 재정의할 때 View로 취급될 수 있습니다.
		return new NoticeDownloadView();
	}
	
}
