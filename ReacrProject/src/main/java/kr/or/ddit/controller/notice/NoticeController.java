package kr.or.ddit.controller.notice;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import kr.or.ddit.service.INoticeService;
import kr.or.ddit.vo.notice.NoticeVO;
import lombok.extern.slf4j.Slf4j;

@Slf4j
@CrossOrigin(origins = "*")
@RestController
@RequestMapping("/api/react/notice")
public class NoticeController {
	
	@Autowired
	private INoticeService noticeService;
	
	@PostMapping("/list")
	public ResponseEntity<List<NoticeVO>> noticeList(){
		List<NoticeVO> noticeList = noticeService.selectNoticeList();
		return new ResponseEntity<List<NoticeVO>>(noticeList,HttpStatus.OK);
	}
}
