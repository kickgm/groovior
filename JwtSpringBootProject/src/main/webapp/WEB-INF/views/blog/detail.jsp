<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" dir="ltr" data-bs-theme="light"
	data-color-theme="Blue_Theme" data-layout="vertical">
<head>
<%@ include file="./module/headPart.jsp"%>
</head>

<body class="link-sidebar">
	<div id="main-wrapper">
		<%@ include file="./module/aside.jsp"%>
		<div class="page-wrapper">
			<%@ include file="./module/header.jsp"%>

			<div class="body-wrapper">
				<div class="container-fluid">
					<div class="card bg-info-subtle shadow-none position-relative overflow-hidden mb-4">
						<div class="card-body px-4 py-3">
							<div class="row align-items-center">
								<div class="col-9">
									<h4 class="fw-semibold mb-8">Blog Detail</h4>
								</div>
								<div class="col-3">
									<div class="text-center mb-n5">
										<img src="${pageContext.request.contextPath }/resources/blog/assets/images/breadcrumb/ChatBc.png"
											alt="modernize-img" class="img-fluid mb-n4" />
									</div>
								</div>
							</div>
						</div>
					</div>

					<div class="row">
						<div class="card overflow-hidden detailArea">
							<div class="position-relative">
								<img src="${pageContext.request.contextPath }/resources/blog/assets/images/blog/blog-img5.jpg" class="card-img-top rounded-0 object-fit-cover" alt="modernize-img" height="440">
								<img src="${pageContext.request.contextPath }/resources/blog/assets/images/profile/user-5.jpg" alt="modernize-img" class="img-fluid rounded-circle position-absolute bottom-0 start-0 mb-n9 ms-9" width="40" height="40">
							</div>
							<div class="card-body p-4">
								<span class="badge text-bg-light mt-3" id="blogWriter"></span>
								<h2 class="fs-9 fw-semibold my-4" id="blogTitle"></h2>
								<div class="d-flex align-items-center gap-4">
									<div class="d-flex align-items-center gap-2" id="blogHit">
										<i class="ti ti-eye text-dark fs-5"></i>
									</div>
									<div class="d-flex align-items-center gap-2" id="fileCnt">
										<i class="ti ti-file text-dark fs-5"></i>
									</div>
									<div class="d-flex align-items-center fs-2 ms-auto" id="blogDate">
										<i class="ti ti-clock text-dark"></i>&nbsp;
									</div>
								</div>
							</div>
							<div class="card-body border-top p-4">
								<div id="blogContent"></div>
								<div class="border-top mt-7 pt-7">
									<h3 class="fw-semibold mb-2">Quotes</h3>
									<div
										class="p-3 bg-light rounded border-start border-2 border-primary">
										<h6 class="mb-0 fs-4 fw-semibold">
											<i class="ti ti-quote fs-7"></i> 노력을 이기는 재능은 없고, 노력을 외면하는 결과도 없다. 
											<sub><i class="ti ti-user fs-3"></i> 이창호9단</sub>
										</h6>
									</div>
								</div>
							</div>
							<div class="card-body p-4">
								<div class="border-top mt-2 pt-7">
									<h3 class="fw-semibold mb-2">Files</h3>
								</div>
								<div class="row el-element-overlay" id="filesArea">
									
								</div>
							</div>
							<div class="card-body text-end p-4">
								<button type="button" class="btn btn-rounded btn-outline-warning" id="modifyBtn">수정</button>
								<button type="button" class="btn btn-rounded btn-outline-danger" id="deleteBtn">삭제</button>
								<button type="button" class="btn btn-rounded btn-outline-info" id="listBtn">목록</button>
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
	const currentUrl = location.href;
	const sliceUrl = currentUrl.split("/");
	const blogNo = sliceUrl[sliceUrl.length-1];
	
	function makeDetail(){
		$.ajax({
			url: "/api/blog/detail/"+blogNo,
			type : "get",
			headers: {
				"Authorization" : "Bearer " + sessionStorage.getItem("accessToken")	
			},
			success : function(result){
				$("#blogWriter").text(result.blogWriter);
				$("#blogTitle").text(result.blogTitle);
				$("#blogHit").html($("#blogHit").html() + " " +result.blogHit);
				$("#fileCnt").html($("#fileCnt").html() + " " +result.fileCnt);
				$("#blogDate").html($("#blogDate").html() + " " +result.blogDate);
				$("#blogContent").text(result.blogContent);
				
				let html = ``;
				if(result.blogFileList != null && result.blogFileList.length > 0){
					result.blogFileList.map(function(v,i){
						let fileImgPath = "${pageContext.request.contextPath}/resources/blog/assets/images/blog/blog-img1.jpg";
						if(checkImageType(v.fileName)){
							fileImgPath = v.fileSavepath.substring(2);
						}
						html += `
							<div class="col-md-2">
							<div class="card overflow-hidden">
								<div class="el-card-item pb-3">
									<div class="el-card-avatar mb-3 el-overlay-1 w-100 overflow-hidden position-relative text-center">
										<img src="\${fileImgPath}" class="d-block position-relative w-100" alt="user">
										<div class="el-overlay w-100 overflow-hidden">
											<ul class="list-style-none el-info text-white text-uppercase d-inline-block p-0">
												<li class="el-item d-inline-block my-0 mx-1">
													<a class=" btn default btn-outline image-popup-vertical-fit el-link text-white border-white"
													href="/api/blog/display?fileNo=\${v.fileNo}" target="_blank"> 
														<i class="ti ti-photo"></i>
													</a>
												</li>
												<li class="el-item d-inline-block my-0 mx-1">
													<a class="btn default btn-outline el-link text-white border-white" 
														href="/api/blog/download?fileNo=\${v.fileNo}"> 
														<i class="ti ti-download"></i>
													</a>
												</li>
											</ul>
										</div>
									</div>
									<div class="el-card-content text-center">
										<h4 class="mb-0 card-title">\${v.fileName}</h4>
										<p class="card-subtitle">\${v.fileFancysize}</p>
									</div>
								</div>
							</div>
						</div>
						`;
					});
				}
				$("#filesArea").html(html);
				
			},error : function(error, status, thrown){
				console.log(error);
				console.log(status);
				console.log(thrown);
				
				let errorMsg = "";
				if(error.status == 400){
					errorMsg = "잘못된 요청입니다! 다시 시도해주세요...!";
				}else if(error.status == 401){
					errorMsg = "인증이 필요한 요청입니다! 다시 시도해주세요...!";
				}else if(error.status == 403){
					errorMsg = "현재 페이지는 설정 권한으로는 접근이 불가능합니다...!";
				}
				
				let html = `
							<div class="card-body p-4">
								<span class="text-center d-block my-4 fs-5 text-dark fw-semibold link-primary">
									\${errorMsg}
								</span>
							</div>
				`;
				$(".detailArea").html(html);
			}
		});
	}
	
	makeDetail();
	
	function checkImageType(fileName){
		let pattern = /jpg|gif|png|jpeg/i;
		return fileName.match(pattern);
	}
})
</script>
</html>