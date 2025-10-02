<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<style>
.container, .container-lg, .container-md, .container-sm, .container-xl, .container-xxl{ max-width: 1450px !important;}
.body-wrapper{ padding-top:50px !important;}
html[data-boxed-layout=boxed] .container-fluid, html[data-boxed-layout=boxed] .container-lg, html[data-boxed-layout=boxed] 
.container-md, html[data-boxed-layout=boxed] .container-sm, html[data-boxed-layout=boxed] .container-xl, html[data-boxed-layout=boxed] .container-xxl
{max-width: 1450px !important;}


.noti-item.is-unread { background: var(--bs-primary-bg-subtle); }
/* 숫자 배지: 위치/겹침 고정 */
#chatTotalBadge{
  position: absolute !important;
  top: -6px !important;
  right: -6px !important;
  z-index: 20 !important;

  font-size: .70rem;
  line-height: 1;
  padding: .25rem .40rem;
  min-width: 1.25rem;
  text-align: center;
}

/* 부트스트랩이 .badge:empty를 숨기는 걸 막는다 (혹시 비어도 보이게) */
.badge:empty { display: inline-block !important; }


/* ▼▼ 막대(왼쪽 보더)만 강제로 추가 — 배경/글자색은 손대지 않음 ▼▼ */
.app-calendar .fc-daygrid-block-event{
  border-left: 4px solid #111 !important;   /* ← 막대 색상(검은 계열) */
  border-top: 0 !important;
  border-right: 0 !important;
  border-bottom: 0 !important;
}


/* 겹칠 때 살짝 간격 */
.app-calendar .fc-daygrid-event-harness{ margin-bottom: 4px; }

.app-calendar .fc-daygrid-block-event .fc-event-main,
.app-calendar .fc-daygrid-block-event .fc-event-main-frame,
.app-calendar .fc-daygrid-block-event .fc-event-title-container{
  margin-left:0 !important;
  padding-left:0 !important;
}
.app-calendar .fc-daygrid-block-event .fc-event-title-container{
  display:block !important;   /* inline-block → block */
  width:100% !important;
  border-radius:9999px !important;
}

</style>