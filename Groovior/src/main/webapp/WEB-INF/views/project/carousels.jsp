<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>


<c:set var="pno" value="${project.prjctNo}" />
	<c:if test="${empty pno }">
		<c:set var="pno" value="${prjctNo }" />
	</c:if>
	<c:if test="${empty pno }">
		<c:set var="pno" value="${param.prjctNo }" />
	</c:if>

<style>
	/* Modernize 추가 컬러 */
	.text-purple {
	  color: #6f42c1 !important;  /* 보라색 글자 */
	}
	
	.bg-purple-subtle {
	  background-color: #f3e8ff !important; /* 연보라 배경 */
	}
	
	.text-bg-purple {
	  background-color: #6f42c1 !important;
	  color: #fff !important;
	}
	
	.bg-teal-subtle {
	  background-color: #e0f7f5 !important; /* 연한 청록색 */
	}
	
	.bg-orange-subtle {
	  background-color: #fff4e0 !important; /* 연한 주황색 */
	}
	
	.bg-pink-subtle {
	  background-color: #ffe0f0 !important; /* 연한 분홍색 */
	}
	
	.bg-sky-subtle {
	  background-color: #e0f2ff !important; /* 아주 연한 하늘색 */
	}
	
	.bg-mint-subtle {
	  background-color: #e6fff5 !important; /* 연한 민트색 */
	}
	
	
	.bg-lavender-subtle {
	  background-color: #f4e8ff !important; /* 연한 보라/라벤더색 */
	}
	
	.project_btn_wrap {
	    display: inline-block;
	    width: 100%;
	    z-index: 1
	}
	.project_btn_wrap .item{width:calc(12.5% - 8.75px); display: inline-block; float:left; margin-right:10px;}
	.project_btn_wrap .item:last-child{margin-right:0;}
	@media (max-width: 1200px) {
		.project_btn_wrap .item{width:calc(25% - 7.5px);}
		.project_btn_wrap .item:nth-child(4n){margin-right:0;}
	}
	@media (max-width: 650px) {
		.project_btn_wrap .item{width:calc(50% - 5px);}
		.project_btn_wrap .item:nth-child(2n){margin-right:0;}
	}
	
	 /* 선택된 카드 시각 강조 */
	  #project-carousel .card.is-selected {
	    border: 2px solid #878787 !important; /* primary */
	    box-shadow: 0 0.5rem 1.25rem rgba(13,110,253,.25);
	    transform: translateY(-2px);
	    transition: box-shadow .2s ease, transform .2s ease;
	  }
</style>




<!-- 캐러셀 -->
<div id="project-carousel" class="counter-carousel owl-theme project_btn_wrap">

   <!-- 자료함 -->
  <div class="item">
    <div class="card border-0 card-hover bg-lavender-subtle shadow-none position-relative">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/design.svg" width="50" height="50" class="mb-3" alt="자료함" />
          <p class="fw-semibold fs-3 text-primary mb-1">자료함</p>
          <a href="/project/files?prjctNo=${pno}" class="stretched-link" aria-label="자료함으로 이동"></a>
        </div>
      </div>
    </div>
  </div>

 <!-- 견적서  -->
  <div class="item">
    <div class="card border-0 card-hover bg-danger-subtle shadow-none position-relative" data-bs-theme="light">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/calculator.svg" width="50" height="50" class="mb-3" alt="견적서" />
          <p class="fw-semibold fs-3 text-danger mb-1">견적서</p>
          <a href="/project/estimate?prjctNo=${pno}" class="stretched-link" aria-label="견적서로 이동"></a>
        </div>
      </div>
    </div>
  </div>
  
  <!-- 일감 리스트 -->
  <div class="item">
    <div class="card border-0 card-hover bg-sky-subtle shadow-none position-relative">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/tasksboard.svg" width="50" height="50" class="mb-3" alt="일감 리스트" />
          <p class="fw-semibold fs-3 text-info mb-1">일감 리스트</p>
          <a href="/project/tasks?prjctNo=${pno}" class="stretched-link" aria-label="일감 리스트로 이동"></a>
        </div>
      </div>
    </div>
  </div>
 
 
  <!-- 칸반보드 -->
  <div class="item">
    <div class="card border-0 card-hover bg-orange-subtle shadow-none position-relative">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/kanban.svg" width="50" height="50" class="mb-3" alt="칸반보드 관리" />
          <p class="fw-semibold fs-3 text-success mb-1">칸반보드</p>
          <a href="/project/kanban?prjctNo=${pno}" class="stretched-link" aria-label="칸반보드로 이동"></a>
        </div>
      </div>
    </div>
  </div>
 
