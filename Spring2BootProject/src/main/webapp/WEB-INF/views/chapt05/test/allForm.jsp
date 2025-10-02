<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<!-- 
		문제01) 회원가입 양식을 만들고 서버로 전송해주세요.
			항 목		|	name							|		value
		───────────────────────────────────────────────────────────────────────────
			아이디		|	userId 							|
			비밀번호	|	password  						|
			이름		|	userName 						|
			이메일		|	eamil 							|
			생년월일	|	dateOfBirth 					|
			성별		|	gender							|	남자(male), 여자(female)
		개발자 여부		|	developer						|	개발자(Y), 비개발자(null)
		외국인 여부		|	foreigner						|	외국인(true), 내국인(false)
			국적		|	nationality						|	대한민국(korea),독일(germany),캐나다(canada),미국(usa)
			소유차량	|	cars, carArray, carList			|	BMW,AUDI,VOLVO,JEEP
			취미		|	hobby, hobbyArray, hobbyList	|	운동(sports),독서(book),영화감상(movie),음악감상(music)
			우편번호	|	postCode						|
			주소		|	location						|
		카드1-번호		|	no								|
		카드1-유효년월	|	validMonth						|	날짜 데이터
		카드2-번호		|	no								|
		카드2-유효년월	|	validMonth						|	날짜 데이터
			소개		|	introduction					|
		───────────────────────────────────────────────────────────────────────────
		** 사용 변수 및 타입은 자유
		문제02) 입력한 데이터를 '/chapt05/test/result'로 전송해주세요. (result.jsp는 'chapt05/test/result.jsp')	
	
	 -->
	 
	<form action="/chapt05/test/result" method="POST">
		아이디 : <input type="text" name="userId" id=""><br>
		비밀번호 : <input type="password" name="password" id=""><br>
		이름 : <input type="text" name="userName" id=""><br>
		이메일 : <input type="text" name="email" id=""><br>
		생년월일 : <input type="text" name="dateOfBirth" id=""><br>
		성별 : <input type="radio" name="gender" id="" value="M">남<br>
		<input type="radio" name="gender" id="" value="W">여<br>
		개발자 여부 : <input type="radio" name="developer" id="" value="Y"><br>
		외국인 여부 : <input type="radio" name="foreigner" id="" value="true"><br><br>
		국적 : <select name="nationality" id="">
			<option value="korea">대한민국</option>
			<option value="canada">독일</option>
			<option value="germany">캐나다</option>
			<option value="usa">미국</option>
		</select><br>
		소유차량 : <select name="cars" id="" multiple>
			<option value="BMW">BMW</option>
			<option value="AUDI">AUDI</option>
			<option value="VOLVO">VOLVO</option>
			<option value="JEEP">JEEP</option>
		</select><br>
		 <select name="carArray" id="" multiple>
			<option value="BMW">대한민국</option>
			<option value="AUDI">독일</option>
			<option value="VOLVO">캐나다</option>
			<option value="JEEP">미국</option>
		</select><br>
		<select name="carList" id="" multiple>
			<option value="BMW">대한민국</option>
			<option value="AUDI">독일</option>
			<option value="VOLVO">캐나다</option>
			<option value="JEEP">미국</option>
		</select><br>
		취미 : <select name="hobby" id="" multiple>
			<option value="sports">운동</option>
			<option value="book">독서</option>
			<option value="movie">영화감상</option>
			<option value="music">음악감상</option>
		</select><br>
		<select name="hobbyArray" id="" multiple>
			<option value="sports">운동</option>
			<option value="book">독서</option>
			<option value="movie">영화감상</option>
			<option value="music">음악감상</option>
		</select><br>
		<select name="hobbyList" id="" multiple>
			<option value="sports">운동</option>
			<option value="book">독서</option>
			<option value="movie">영화감상</option>
			<option value="music">음악감상</option>
		</select><br>
		우편번호 : <input type="text" name="postCode" id=""><br>
		주소 : <input type="text" name="location" id=""><br>
		카드1-번호 : <input type="text" name="no" id=""><br>
		카드1-유효년월 : <input type="text" name="validMonth" id=""><br>
		카드2-번호 : <input type="text" name="no" id=""><br>
		카드2-유효년월 : <input type="text" name="validMonth" id=""><br>
		<button>눌러</button>
	</form> 
	 
</body>
</html>