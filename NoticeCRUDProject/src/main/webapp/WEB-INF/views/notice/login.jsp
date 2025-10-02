<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<%@ include file="./lModule/headerPart.jsp" %>
<body class="hold-transition ${bodyText}">
	<div class="login-box">
		<div class="card">
			<div class="card-body login-card-body">
				<h2 class="login-box-msg"><b>DDIT</b> BOARD</h2>
	
				<form action="/notice/loginCheck.do" method="post" id="signForm">
					<div class="input-group mb-3">
<%-- 						<input type="text" class="form-control login" name="memId" id="memId" placeholder="아이디를 입력해주세요" value="${member.memId }"> --%>
						<input type="text" class="form-control login" name="memId" id="memId" placeholder="아이디를 입력해주세요" value="admin">
						<div class="input-group-append">
							<div class="input-group-text">
								<span class="fas fa-user"></span>
							</div>
						</div>
						<span class="error invalid-feedback" style="display:block;">${errors.memId }</span>
					</div>
					<div class="input-group mb-3">
<%-- 						<input type="password" class="form-control login" name="memPw" id="memPw" placeholder="비밀번호를 입력해주세요" value="${member.memPw }"> --%>
						<input type="password" class="form-control login" name="memPw" id="memPw" placeholder="비밀번호를 입력해주세요" value="java1234**">
						<div class="input-group-append">
							<div class="input-group-text">
								<span class="fas fa-lock"></span>
							</div>
						</div>
						<span class="error invalid-feedback" style="display:block;">${errors.memPw }</span>
					</div>
					<div class="row">
						<div class="col-8">
							<div class="icheck-primary">
								<input type="checkbox" id="remember"> 
								<label for="remember"> Remember Me </label>
							</div>
						</div>
						<div class="col-4">
							<button type="button" class="btn btn-dark btn-block" id="signinBtn">로그인</button>
						</div>
						<div class="col-12 text-center">
							<span class="error invalid-feedback mt-3 mb-3" style="display:block;">${message }</span>
						</div>
					</div>
				</form>
				<p class="mb-1">
					<a href="/notice/forget.do">아이디 & 비밀번호 찾기</a>
				</p>
				<p class="mb-0">
					<a href="/notice/signup.do" class="text-center">회원가입</a>
				</p>
			</div>
		</div>
	</div>

	<%@ include file="./lModule/footerPart.jsp" %>
</body>
<script type="text/javascript">
$(function(){
	let signinBtn = $("#signinBtn");	// 로그인 버튼 Element
	let signForm = $("#signForm");		// 로그인 Form Element
	let error = $(".error");			// error 메시지 출력을 위한 Elements
	let login = $(".login");			// input 요소들(id, pw)
	
	
	// 로그인 버튼 이벤트
	signinBtn.on("click",function(){
		let memIdVal = $("#memId").val();	// 아이디 입력 Data
		let memPwVal = $("#memPw").val();	// 비밀번호 입력 data
		error.html("");		// 메세지 출력란 초기화
		
		
		if(memIdVal == null || memIdVal == ""){
			error.eq(0).html("아이디를 입력해주세요!");
			return false;
		}
		if(memPwVal == null || memPwVal == ""){
			error.eq(1).html("비밀번호를 입력해주세요!");
			return false;
		}
		
		signForm.submit();	// 서버로 전송
	})
	// 아이디, 비밀번호를 입력란, 키보드 이벤트 핸들링
	login.on("keydown click",function(event){
		error.html("");	// 메시지 출력란 초기화
		
		// CapsLock 핸들링
		// 자바스크립트에서는 getModifierState 메서드를 통해서 가능하지만, 제이쿼리는 객체에 형식화에 의해서
		// originalEvent.getModifierState를 통해서 진행하여야 한다.
		if(event.originalEvent.getModifierState("CapsLock")){
			error.eq(2).html("CapsLock이 켜저 있습니다.");
		}
		
		// Enter를 눌렀을 때(keyCode 13은 Enter)
		if(event.keyCode == 13){
			signForm.submit()	// 서버로 전송
		}
		
	})
	
});
</script>
</html>
