<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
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
									<h4 class="fw-semibold mb-8">Blog CRUD 연습</h4>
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
						<div class="col-md-6">
							<div class="card shadow-none border">
								<div class="card-body">
									<h4 class="fw-semibold mb-3">새 게시물 만들기</h4>
									<div class="mb-4">
										<input type="text" class="form-control" id="blogTitle" placeholder="제목을 작성해주세요.">
									</div>
									<div class="form-floating mb-3">
										<textarea class="form-control h-140" placeholder="Leave a comment here" id="blogContent"></textarea>
										<label for="blogContent">게시글을 작성해주세요.</label>
									</div>
									<div class="d-flex align-items-center gap-6 flex-wrap">
										<div class="hstack align-self-center gap-3">
											<div class="hstack gap-6">
												<span class="p-0 hstack justify-content-center round-32 btn btn-primary rounded-circle"> 
													<i class="ti ti-photo"></i>
												</span> 
												<input type="file" class="form-control text-dark link-primary" id="blogFile" multiple="multiple" />
											</div>
										</div>
										<button class="btn btn-primary ms-auto" id="addBtn">등록</button>
									</div>
								</div>
							</div>
						</div>
						<div class="col-md-6">
							<div class="row" id="listArea">
								
							</div>
							<div class="row" id="pagingArea" style="display:none;">
								<div class="card text-center">
									<div class="card-body">
										<a href="javascript:void(0)" class="btn btn-primary">더보기</a>
									</div>
								</div>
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
	let addBtn = $("#addBtn");
	let listArea = $("#listArea");
	let pagingArea = $("#pagingArea");
	
	addBtn.on("click", function(){
		let title = $("#blogTitle").val();
		let content = $("#blogContent").val();
		let files = $("#blogFile")[0].files;
		
		if(title == null || title == ""){
			alert("제목을 입력해주세요!");
			return false;
		}
		
		if(content == null || content == ""){
			alert("내용을 입력해주세요!");
			return false;
		}
		
		for(let i = 0; i < files.length; i++){
			if(!isImageFile(files[i])){
				alert("이미지 파일만 넣어주세요!");
				return false;
			}
		}
		
		let formData = new FormData();
		formData.append("blogTitle", title);
		formData.append("blogContent", content);
		for(let i = 0; i < files.length; i++){
			formData.append("blogFile", files[i]);
		}
		
		$.ajax({
			url : "/api/blog/insert",
			type : "post",
			processData : false,
			contentType : false,
			data : formData,
			headers: {
				"Authorization" : "Bearer " + sessionStorage.getItem("accessToken")	
			},
			success : function(result){
				if(result === "OK"){
					alert("BLOG 게시글 작성 완료!");
					location.href = "/blog/list";
				}else{
					alert("BLOG 작성 실패, 다시 시도해주세요!");
				}
			},
			error: function(error, status, thrown){
				console.log(error);
				console.log(status);
				console.log(thrown);
			}
		});
	});
	
	function blogList(){
		$.ajax({
			url : "/api/blog/list?page=1",
			type : "get",
			headers: {
				"Authorization" : "Bearer " + sessionStorage.getItem("accessToken")	
			},
			success: function(result){
				let html = ``;
				if(result == null){
					html += `
						<div class="col-md-12">
							<div class="card overflow-hidden hover-img">
								<div class="card-body p-4">
									<span class="text-center d-block my-4 fs-5 text-dark fw-semibold link-primary">
										조회하실 Blog 내용이 존재하지 않습니다.
									</span>
								</div>
							</div>
						</div>
					`;
				}else{
					result.dataList.map(function(v,i){
						// 목록 item 만들기 시작
						html += `
							<div class="col-md-12">
								<div class="card overflow-hidden hover-img">
									<div id="carouselControls\${i}" class="carousel slide carousel-dark" data-bs-ride="carousel">`;
									if(v.blogFileList != null && v.blogFileList.length > 0){
										html += `
											<div class="carousel-inner">`;
										// 파일 목록을 이용하여 이미지 item 만들기
										v.blogFileList.map(function(v,i){
											let fileSavepath = v.fileSavepath.substring(2);
											let active = ``;
											if(i == 0)
												active = `active`;
											html += `
												<div class="carousel-item \${active}">
													<img src="\${fileSavepath}" class="d-block w-100" alt="modernize-img">
												</div>
											`;
										});
										html += `
											</div>
											<a class="carousel-control-prev" href="#carouselControls\${i}" role="button" data-bs-slide="prev"> 
												<span class="carousel-control-prev-icon" aria-hidden="true"></span>
												<span class="visually-hidden">Previous</span>
											</a>
											<a class="carousel-control-next" href="#carouselControls\${i}" role="button" data-bs-slide="next"> 
												<span class="carousel-control-next-icon" aria-hidden="true"></span>
												<span class="visually-hidden">Next</span>
											</a>
										`;
									}else{
										html += `
											<div class="carousel-inner">
												<div class="carousel-item active">
													<img src="${pageContext.request.contextPath}/resources/blog/assets/images/blog/blog-img2.jpg"
													class="d-block w-100" alt="modernize-img">
												</div>
											</div>
										`;
									}
								html += `
									</div>
									<div class="position-relative">
										<img src="\${v.memProfileimg}" alt="modernize-img" class="img-fluid rounded-circle position-absolute bottom-0 start-0 mb-n9 ms-9" width="40" height="40" data-bs-toggle="tooltip" data-bs-placement="top" data-bs-title="Addie Keller">
									</div>
									<div class="card-body p-4">
										<span class="badge text-bg-light fs-2 py-1 px-2 lh-sm  mt-3">\${v.blogWriter}</span>
										<a class="d-block my-4 fs-5 text-dark fw-semibold link-primary" href="/blog/detail/\${v.blogNo}">\${v.blogTitle}</a>
										<div class="d-flex align-items-center gap-4">
											<div class="d-flex align-items-center gap-2">
												<i class="ti ti-eye text-dark fs-5"></i>\${v.blogHit}
											</div>
											<div class="d-flex align-items-center gap-2">
												<i class="ti ti-file text-dark fs-5"></i>\${v.fileCnt}
											</div>
											<div class="d-flex align-items-center fs-2 ms-auto">
												<i class="ti ti-clock text-dark"></i>&nbsp;\${v.blogDate}
											</div>
										</div>
									</div>
								</div>
							</div>
						`;
					});
				}
				if(result.totalPage > 1){
					pagingArea.show();
				}
				listArea.html(html);	
			},
			error : function(error, status, thrown){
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
					<div class="col-md-12">
						<div class="card overflow-hidden hover-img">
							<div class="card-body p-4">
								<span class="text-center d-block my-4 fs-5 text-dark fw-semibold link-primary">
									\${errorMsg}
								</span>
							</div>
						</div>
					</div>
				`;
				listArea.html(html);
			}
		});
	}
	
	blogList();
});

function isImageFile(file){
	let ext = file.name.split(".").pop().toLowerCase();	// 파일명에서 확장자를 가져온다.
	// 확장자 중 이미지에 해당하는 확장자가 아닌 경우 포함되어 있는 문자가 없으니까 -1(false)가 리턴
	// 확장자 중 이미지 확장자가 포함되어 있다면 0보다 큰 수 일테니 true가 리턴
	return ($.inArray(ext, ["jpg","jpeg","gif","png"]) === -1) ? false: true;
}
</script>
</html>

















