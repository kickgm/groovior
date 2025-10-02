<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>실시간 채팅</title>
    <script src="https://cdn.jsdelivr.net/npm/sockjs-client@1/dist/sockjs.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/stompjs@2.3.3/lib/stomp.min.js"></script>
</head>
<body>
<h2>실시간 채팅방</h2>
<div id="chatBox" style="height:300px; border:1px solid gray; overflow-y:auto;"></div>
<br/>
<input type="text" id="messageInput" placeholder="메시지를 입력하세요" />
<button onclick="sendMessage()">전송</button>
<br/><br/>
<input type="file" id="fileInput" />

<script>
    let stompClient = null;
    let username = prompt("이름을 입력하세요:");

    function connect() {
        const socket = new SockJS('/chat-ws');
        stompClient = Stomp.over(socket);
        stompClient.connect({}, function () {
            stompClient.subscribe('/topic/messages', function (message) {
                showMessage(JSON.parse(message.body));
            });

            stompClient.send("/app/chat.join", {}, JSON.stringify({
                sender: username,
                type: 'JOIN'
            }));
        });
    }

    function sendMessage() {
        let messageContent = document.getElementById("messageInput").value;
        if (messageContent && stompClient) {
            stompClient.send("/app/chat.send", {}, JSON.stringify({
                sender: username,
                content: messageContent,
                type: 'CHAT'
            }));
            document.getElementById("messageInput").value = '';
        }
    }

    function showMessage(message) {
        const box = document.getElementById("chatBox");
        let msg = `[\${message.time}] `;
        if (message.type === 'JOIN' || message.type === 'LEAVE') {
            msg += `📢 <b>\${message.sender}</b> \${message.content}`;
        } else {
            msg += `<b>\${message.sender}</b>: \${message.content}`;
        }
        const div = document.createElement("div");
        div.innerHTML = msg;
        box.appendChild(div);
        box.scrollTop = box.scrollHeight;
    }

    connect();
</script>
</body>
</html>
