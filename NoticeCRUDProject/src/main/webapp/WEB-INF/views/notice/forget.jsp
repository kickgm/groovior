<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<%@ include file="./lModule/headerPart.jsp" %>
<body class="hold-transition">
	<div class="row mt-5">
		<h3 class="text-white">아이디 & 비밀번호 찾기</h3>
	</div>
	<div class="row mt-3">
		<div class="col-md-6">
			<div class="card card-outline card-primary">
				<div class="card-header text-center">
					<p class="h4">
						<b>아이디찾기</b>
					</p>
				</div>
				<div class="card-body">
					<p class="login-box-msg">아이디 찾기는 이메일, 이름을 입력하여 찾을 수 있습니다.</p>
					<form action="/notice/forgetId.do" method="post" id="frm">
						<div class="input-group mb-3">
							<input type="text" class="form-control" name="memEmail" id="memEmail" value="${member.memEmail }" placeholder="이메일을 입력해주세요.">
						</div>
						<div class="input-group mb-3">
							<input type="text" class="form-control" name="memName" id="memName" value="${member.memName }" placeholder="이름을 입력해주세요.">
						</div>
						<div class="input-group mb-3">${message}</div>
						<div class="row">
							<div class="col-12">
								<button type="button" class="btn btn-primary btn-block" id="idFindBtn">아이디찾기</button>
							</div>
						</div>
					</form>
				</div>
			</div>
		</div>
		<div class="col-md-6">
			<div class="card card-outline card-primary">
				<div class="card-header text-center">
					<p href="" class="h4">
						<b>비밀번호찾기</b>
					</p>
				</div>
				<div class="card-body">
					<p class="login-box-msg">비밀번호 찾기는 아이디, 이메일, 이름을 입력하여 찾을 수 있습니다.</p>
					<form action="/notice/forgetPw.do" method="post" id="frmPw">
						<div class="input-group mb-3">
							<input type="text" class="form-control" id="memId" name="memId" placeholder="아이디를 입력해주세요." value="${memberVO.memName }">
						</div>
						<div class="input-group mb-3">
							<input type="text" class="form-control" id="memEmail2" name="memEmail" placeholder="이메일을 입력해주세요." value="${memberVO.memEmail }">
						</div>
						<div class="input-group mb-3">
							<input type="text" class="form-control" id="memName2" name="memName" placeholder="이름을 입력해주세요." value="${memberVO.memName }">
						</div>
						<div class="input-group mb-3">${messagePw }</div>
						<div class="row">
							<div class="col-12">
								<button type="button" class="btn btn-primary btn-block" id="pwFindBtn">비밀번호찾기</button>
							</div>
						</div>
					</form>
				</div>
			</div>
		</div>
		<div class="col-md-12 mt-3">
			<div class="card card-outline card-secondary">
				<div class="card-header text-center">
					<h4>MAIN MENU</h4>
					<button type="button" class="btn btn-secondary btn-block" id="loginBtn">로그인</button>
				</div>
			</div>
		</div>
	</div>

	<%@ include file="./lModule/footerPart.jsp" %>
</body>
<script type="text/javascript">
$(function(){
	let idFindBtn = $("#idFindBtn");
	let frm = $("#frm");
	let pwFindBtn = $("#pwFindBtn");
	let frmPw = $("#frmPw");
	idFindBtn.on("click",function(){
		let memEmail = $("#memEmail").val();
		let memName = $("#memName").val();
		if(memEmail == null || memEmail == ""){
			sweetAlert("error","이메일을 입력해주세요.");
			return false;
		}
		if(memName == null || memName == ""){
			sweetAlert("error","이름을 입력해주세요.");
			return false;
		}
		frm.submit();
	})
	pwFindBtn.on("click",function(){
		let memId = $("#memId").val();
		let memEmail2 = $("#memEmail2").val();
		let memName2 = $("#memName2").val();
		if(memId == null || memId == ""){
			sweetAlert("error","아이디 입력해주세요.");
			return false;
		}
		if(memEmail2 == null || memEmail2 == ""){
			sweetAlert("error","이메일을 입력해주세요.");
			return false;
		}
		if(memName2 == null || memName2 == ""){
			sweetAlert("error","이름을 입력해주세요.");
			return false;
		}
		frmPw.submit();
	})
})
</script>
</html>