<!-- 간트차트 -->
  <div class="item">
    <div class="card border-0 card-hover bg-mint-subtle shadow-none position-relative">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/gantt-chart.svg" width="50" height="50" class="mb-3" alt="간트차트 관리" />
          <p class="fw-semibold fs-3 text-success mb-1">간트차트</p>
          <a href="/project/gantt?prjctNo=${pno}" class="stretched-link" aria-label="간트차트로 이동"></a>
        </div>
      </div>
    </div>
  </div>
  


  <!-- 현장사진 -->
  <div class="item">
    <div class="card border-0 card-hover bg-orange-subtle shadow-none position-relative">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/camera.svg" width="50" height="50" class="mb-3" alt="현장사진" />
          <p class="fw-semibold fs-3 text-warning mb-1">현장사진</p>
          <a href="/project/photos/list?prjctNo=${pno}" class="stretched-link" aria-label="현장사진으로 이동"></a>
        </div>
      </div>
    </div>
  </div>


  
  <!-- 이슈 관리 -->
  <div class="item">
    <div class="card border-0 card-hover bg-pink-subtle shadow-none position-relative">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/cwarning.svg" width="50" height="50" class="mb-3" alt="이슈 관리" />
          <p class="fw-semibold fs-3 text-danger mb-1">이슈 관리</p>
         <a href="/project/issues/lists?prjctNo=${pno}" class="stretched-link" aria-label="이슈 관리로 이동"></a>
        </div>
      </div>
    </div>
  </div>
  
  
    
 <!-- 프로젝트 정보 -->
  <div class="item">
    <div class="card border-0 card-hover bg-success-subtle shadow-none position-relative" data-bs-theme="light">
      <div class="card-body">
        <div class="text-center">
          <img src="/resources/assets/images/svgs/info.svg" width="50" height="50" class="mb-3" alt="프로젝트 정보" />
          <p class="fw-semibold fs-3 text-success mb-1">정보</p>
          <a href="/project/info?prjctNo=${pno}" class="stretched-link" aria-label="프로젝트 정보로 이동"></a>
        </div>
      </div>
    </div>
  </div>
  

</div>

<!-- (교체) jQuery 스크립트: 자동/클릭 하이라이트 -->
<script>
$(function(){
	  var currentURL = window.location.pathname + window.location.search; 
	  var $cards = $("#project-carousel .card");
	  var $links = $("#project-carousel a.stretched-link");

	  // 1) 현재 URL과 같은 href 가진 a 태그 찾기
	  var activeIndex = -1;
	  for(var i=0; i<$links.length; i++){
	    if($links.eq(i).attr("href") === currentURL){
	      activeIndex = i;
	      break;
	    }
	  }

	  // 2) 찾았으면 해당 위치의 카드에 is-selected 추가
	  if(activeIndex !== -1){
	    $cards.eq(activeIndex).addClass("is-selected");
	  }

	  // 3) 클릭 시 시각 피드백
	  $links.on("click", function(){
	    $cards.removeClass("is-selected");
	    var idx = $links.index(this); // 클릭한 a 태그의 순서
	    $cards.eq(idx).addClass("is-selected");
	  });
	  
	  
	  <c:if test="${empty pno}">
	  	console.warn('carousel.jsp: prjctNo가 비어 있습니다. 링크가 올바르게 동작하지 않을 수 있어요.');
	  </c:if>
	});
</script>

