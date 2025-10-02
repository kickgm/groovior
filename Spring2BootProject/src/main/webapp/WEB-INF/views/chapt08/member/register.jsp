<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>DDIT MEMBER</title>
<%@ include file="../../skydash/headPart.jsp" %>
</head>
<body>
	<div class="container-scroller">
		<%@ include file="../../skydash/header.jsp" %>
		<div class="container-fluid page-body-wrapper">
			<%@ include file="../../skydash/aside.jsp" %>
			<div class="main-panel">
				<div class="content-wrapper">
					<div class="row">
						<div class="col-lg-12 grid-margin stretch-card">
							<div class="card">
								<div class="card-header">
									<h4 class="card-title">Chapt08</h4>
								</div>									
								<div class="card-body">
									<p class="card-description">Register
									</p>
									<form action="/crud/member/register" name="frm" method="post">
									<c:set value="등록" var="btnText" />
										<table>
											<tr>
												<td>userId</td>
												<td>
													<input type="text" name="userId" id="userId" >
												</td>
											</tr>
											<tr>
												<td>userPw</td>
												<td>
													<input type="text" name="userPw" id="userPw">
												</td>
											</tr>
											<tr>
												<td>userName</td>
												<td>
													<input type="text" name="userName" id="userName">
												</td>
											</tr>
										</table>
										<button type="button" id="btnRegister">Register</button>
										<button type="button" id="btnList">List</button>
									</form>
								</div>
							</div>
						</div>
					</div>
				</div>
				<%@ include file="../../skydash/footer.jsp" %>
			</div>
		</div>
	</div>

	<%@ include file="../../skydash/footerPart.jsp" %>
</body>
<script type="text/javascript">
document.addEventListener("DOMContentLoaded",function(){
	let btnRegister = document.querySelector("#btnRegister");
	let btnList = document.querySelector("#btnList");
	let form = document.frm;

	btnRegister.addEventListener("click",function(){
		let userId = document.querySelector("#userId").value;	// 아이디 값
		let userPw = document.querySelector("#userPw").value;	// 비밀번호 값
		let userName = document.querySelector("#userName").value;	// 이름 값

		if(userId == null || userId == ""){
			alert("아이디를 입력해주세요.")
			return false;
		}
		if(userPw == null || userPw == ""){
			alert("비밀번호를 입력해주세요.")
			return false;
		}
		if(userName == null || userName == ""){
			alert("이름을 입력해주세요.")
			return false;
		}
		if(this.innerText == "수정"){
			form.setAttribute("action","/crud/board/modify")
		}
		
		form.submit();

	})
	btnList.addEventListener("click",function(){
		location.href="/crud/member/list";
	})
})
</script>
</html>