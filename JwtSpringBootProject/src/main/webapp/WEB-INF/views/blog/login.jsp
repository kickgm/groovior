<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr" data-bs-theme="light" data-color-theme="Blue_Theme" data-layout="vertical">
<head>
	<%@ include file="./module/headPart.jsp" %>
</head>
<body>
	<div id="main-wrapper" class="auth-customizer-none">
		<div class="position-relative overflow-hidden radial-gradient min-vh-100 w-100 d-flex align-items-center justify-content-center">
			<div class="d-flex align-items-center justify-content-center w-100">
				<div class="row justify-content-center w-100">
					<div class="col-md-8 col-lg-6 col-xxl-3 auth-card">
						<div class="card mb-0">
							<div class="card-body">
								<a href="../main/index.html" class="text-nowrap logo-img text-center d-block mb-5 w-100">
									<img src="${pageContext.request.contextPath }/resources/blog/assets/images/logos/dark-logo.svg" class="dark-logo" alt="Logo-Dark" />
								</a>
								<form>
									<div class="mb-3">
										<label for="userId" class="form-label">UserId</label>
										<input type="text" class="form-control" id="userId">
									</div>
									<div class="mb-4">
										<label for="userPassword" class="form-label">userPassword</label>
										<input type="password" class="form-control" id="userPassword">
									</div>
									<div class="d-flex align-items-center justify-content-between mb-4">
										<a class="text-primary fw-medium" href="">Forgot id/pw</a>
									</div>
									<button type="button" class="btn btn-primary w-100 py-8 mb-4 rounded-2" id="signInBtn">Sign In</button>
									<div class="d-flex align-items-center justify-content-center">
										<a class="text-primary fw-medium ms-2" href="/blog/register">Create an account</a>
									</div>
								</form>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%@ include file="./module/footerPart.jsp" %>
</body>
<script type="text/javascript">
$(function(){
	let signInBtn = $("#signInBtn");
	
	signInBtn.on("click", function(){
		let userId = $("#userId").val();
		let userPassword = $("#userPassword").val();
		
		if(userId == null || userId == ""){
			alert("아이디를 입력해주세요!");
			return false;
		}
		
		if(userPassword == null || userPassword == ""){
			alert("비밀번호를 입력해주세요!");
			return false;
		}
		
		let dataObject = {
			memId : userId,
			memPw : userPassword
		};
		
		$.ajax({
			url : "/api/blog/signin",
			type : "post",
			contentType : "application/json;charset=utf-8",
			data : JSON.stringify(dataObject),
			success: function(result){
				if(result != null && result != ""){
					sessionStorage.setItem("accessToken", result);
					alert("로그인 성공!");
					location.href = "/blog/list";
				}else{
					alert("로그인 실패!, 다시 시도해주세요!");
				}
			},
			error: function(error, status, thrown){
				console.log(error);
				console.log(status);
				console.log(thrown);
			}
		});
	});
});
</script>
</html>



















