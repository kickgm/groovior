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
									<p class="card-description">list
									</p>
									<table class="table table-boardered" style="text-align:center">
										<tr>
											<td width="60">번호</td>
											<td width="80">아이디</td>
											<td width="50">비밀번호</td>
											<td width="50">사용자명</td>
											<td width="180">작성일</td>
										</tr>
										<c:choose>
											<c:when test="${empty memberList}">
												<tr>
													<td colspan="5">조회하실 회원이 존재하지 않습니다.</td>
												</tr>											
											</c:when>
											<c:otherwise>
											<c:forEach items="${memberList }" var="member">
													<tr>
														<td>${member.userNo }</td>
														<td>
														<a href="/crud/member/read?userNo=${member.userNo}">
														${member.userId }
														</a>
														</td>
														<td>${member.userPw }</td>
														<td>${member.userName }</td>
														<td>
															<fmt:formatDate value="${member.regDate }" pattern="yyyy-MM-dd hh:mm"/>
														</td>
													</tr>
											</c:forEach>											
											</c:otherwise>
										</c:choose>
									</table>
									<a href="/crud/member/register" class="btn btn-outline-info" style="float: right;">등록</a>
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
</html>