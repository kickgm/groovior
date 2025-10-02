<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>

<!DOCTYPE html>
<html lang="ko" dir="ltr" data-bs-theme="light" data-color-theme="Blue_Theme" data-layout="vertical">
<head>
  <meta charset="UTF-8" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Issue 등록 - GroupWare</title>
  <%@ include file="/module/headPart.jsp" %>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/assets/libs/sweetalert2/dist/sweetalert2.min.css">
  <sec:authentication property="principal.member" var="member"/>
  
  <style>
    .modal-title { font-weight: 700; color: var(--bs-primary); }
    .thumb-card { width: 140px; }
    .nowrap { white-space: nowrap; }
  </style>
</head>

<%@ include file="/module/header.jsp" %>
<body>
<%@ include file="/module/aside.jsp" %>

<%-- 수정 모드 판단 및 변수 설정 --%>
<c:set var="status" value="${status}" />
<c:set var="isUpdate" value="${status eq 'u'}" />
<c:set var="issueVO" value="${issueVO}" />

<div class="body-wrapper">
  <div class="container-fluid">

    <div class="card bg-info-subtle shadow-none position-relative overflow-hidden mb-4">
      <div class="card-body px-4 py-3">
        <div class="row align-items-center">
          <div class="col-9">
            <h4 class="fw-semibold mb-8">프로젝트 &gt; 이슈 <c:choose><c:when test="${isUpdate}">수정</c:when><c:otherwise>등록</c:otherwise></c:choose></h4>
            <nav aria-label="breadcrumb">
              <ol class="breadcrumb mb-0">
                <li class="breadcrumb-item"><a class="text-muted text-decoration-none" href="${pageContext.request.contextPath}/main/dashboard">Home</a></li>
                <li class="breadcrumb-item"><a class="text-muted text-decoration-none" href="${pageContext.request.contextPath}/project/dashboard">Project</a></li>
                <li class="breadcrumb-item"><a class="text-muted text-decoration-none" href="${pageContext.request.contextPath}/project/issues/lists?prjctNo=${isUpdate ? issueVO.prjctNo : prjctNo}">Issue</a></li>
                <li class="breadcrumb-item active" aria-current="page"><c:choose><c:when test="${isUpdate}">수정</c:when><c:otherwise>등록</c:otherwise></c:choose></li>
              </ol>
            </nav>
          </div>
        </div>
      </div>
    </div>

    <div class="card rounded-3">
      <div class="card-header bg-primary-subtle">
        <h5 class="modal-title mb-0">이슈 <c:choose><c:when test="${isUpdate}">수정</c:when><c:otherwise>등록</c:otherwise></c:choose></h5>
      </div>

      <div class="card-body">
        <form id="issueForm"
              action="${pageContext.request.contextPath}/project/issues/<c:choose><c:when test="${isUpdate}">update</c:when><c:otherwise>insert</c:otherwise></c:choose>"
              method="post"
              enctype="multipart/form-data">

          <input type="hidden" name="prjctNo" value="${isUpdate ? issueVO.prjctNo : prjctNo}"/>
          
          <c:if test="${isUpdate}">
              <input type="hidden" name="issueNo" value="${issueVO.issueNo}"/>
              <input type="hidden" name="fileGroupNo" value="${issueVO.fileGroupNo}"/>
          </c:if>

		  <div class="mb-3">
		    <div class="row g-3">
		      <div class="col-md-6">
		        <label for="issueTitle" class="form-label">제목</label>
		        <div class="d-flex align-items-center">
		          <input type="text" class="form-control" id="issueTitle" name="issueTitle"
		                 placeholder="제목을 입력하세요" required 
                         value="${isUpdate ? issueVO.issueTitle : ''}" /> <%-- 기존 값 바인딩 --%>

						 <div class="form-check form-switch ms-3 mb-0">
						                     <input class="form-check-input danger"
						 		                   type="checkbox"
						 		                   id="emrgncyYn"
						 		                   name="emrgncyYn"
						 		                   value="Y" 
                                                   ${isUpdate and issueVO.emrgncyYn eq 'Y' ? 'checked' : ''} /> <%-- 기존 값 바인딩 --%>
						 		            <label class="form-check-label nowrap ms-2" for="emrgncyYn">긴급</label>
						 		          </div>
		        </div>
		      </div>
		    </div>
		  </div>

		  <div class="row g-3">
            <div class="col-md-6">
              <label for="issueTy" class="form-label">이슈 유형</label>
              <select class="form-select" id="issueTy" name="issueTy" required>
                <option value="">선택</option>
                <option value="05002" ${isUpdate and issueVO.issueTy eq '05002' ? 'selected' : ''}>현장</option>
                <option value="05003" ${isUpdate and issueVO.issueTy eq '05003' ? 'selected' : ''}>설계</option>
                <option value="05001" ${isUpdate and issueVO.issueTy eq '05001' ? 'selected' : ''}>민원</option>
                <option value="05004" ${isUpdate and issueVO.issueTy eq '05004' ? 'selected' : ''}>안전</option>
                <option value="05005" ${isUpdate and issueVO.issueTy eq '05005' ? 'selected' : ''}>기타</option>
              </select>
            </div>
			<div class="col-md-6">
              <label for="issueSttus" class="form-label">진행 상태</label>
              <select class="form-select" id="issueSttus" name="issueSttus" required>
                <option value="">선택</option>
                <%-- 등록 시 기본값 '대기' 선택, 수정 시 기존 값 선택 --%>
                <option value="21001" ${!isUpdate or issueVO.issueSttus eq '21001' ? 'selected' : ''}>대기</option> 
				<option value="21002" ${isUpdate and issueVO.issueSttus eq '21002' ? 'selected' : ''}>처리중</option>
                <option value="21003" ${isUpdate and issueVO.issueSttus eq '21003' ? 'selected' : ''}>처리완료</option>
                <option value="22004" ${isUpdate and issueVO.issueSttus eq '22004' ? 'selected' : ''}>반려</option> <%-- 매퍼 기준 추가 --%>
                </select>
            </div>
          </div>

          <div class="mt-3">
            <label for="assignee" class="form-label">담당자</label>
            <select class="form-select" id="assignee" name="issueManager" required>
              <option value="" selected disabled>프로젝트 참여자 목록 로드 중...</option>
              <%-- JS에서 기존 값 선택 처리 --%>
            </select>
          </div>
          <div class="mt-4">
            <label for="issueCn" class="form-label">이슈 내용</label>
            <textarea class="form-control" id="issueCn" name="issueCn" rows="6"
                      placeholder="이슈 상세 내용을 입력하세요"><c:out value="${isUpdate ? issueVO.issueCn : ''}"/></textarea> <%-- 기존 값 바인딩 --%>
          </div>
          
          <%-- 수정 모드: 기존 파일 목록 표시 및 삭제 기능 추가 --%>
          <c:if test="${isUpdate and not empty issueVO.fileList}">
              <div class="mt-4">
                  <label class="form-label d-block">기존 첨부 파일 (삭제할 파일 선택 후 하단 [수정] 버튼을 눌러 적용)</label>
                  <div id="existingFiles" class="d-flex flex-wrap gap-3 mt-1">
                      <c:forEach var="file" items="${issueVO.fileList}">
                          <div class="card shadow-sm thumb-card" data-file-no="${file.fileNo}">
                              <div class="card-body p-2 d-flex flex-column">
                                  <small class="text-truncate" title="${file.originalNm}">
                                      <c:out value="${file.originalNm}"/>
                                  </small>
                                  <small class="text-muted mt-1"><c:out value="${file.fileFancysize}"/></small>
                                  <button type="button" class="btn btn-sm btn-danger mt-2 delete-existing-file" data-file-no="${file.fileNo}">
                                      삭제
                                  </button>
                              </div>
                          </div>
                      </c:forEach>
                  </div>
              </div>
          </c:if>

          <div class="mt-4">
            <label class="form-label d-block" for="uploadFiles">첨부파일 업로드</label>
            <input type="file" class="form-control" id="uploadFiles" name="uploadFiles" multiple
                   accept="image/*,application/pdf,.doc,.docx,.xls,.xlsx" />
            <div class="form-text">여러 파일을 선택할 수 있습니다. (이미지/문서 등)</div>

            <div id="previewList" class="d-flex flex-wrap gap-3 mt-3"></div>
          </div>

          <div class="d-flex justify-content-end gap-2 mt-4">
            <a class="btn btn-light" href="${pageContext.request.contextPath}/project/issues/lists?prjctNo=${isUpdate ? issueVO.prjctNo : prjctNo}">취소</a>
            <button type="submit" class="btn btn-primary"><c:choose><c:when test="${isUpdate}">수정</c:when><c:otherwise>등록</c:otherwise></c:choose></button>
          </div>
        </form>
      </div>
    </div>

  </div>
