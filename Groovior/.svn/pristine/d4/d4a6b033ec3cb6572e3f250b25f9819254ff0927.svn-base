<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="ko" dir="ltr" data-bs-theme="light" data-color-theme="Blue_Theme" data-layout="vertical">
<head>
  <meta charset="UTF-8" />
  <title>견적 등록</title>
  <%@ include file="/module/headPart.jsp" %>
</head>
<body>
  <%@ include file="/module/header.jsp" %>
  <%@ include file="/module/aside.jsp" %>

  <div class="body-wrapper">
    <div class="container-fluid">

      <!-- 상단 브레드크럼 -->
      <div class="card bg-info-subtle shadow-none position-relative overflow-hidden mb-4">
        <div class="card-body px-4 py-3">
          <div class="row align-items-center">
            <div class="col-9">
              <h4 class="fw-semibold mb-8">견적 등록</h4>
              <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                  <li class="breadcrumb-item">
                    <a class="text-muted text-decoration-none" href="${pageContext.request.contextPath}/main/dashboard">Home</a>
                  </li>
                  <li class="breadcrumb-item">
                    <a class="text-muted text-decoration-none" href="${pageContext.request.contextPath}/project/dashboard">Project</a>
                  </li>
                  <li class="breadcrumb-item" aria-current="page">Estimate Insert</li>
                </ol>
              </nav>
            </div>
          </div>
        </div>
      </div>

      <!-- 등록 폼 -->
      <div class="card">
        <div class="card-body">
          <form action="${pageContext.request.contextPath}/project/estimateInsert" 
                method="post" enctype="multipart/form-data">
            
            <input type="hidden" name="prjctNo" value="${prjctNo}">

            <!-- 제목 -->
            <div class="mb-3">
              <label for="estTitle" class="form-label">제목</label>
              <input type="text" class="form-control" id="estTitle" name="prqudoTitle" 
                     placeholder="예) 2025-3분기 인테리어 공사 견적" required>
            </div>

		    <!-- 견적비용 -->
			<div class="mb-3">
			  <label for="estPriceDisplay" class="form-label">견적비용</label>
			  <div class="input-group">
			    <span class="input-group-text">₩</span>
			    <!-- 화면 표시용 (콤마 포함) -->
			    <input type="text" class="form-control" id="estPriceDisplay" inputmode="numeric" 
			           placeholder="예) 40,500,000" required>
			    <!-- 서버 전송용 (순수 숫자) -->
			    <input type="hidden" id="estPrice" name="estmtAmount">
			  </div>
			  <div class="form-text">숫자만 입력해도 자동으로 천단위로 표시됩니다.</div>
			</div>

            <!-- 파일 업로드 -->
            <div class="mb-3">
              <label for="estFile" class="form-label">파일 업로드</label>
              <input class="form-control" type="file" id="estFile" name="uploadFiles" 
                     accept=".xlsx,.xls,.pdf,.doc,.docx,.hwp,.hwpx">
              <div class="form-text">엑셀/문서/PDF 업로드 가능</div>
            </div>

            <!-- 내용 -->
            <div class="mb-3">
              <label for="estContent" class="form-label">내용</label>
              <textarea class="form-control" id="estContent" name="prqudoCn" rows="6"
                        placeholder="견적 상세 내용을 입력하세요." required></textarea>
            </div>

            <!-- 버튼 영역 -->
            <div class="d-flex justify-content-end">
              <a href="${pageContext.request.contextPath}/project/estimate?prjctNo=${prjctNo}" 
                 class="btn btn-light me-2">취소</a>
              <button type="submit" class="btn btn-primary">등록</button>
            </div>

          </form>
        </div>
      </div>

    </div>
  </div>

  <%@ include file="/module/footerPart.jsp" %>
  
  <script type="text/javascript">
  document.addEventListener("DOMContentLoaded", () => {
	  const displayEl = document.getElementById("estPriceDisplay");
	  const hiddenEl  = document.getElementById("estPrice");

	  function onlyDigits(value) {
	    return (value || "").replace(/[^\d]/g, "");
	  }

	  displayEl.addEventListener("input", () => {
	    const digits = onlyDigits(displayEl.value);
	    displayEl.value = digits ? Number(digits).toLocaleString("ko-KR") : "";
	    hiddenEl.value = digits || "";
	  });
	});
  </script>
</body>
</html>
