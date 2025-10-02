<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.6/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-4Q6Gf2aSP4eDXB8Miphtr37CMZZQ5oXLH2yaXMJ2w8e2ZtHTl7GptT4jmndRuHDT" crossorigin="anonymous">
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<!-- 
[아래 결과처럼 출력해주세요.]
	
	유저ID			a001
	패스워드			1234
	이름				조현준
	E-MAIL			
	생년월일			2023년 08월 25일
	성별				남자
	개발자여부			개발자
	외국인여부			외국인
	국적				대한민국
	소유차량			소유차량 없음
	취미				운동 영화시청
	우편번호			45617
	주소				대전광역시 서구  오류동
	카드1(번호)		1451-1234-1234-1122
	카드1(유효년월)	2040년 09월 09일
	카드2(번호)		1234-1234-1234-1234
	카드2(유효년월)	2040년 09월 09일
	소개				반갑습니다
	
	** 조건
	- 선택한 성별에 따라 남자/여자로 나타내주세요.
	- 개발자 여부 체크에 따라 개발자/일반으로 나타내주세요.
	- 외국인 여부 체크에 따라 외국인/내국인으로 나타내주세요.
	- 국적에 따라 대한민국/독일/호주/캐나다로 나타내주세요.
	- 소유차량 선택에 따라 소유차량 없음/JEEP/VOLVO/BMW/AUDI로 나타내주세요.
		선택 갯수에 따라 아래처럼 출력해주세요.
		> 소유차량 없음
		> JEEP
		> JEEP VOLVO AUDI
	- 취미 선택에 따라 운동/영화시청/음악감상로 나타내주세요.
		선택 갯수에 따라 아래처럼 출력해주세요.
		> 취미 없음
		> 음악감상
		> 운동 영화시청
	- 날짜는 꼭 포멧을 지정해서 출력하지 않고 날짜 데이터만 출력해도 됩니다 -->
	
<table class="table table-dark table-striped">
	<tr>
		<td>유저ID</td>
<%-- 		<td>${total.userId}</td> --%>
		<td>${member.userId}</td>
	</tr>
	<tr>
		<td>패스워드</td>
<%-- 		<td>${total.password}</td> --%>
		<td>${member.password}</td>
	</tr>
	<tr>
		<td>이름</td>
<%-- 		<td>${total.userName}</td> --%>
		<td>${member.userName}</td>
	</tr>
	<tr>
		<td>E-MAIL</td>
<%-- 		<td>${total.email}</td> --%>
		<td>${member.email}</td>
	</tr>
	<tr>
		<td>생년월일</td>
<%-- 		<td>${total.dateOfBirth}</td> --%>
		<td>${member.dateOfBirth}</td>
	</tr>
	<tr>
		<td>성별</td>
<%-- 		<td>${total.gender}</td> --%>
		<td>${member.gender}</td>
	</tr>
	<tr>
		<td>개발자여부</td>
<%-- 		<td>${total.developer}</td> --%>
		<td>${member.developer}</td>
	</tr>
	<tr>
		<td>외국인여부</td>
<%-- 		<td>${total.foreigner}</td> --%>
		<td>${member.foreigner}</td>
	</tr>
	<tr>
		<td>국적</td>
<%-- 		<td>${total.nationality}</td> --%>
		<td>${member.nationality}</td>
	</tr>
	<tr>
		<td>소유차량</td>
<%-- 		<td>${total.carList}</td> --%>
		<td>${member.carList}</td>
	</tr>
	<tr>
		<td>취미</td>
<%-- 		<td>${total.hobbyList}</td> --%>
		<td>${member.hobbyList}</td>
	</tr>
	<tr>
		<td>우편번호</td>
<%-- 		<td>${total.postCode}</td> --%>
		<td>${member.address.postCode}</td>
	</tr>
	<tr>
		<td>주소</td>
<%-- 		<td>${total.location}</td> --%>
		<td>${member.address.location}</td>
	</tr>
	<tr>
		<td>카드1(번호)</td>
<%-- 		<td>${total.no[0]}</td> --%>
		<td>${member.cardList[0].no}</td>
	</tr>
	<tr>
		<td>카드1(유효년월)</td>
<%-- 		<td>${total.validMonth[0]}</td> --%>
		<td>${member.cardList[0].validMonth}</td>
	</tr>
	<tr>
		<td>카드2(번호)</td>
<%-- 		<td>${total.no[1]}</td> --%>
		<td>${member.cardList[1].no}</td>
	</tr>
	<tr>
		<td>카드2(유효년월)</td>
<%-- 		<td>${total.validMonth[1]}</td> --%>
		<td>${member.cardList[1].validMonth}</td>
	</tr>
	<tr>
		<td>소개</td>
		<td></td>
	</tr>
</table>
	
	
</body>
</html>