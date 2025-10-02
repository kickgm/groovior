package kr.or.ddit.employee.facilities.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import lombok.extern.slf4j.Slf4j;

@Slf4j
@Controller
@RequestMapping("/meeting")
public class MeetingRoomController {

	@GetMapping("/roomlist")
	public String roomlist() {
		log.info("회의실 페이지실행....!");
		return "facilities/roomlist";
	}
	
	
	@GetMapping("/reserve")
	public String reserve() {
		log.info("회의실 예약 페이지실행....!");
		return "facilities/reserve";
	}
	
	
}
