<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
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
									<h4 class="card-title">Chapt09</h4>
								</div>									
								<div class="card-body">
									<p class="card-description">
										MODIFY
									</p>
									<form action="/item2/remove" method="post" name="frm">
										<input type="hidden" name="itemId" value="${item.itemId}">
										<table class="table table-bordered">
											<tr>
												<td>상품명</td>
												<td>
													<input type="text" class="form-control" name="itemName" id="itemName" value="${item.itemName }" disabled="disabled">
												</td>
											</tr>
											<tr>
												<td>가격</td>
												<td>
												<input type="text" class="form-control" name="price" id="price" value="${item.price }" disabled="disabled">
												</td>
											</tr>
											<tr>
												<td>파일</td>
												<td>
												<div class="uploadedList" ></div>  
												</td>
											</tr>
											<tr>
												<td>개요</td>
												<td> <textarea rows="5" class="form-control" cols="20" name="description" disabled="disabled">${item.description}</textarea> </td>
											</tr>
										</table>
										<button type="submit" class="btn btn-outline-primary" >remove</button>
										<button type="button" class="btn btn-outline-danger" onclick="javascript:location.href='/item2/list'">List</button>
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
<script>
document.addEventListener("DOMContentLoaded",function(){
	let itemId = "${item.itemId}";
	// get 방식의 비동기 요청
	$.getJSON("/item2/getAttach/"+itemId,function(list){
		$(list).each(function(){
			console.log(list);
			console.log(this)
			let data = this;
			let html = "";
			if(checkImageType(data)){	// 이미지 라면 이미지태그를 이용하여 출력
				html = "<div>";
				html += " <a href='/item2/displayFile?fileName="+data+"'>";
				html += "             <img src='/item2/displayFile?fileName="+getThumnailName(data)+"' class='rounded' style='width: 210px; height: 240px;'/>";	
				html += "   </a>"
				html += "</div>";
			}else{	// 파일이면 파일명에 대한 링크로만 출력
				html = "<div>";
				html += " <a href='/item2/displayFile?fileName="+data+"'>";
				html += "    " + getOriginalName(data);
				html += " </a>";
				html += "</div>";
			}
			document.querySelector(".uploadedList").insertAdjacentHTML("beforeend", html);			
		})
	})

	// 이미지 파일인지 확인
	function checkImageType(fileName){
		let pattern = /jpg|gif|png|jpeg/i;
		return fileName.match(pattern);	// 패턴과 일치하면 true (너 이미지구나?)
	}
	// 임시 파일로 썸네일 이미지 만들기
	function getThumnailName(fileName){
		let front = fileName.substr(0,12);	//	/2025/07/16/ 폴더
		let end = fileName.substr(12);	// 뒤 파일명
		return front + "s_" + end;	// 썸네일 이미지 파일명 생성
	}
	// 파일명 추출
	function getOriginalName(fileName){
		// 이미지 파일이면 return
		if(checkImageType(fileName)){
			return;
		}
		let idx = fileName.indexOf("_") + 1;
		return fileName.substr(idx);
	}
})
</script>
	<%@ include file="../../skydash/footerPart.jsp" %>
</body>
</html>