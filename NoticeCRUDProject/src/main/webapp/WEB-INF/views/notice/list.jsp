<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core"  prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<%@ include file="./nModule/headerPart.jsp" %>
<style>
@keyframes heartbeat{
	0% {transform: scale(1);}
	25% {transform: scale(1.2);}
	50% {transform: scale(1);}
	75% {transform: scale(1.2);}
	100% {transform: scale(1);}
}
.heartbeat-image{
	animation: heartbeat 1s ease-in-out infinite;
}
</style>
<body class="hold-transition sidebar-mini">
	<div class="wrapper">
		<%@ include file="./nModule/header.jsp" %>

		<div class="content-wrapper">
			<section class="content-header">
				<div class="container-fluid">
					<div class="row mb-2">
						<div class="col-sm-6">
							<h1>공지사항 게시판</h1>
						</div>
						<div class="col-sm-6">
							<ol class="breadcrumb float-sm-right">
								<li class="breadcrumb-item"><a href="#">DDIT HOME</a></li>
								<li class="breadcrumb-item active">공지사항 게시판</li>
							</ol>
						</div>
					</div>
				</div>
			</section>
			<section class="content">
				<div class="container-fluid">
					<div class="row">
						<div class="col-md-12">
							<div class="card card-dark card-outline">
								<div class="card-header">
									<div class="card-tools">
										<form class="input-group input-group-sm" method="post" id="searchForm" style="width: 440px;">
											<input type="hidden" name="page" value="" id="page">
											<select class="form-control" name="searchType">
												<option value="title" <c:if test="${searchType == 'title' }">selected</c:if>>제목</option>
												<option value="writer" <c:if test="${searchType == 'writer' }">selected</c:if>>작성자</option>
											</select>
											<input type="text" name="searchWord" class="form-control float-right" value="${searchWord}" placeholder="Search">
											<div class="input-group-append">
												<button type="submit" class="btn btn-default">
													<i class="fas fa-search"></i>검색
												</button>
											</div>
										</form>
									</div>
									<h3 class="card-title">공지사항</h3>
								</div>
								<div class="card-body">
									<table class="table table-bordered">
										<thead class="table-dark">
											<tr>
												<th style="width: 6%">#</th>
												<th style="width: px">제목</th>
												<th style="width: 12%">작성자</th>
												<th style="width: 12%">작성일</th>
												<th style="width: 10%">조회수</th>
											</tr>
										</thead>
										<tbody>
										<fmt:formatDate value="<%=new java.util.Date() %>" var="now" pattern="yy-MM-dd"/>
										<c:set value="${pagingVO.dataList}" var="noticeList"/>
											<c:choose>
												<c:when test="${empty noticeList}">
													<tr>
														<td colspan="5">조회하신 게시글이 존재하지 않습니다.</td>
													</tr>
												</c:when>
												<c:otherwise>
													<c:forEach items="${noticeList}" var="notice">
														<c:set value="false" var="flag" />
														<c:set value="${notice.boDate}" var="boDate" />
														<c:choose>
															<c:when test="${fn:split(notice.boDate,' ')[0] eq now}">
																<c:set value="${fn:split(notice.boDate, ' ')[1]}" var="boDate" />
																<c:set value="true" var="flag"/>
															</c:when>
														</c:choose>
														<tr>
															<td>${notice.boNo}</td>
															<td>
																<a href="/notice/detail.do?boNo=${notice.boNo}">
																	${notice.boTitle}
																</a>
																<c:if test="${notice.fileCount > 0 }">
																	<i class="fas fa-file" style="background-color: white;"></i>
																</c:if>
																<c:if test="${flag }">
																	&nbsp;<img class="heartbeat-image" alt="" src="/resources/dist/img/new2.png" width="30px">
																</c:if>
															</td>
															<td>
																<font class="badge badge-dark" style="font-size: 14px;">
																	${notice.boWriter}
																</font>
															</td>
															<td>${boDate}</td>
															<td>${notice.boHit}</td>
														</tr>
													</c:forEach>												
												</c:otherwise>
											</c:choose>
										</tbody>
									</table>
								</div>
								<!-- 기존 게시판 카드 바로 아래 -->
								<div class="card card-dark card-outline mt-4">
								  <div class="card-header">
								    <h3 class="card-title">공지 대시보드 (드래그/리사이즈 가능)</h3>
								  </div>
								  <div class="card-body">
								    <div class="grid-stack"></div>
								  </div>
								</div>								
								<div class="card-body" align="right">
									<button type="button" class="btn btn-dark" id="newBtn">등록</button>
								</div>
								<div class="card-footer clearfix" id="pagingArea">
									${pagingVO.pagingHTML }
								</div>
							</div>
						</div>
					</div>
				</div>
			</section>
		</div>
		<%@ include file="./nModule/footer.jsp" %>

		<aside class="control-sidebar control-sidebar-dark">
		</aside>
	</div>
	<%@ include file="./nModule/footerPart.jsp" %>
</body>
<script type="text/javascript">
$(function(){
	let newBtn = $("#newBtn");
	let pagingArea = $("#pagingArea");
	let searchForm = $("#searchForm");
	
	newBtn.on("click",function(){
		location.href = "/notice/form.do";
	})
	
	pagingArea.on("click","a",function(event){
		event.preventDefault();
		let pageNo = $(this).data("page");
		searchForm.find("#page").val(pageNo);
		searchForm.submit();
		
		
	})
	
	
	// Gridstack 초기화
	const grid = GridStack.init();

	  <c:forEach var="notice" items="${noticeList}" varStatus="status">
	    grid.addWidget({
	      x: ${(status.index % 3) * 4}, y: ${Math.floor(status.index / 3) * 2}, w: 4, h: 2,
	      content: `
	        <div class="grid-stack-item-content card bg-info text-white">
	          <div class="card-header">${fn:escapeXml(notice.boTitle)}</div>
	          <div class="card-body">
	            ${fn:substring(notice.boContent, 0, 50)}...
	          </div>
	        </div>
	      `
	    });
	  </c:forEach>
	grid.addWidget({
		x: 4, y: 0, w: 4, h: 2,
		content: `
			<div class="grid-stack-item-content card bg-success">
				<div class="card-header text-white">오늘 공지 2</div>
				<div class="card-body text-white">
					다른 공지 요약입니다.
				</div>
			</div>
		`
	});	
	const layout = grid.save();
	localStorage.setItem("myGridLayout", JSON.stringify(layout));
})	
</script>
</html>
