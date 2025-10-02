<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
<title>DDIT BOARD</title>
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
										<table class="table table-bordered">
											<tr>
												<td>제목</td>
												<td>
													${board.title }
												</td>
											</tr>
											<tr>
												<td>작성자</td>
												<td>
													${board.writer }
												</td>
											</tr>
											<tr>
												<td>내용</td>
												<td>
													${board.content }
												</td>
											</tr>											
											<tr>
												<td>작성일</td>
												<td>
													<fmt:formatDate value="${board.regDate}" pattern="yyyy-MM-dd a hh:mm"/>
												</td>
											</tr>											
										</table>
										<div style="padding-top:15px;">
										<button type="button" class="btn btn-outline-dark" id="btnModify">수정</button>
										<button type="button" class="btn btn-outline-secondary" id="btnDelete">삭제</button>
										<button type="button" class="btn btn-outline-danger" onClick="javascript:location.href='/crud/board/list'">목록</button>
										</div>
								</div>
								<form action="/crud/board/remove" method="post" name="delForm">
									<input type="hidden" name="boardNo" value="${board.boardNo}">
								</form>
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
	let btnModify = document.querySelector("#btnModify");
	let btnDelete = document.querySelector("#btnDelete");
	let delForm = document.delForm

	// 수정 버튼 이벤트
	btnModify.addEventListener("click",function(){
		delForm.setAttribute("action","/crud/board/modify");
		delForm.setAttribute("method","get");
		delForm.submit();
	})
	
	// 삭제 버튼 이벤트
	btnDelete.addEventListener("click",function(){
		if(confirm("정말로 삭제하시겠습니까?")){
			delForm.submit();
		}
	})

})
</script>
</html>