</div>

<%@ include file="/module/footerPart.jsp" %>
<script src="${pageContext.request.contextPath}/resources/assets/libs/sweetalert2/dist/sweetalert2.min.js"></script>

<script>
$(function () {
  
  // EL 표현식의 안전한 사용을 위해 JSTL로 감싸진 변수를 사용합니다.
  const PRJCT_NO = ${isUpdate ? issueVO.prjctNo : prjctNo}; 
  const CONTEXT_PATH = '${pageContext.request.contextPath}';
  const IS_UPDATE = ${isUpdate}; // 수정 모드 여부
  const CURRENT_MANAGER = IS_UPDATE ? '${issueVO.issueManager}' : ''; // 기존 담당자 사원번호

  /**
   * 프로젝트 참여자 목록을 AJAX로 로드하여 드롭다운을 채우는 함수
   */
  const loadParticipants = function() {
      const $assigneeSelect = $('#assignee');
      
      $assigneeSelect.empty().append('<option value="" selected disabled>담당자 목록 로드 중...</option>');

      $.ajax({
          url: CONTEXT_PATH + '/project/issues/participants', // Controller API
          type: 'GET',
          data: { prjctNo: PRJCT_NO },
          dataType: 'json',
          success: function(participants) {
              // 목록 로드 성공 시 초기 선택 옵션 설정
              $assigneeSelect.empty().append('<option value="" selected disabled>담당자 선택</option>');

              if (participants && participants.length > 0) {
                  $.each(participants, function(index, p) {
                      
                      // 이름 (직급) - 부서명 형식
                      const empNm = p.empNm || "";
                      const jbgdNm = p.jbgdNm || ""; // 직급명
                      const deptNm = p.deptNm || ""; // 부서명

                      // 요청 형식 반영: 이름 (직급) - 부서명
                      const optionText = `\${empNm} (\${jbgdNm}) - \${deptNm}`;
                      
                      const $option = $('<option/>')
                          .val(p.empNo) // DB 저장값: 사원번호
                          .text(optionText); // 사용자 표시값
                          
                      // 수정 모드일 때 기존 담당자 선택
                      if (IS_UPDATE && p.empNo === CURRENT_MANAGER) {
                          $option.attr('selected', true);
                      }

                      $assigneeSelect.append($option);
                  });
              } else {
                  $assigneeSelect.empty().append('<option value="" selected disabled>참여자가 존재하지 않습니다. 프로젝트 관리자에게 문의하세요.</option>');
              }
          },
          error: function(xhr) {
              console.error("참여자 목록 로드 실패:", xhr);
              $assigneeSelect.empty().append('<option value="" selected disabled>목록 로드 실패 (F12 콘솔 확인)</option>');
          }
      });
  };
  
  // 페이지 로드 시 참여자 목록 로드 실행
  loadParticipants();

  // 폼 관련 로직 (기존 유지)
  const $form    = $('#issueForm');
  const $files   = $('#uploadFiles');
  const $preview = $('#previewList');
  
  // 수정 모드: 삭제할 파일 번호를 담을 배열
  const deletedFiles = [];

  // 파일 미리보기 (jQuery + on('change'))
  $files.on('change', function () {
    $preview.empty();
    const files = this.files ? Array.from(this.files) : [];

    files.forEach(function (file) {
      const $card = $('<div/>', { class: 'card shadow-sm thumb-card' });

      if (file.type && file.type.startsWith('image/')) {
        const reader = new FileReader();
        reader.onload = function (e) {
          $('<img/>', {
            class: 'img-fluid rounded-2',
            alt: file.name,
            src: e.target.result
          }).appendTo($card);
        };
        reader.readAsDataURL(file);
      } else {
        const $body = $('<div/>', { class: 'card-body p-2' });
        $('<div/>', {
          class: 'small text-truncate',
          title: file.name,
          text: file.name
        }).appendTo($body);
        $card.append($body);
      }

      $preview.append($card);
    });
  });
  
  // 기존 파일 삭제 처리 (수정 모드일 때만 동작)
  $(document).on('click', '.delete-existing-file', function() {
      const $btn = $(this);
      const fileNo = $btn.data('fileNo');
      const $fileCard = $btn.closest('.thumb-card');
      
      Swal.fire({
          title: '파일 삭제 예약',
          text: '이 파일을 정말 삭제하시겠습니까? 저장(수정) 버튼을 누르면 서버에서 삭제됩니다.',
          icon: 'warning',
          showCancelButton: true,
          confirmButtonColor: '#d33',
          cancelButtonColor: '#6c757d',
          confirmButtonText: '확인',
          cancelButtonText: '취소'
      }).then((result) => {
          if (result.isConfirmed) {
              // 중복 방지
              if (!deletedFiles.includes(fileNo)) {
                  deletedFiles.push(fileNo); // 배열에 파일 번호 추가
              }
              $fileCard.hide(); // 화면에서 숨김 처리
              Swal.fire('파일 삭제 예정', '수정 완료 시 적용됩니다.', 'success');
          }
      });
  });


  // 제출 검증 (jQuery + on('submit'))
  $form.on('submit', function (e) {
    const title     = $.trim($('#issueTitle').val());
    const issueType = $.trim($('#issueTy').val());
    const status    = $.trim($('#issueSttus').val());
    const assignee  = $.trim($('#assignee').val()); // 담당자 필드 검증 추가

    if (!title || !issueType || !status || !assignee) {
      e.preventDefault();
      Swal.fire('경고', '제목, 이슈 유형, 진행 상태, 담당자는 필수입니다.', 'warning');
      return false;
    }
    
    // 수정 모드일 때, 삭제할 파일 번호를 hidden 필드로 추가
    if (IS_UPDATE) {
        deletedFiles.forEach(function(fileNo) {
            $('<input>').attr({
                type: 'hidden',
                name: 'deleteFileNos',
                value: fileNo
            }).appendTo($form);
        });
    }
  });

});
</script>

</body>
</html>