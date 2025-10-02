package kr.or.ddit.controller;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import kr.or.ddit.vo.ChatMessage;


@Controller
public class ChatController {

	@GetMapping("/chat")
	public String chat() {
		return "chat";
	}
	
	@GetMapping("/calendar")
	public String calendar() {
		return "calendar";
	}
	@GetMapping("/index")
	public String index() {
		return "index";
	}
}
