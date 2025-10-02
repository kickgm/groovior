package kr.or.ddit.controller;
import org.springframework.messaging.handler.annotation.MessageMapping;
import org.springframework.messaging.handler.annotation.SendTo;
import org.springframework.stereotype.Controller;

import kr.or.ddit.vo.ChatMessage;

import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Date;

@Controller
public class ChatMessageController {

    @MessageMapping("/chat.send")
    @SendTo("/topic/messages")
    public ChatMessage sendMessage(ChatMessage message) {
        message.setTime(new SimpleDateFormat("HH:mm:ss").format(new Date()));
        return message;
    }

    @MessageMapping("/chat.join")
    @SendTo("/topic/messages")
    public ChatMessage join(ChatMessage message) {
        message.setTime(new SimpleDateFormat("HH:mm:ss").format(new Date()));
        message.setContent("입장하셨습니다.");
        message.setType(ChatMessage.MessageType.JOIN);
        return message;
    }

}
