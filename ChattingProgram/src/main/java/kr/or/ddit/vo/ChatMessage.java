package kr.or.ddit.vo;

import lombok.Data;

@Data
public class ChatMessage {
    private String sender;
    private String content;
    private String time;
    private MessageType type;
    
    public enum MessageType {
        CHAT,
        JOIN,
        LEAVE,
        FILE
    }
}
