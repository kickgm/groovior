<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr" data-bs-theme="light"
	data-color-theme="Blue_Theme" data-layout="vertical">
<head>
<%@ include file="./module/headPart.jsp"%>
</head>
<body>
	<div id="main-wrapper" class="auth-customizer-none">
		<div class="position-relative overflow-hidden radial-gradient min-vh-100 w-100 d-flex align-items-center justify-content-center">
			<div class="d-flex align-items-center justify-content-center w-100">
				<div class="row justify-content-center w-100">
					<div class="col-md-8 col-lg-6 col-xxl-3 auth-card mt-3 mb-3">
						<div class="card mb-0">
							<div class="card-body">
								<h4 class="fw-semibold mb-3">Sign Up</h4>
								<div class="row">
									<div class="col-md-3"></div>
									<div class="col-md-6 text-center">
										<img id="profileImg" src="${pageContext.request.contextPath }/resources/blog/assets/images/profile/user-1.jpg" alt="modernize-img" class="rounded-1 img-fluid mb-9">
									</div>
									<div class="col-md-3"></div>
								</div>
								<form>
									<div class="mb-4">
										<label for="userProfile" class="form-label">UserProfile</label>
										<input type="file" class="form-control" id="userProfile">
									</div>
									<div class="mb-3">
										<label class="form-label" for="userId">userId</label>
										<input type="text" class="form-control" id="userId" placeholder="아이디를 입력해주세요." required>
										<div class="" id="feedBack"></div>
									</div>

									<div class="mb-3">
										<label for="userPassword" class="form-label">userPassword</label>
										<input type="password" class="form-control" id="userPassword" placeholder="비밀번호를 입력해주세요.">
									</div>
									<div class="mb-4">
										<label for="userName" class="form-label">userName</label> 
										<input type="text" class="form-control" id="userName">
									</div>
									<div class="mb-4">
										<label for="userEmail" class="form-label">userEmail</label> 
										<input type="text" class="form-control" id="userEmail">
									</div>
									<button type="button" class="btn btn-primary w-100 py-8 mb-4 rounded-2" id="signUpBtn">Sign Up</button>
									<div class="d-flex align-items-center">
										<p class="fs-4 mb-0 text-dark">Already have an Account?</p>
										<a class="text-primary fw-medium ms-2" href="/blog/login">Sign In</a>
									</div>
								</form>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%@ include file="./module/footerPart.jsp"%>
</body>
<script type="text/javascript">
$(function(){
	let profileImg = $("#profileImg");		// 프로필 이미지 태그 
	let userProfile = $("#userProfile");	// 프로필 파일 선택 태그
	let userId = $("#userId");				// 회원 id 입력 태그
	let idFlag = false;						// 중복체크 flag (true: 중복 체크O / false: 중복 체크X)
	let feedBack = $("#feedBack");			// 중복체크 시, 아이디 입력에 따라 출력할 메세지 영역
	let signUpBtn = $("#signUpBtn");		// 회원가입 버튼 태그
	
	userProfile.on("change", function(event){
		let selectedFile = event.target.files[0]; 		// 선택한 이미지 파일
		
		if(isImageFile(selectedFile)){	// 이미지 파일 일 때
			let file = event.target.files[0];
			let reader = new FileReader();
			reader.onload = function(e){
				profileImg.attr("src", e.target.result);	
			}
			reader.readAsDataURL(file);
		}else{			// 일반적인 파일
			alert("이미지 파일을 선택해주세요!");
		}
	});
	
	userId.on("keyup", function(){
		let inputText = $(this).val();	// 입력한 아이디 값
		console.log(inputText);
		
		// 입력요소와 메세징 영역 초기화
		feedBack.removeClass("valid-feedback invalid-feedback").text("");
		$(this).removeClass("is-valid is-invalid");
		
		if(inputText.length < 4){
			feedBack.addClass("invalid-feedback").text("아이디는 4자리 이상 입력해주세요!");
			$(this).addClass("is-invalid");
			return false;
		}
		
		$.ajax({
			url : "/api/blog/idCheck",
			type : "post",
			contentType : "application/json;charset=utf-8",
			data: JSON.stringify({"memId" : inputText}),
			success : function(result){
				if(result === "NOTEXIST"){	// 사용가능한 아이디
					userId.addClass("is-valid");
					feedBack.addClass("valid-feedback").text("사용 가능한 아이디입니다.");
					idFlag = true;	// 중복체크 완료
				}else{				// 사용불가능한 아이디
					userId.addClass("is-invalid");
					feedBack.addClass("invalid-feedback").text("이미 사용중인 아이디입니다.");
					idFlag = false;	// 중복체크 미완료
				}
			},
			error : function(error, status, thrown){
				console.log(error);
				console.log(status);
				console.log(thrown);
			}
		});
	});
	
	signUpBtn.on("click", function(){
		let userId = $("#userId").val();
		let userPassword = $("#userPassword").val();
		let userName = $("#userName").val();
		let userEmail = $("#userEmail").val();
		let userProfile = $("#userProfile")[0].files;
		
		if(userId == null || userId == ""){
			alert("아이디를 입력해주세요!");
			return false;
		}
		if(userId.length < 4){
			alert("아이디는 4자리 이상 입력해주세요!");
			return false;
		}
		if(userPassword == null || userPassword == ""){
			alert("비밀번호를 입력해주세요!");
			return false;
		}
		if(userName == null || userName == ""){
			alert("이름을 입력해주세요!");
			return false;
		}
		if(userEmail == null || userEmail == ""){
			alert("이메일을 입력해주세요!");
			return false;
		}
		if(userProfile.length == 0){
			alert("프로필 이미지를 선택해주세요!");
			return false;
		}
		if(!idFlag){	// 중복체크 미완료
			alert("아이디 중복 체크를 완료해주세요!");
			return false;
		}
		
		let formData = new FormData();
		formData.append("memId", userId);
		formData.append("memPw", userPassword);
		formData.append("memName", userName);
		formData.append("memEmail", userEmail);
		formData.append("memFile", userProfile[0]);
		
		$.ajax({
			url : "/api/blog/signup",
			type : "post",
			data : formData,
			processData : false,
			contentType : false,
			success:  function(result){
				if(result === "OK"){
					alert("회원가입이 완료되었습니다!");
					location.href = "/blog/login";
				}else{
					alert("회원가입 실패, 다시 시도해주세요!");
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

// change 이벤트가 발생할 때 선택된 파일이 이미지인지 검증
function isImageFile(file){
	let ext = file.name.split(".").pop().toLowerCase();	// 파일명에서 확장자를 가져온다.
	// 확장자 중 이미지에 해당하는 확장자가 아닌 경우 포함되어 있는 문자가 없으니까 -1(false)가 리턴
	// 확장자 중 이미지 확장자가 포함되어 있다면 0보다 큰 수 일테니 true가 리턴
	return ($.inArray(ext, ["jpg","jpeg","gif","png"]) === -1) ? false: true;
}
</script>
</html>















