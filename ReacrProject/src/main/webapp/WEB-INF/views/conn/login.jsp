<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<h1>LOGIN</h1>
	<form action="/login" method="post">
		아이디 : <input type="text" name="username"><br>
		비밀번호 : <input type="text" name="password"><br>
		<input type="submit" value="login">
	</form>
</body>
</html>