<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.1/jquery.min.js"></script>
</head>
<body>
	<h3>동기방식으로 일반데이터 전송하기</h3>
	<form action="/bokhang01/register" method="post">
		상품명 : <input type="text" name="prodName" /><br/>
		상품브랜드 : <input type="radio" name="prodBrand" value="samsung" />Samsung&nbsp;
				  <input type="radio" name="prodBrand" value="lg" />LG&nbsp;
				  <input type="radio" name="prodBrand" value="apple" />Apple&nbsp; <br/>
		상품타입 : <input type="radio" name="prodType" value="notebook" />노트북&nbsp;
				<input type="radio" name="prodType" value="tablet" />테블릿&nbsp;
				<input type="radio" name="prodType" value="phone" />핸드폰&nbsp;<br/>
		상품크기 : <input type="text" name="prodSize" /><br/>
		상품설명 : <textarea rows="5" cols="10" name="prodDescript"></textarea><br/>
		<input type="submit" value="전송"/><br/>
	</form>
	
	<br/>
	
	<h3>동기방식으로 일반 + 파일데이터 전송하기</h3>
	<form action="/bokhang01/register2" method="post" enctype="multipart/form-data">
		상품명 : <input type="text" name="prodName" /><br/>
		상품이미지 : <input type="file" name="prodImage"/><br/>
		상품브랜드 : <input type="radio" name="prodBrand" value="samsung" />Samsung&nbsp;
				  <input type="radio" name="prodBrand" value="lg" />LG&nbsp;
				  <input type="radio" name="prodBrand" value="apple" />Apple&nbsp; <br/>
		상품타입 : <input type="radio" name="prodType" value="notebook" />노트북&nbsp;
				<input type="radio" name="prodType" value="tablet" />테블릿&nbsp;
				<input type="radio" name="prodType" value="phone" />핸드폰&nbsp;<br/>
		상품크기 : <input type="text" name="prodSize" /><br/>
		상품설명 : <textarea rows="5" cols="10" name="prodDescript"></textarea><br/>
		<input type="submit" value="전송"/><br/>
	</form>
	
	<br/>
	
	<h3>비동기방식으로 일반데이터 전송하기</h3>
	<form id="registerForm">
		상품명 : <input type="text" name="prodName" id="prodName" /><br/>
		상품브랜드 : <input type="radio" name="prodBrand" value="samsung" />Samsung&nbsp;
				  <input type="radio" name="prodBrand" value="lg" />LG&nbsp;
				  <input type="radio" name="prodBrand" value="apple" />Apple&nbsp; <br/>
		상품타입 : <input type="radio" name="prodType" value="notebook" />노트북&nbsp;
				<input type="radio" name="prodType" value="tablet" />테블릿&nbsp;
				<input type="radio" name="prodType" value="phone" />핸드폰&nbsp;<br/>
		상품크기 : <input type="text" name="prodSize" id="prodSize" /><br/>
		상품설명 : <textarea rows="5" cols="10" name="prodDescript" id="prodDescript"></textarea><br/>
		<input type="button" value="전송" id="sendBtn"/><br/>
	</form>
	<div id="registerResult"></div>
	<br/>
	
	<h3>비동기방식으로 일반 + 파일데이터 전송하기</h3>
	<form id="registerForm2">
		상품명 : <input type="text" name="prodName"  id="prodName2" /><br/>
		상품이미지 : <input type="file" name="prodImage" id="prodImage"/><br/>
		상품브랜드 : <input type="radio" name="prodBrand" value="samsung" />Samsung&nbsp;
				  <input type="radio" name="prodBrand" value="lg" />LG&nbsp;
				  <input type="radio" name="prodBrand" value="apple" />Apple&nbsp; <br/>
		상품타입 : <input type="radio" name="prodType" value="notebook" />노트북&nbsp;
				<input type="radio" name="prodType" value="tablet" />테블릿&nbsp;
				<input type="radio" name="prodType" value="phone" />핸드폰&nbsp;<br/>
		상품크기 : <input type="text" name="prodSize" id="prodSize2" /><br/>
		상품설명 : <textarea rows="5" cols="10" name="prodDescript" id="prodDescript2"></textarea><br/>
		<input type="button" value="전송" id="sendBtn2"/><br/>
	</form>
	<div id="registerResult2"></div>
</body>
<script type="text/javascript">
document.addEventListener("DOMContentLoaded",function(){
	let sendBtn = document.querySelector("#sendBtn");
	let sendBtn2 = document.querySelector("#sendBtn2");

	sendBtn.addEventListener("click",function(){
		// 입력받은 input 요소의 값들을 JSON 객체로 만든다.
		let prodName =document.querySelector("#prodName").value;
		let prodBrand = document.querySelector("[name='prodBrand']:checked").value;
		let prodType = document.querySelector("[name='prodType']:checked").value;
		let prodSize = document.querySelector("#prodSize").value;
		let prodDescript = document.querySelector("#prodDescript").value;

		let dataObject = {
			//key : value
				prodName,prodBrand,prodType,prodSize,prodDescript
		}
		fetch("/bokhang01/ajax/register",{
			method : "post",
			headers: {
      		"Content-Type": "application/json;charset=utf-8",
      		// 'Content-Type': 'application/x-www-form-urlencoded',
    		},
			body : JSON.stringify(dataObject)
		}).then((res)=>{
			return res.text();
		}).then((result) =>{
			console.log(result)
			if(result == "OK"){
				document.querySelector("#registerResult").append(prodName + "상품이 등록이 완료되었습니다.");
			}
		})
	})

	
	sendBtn2.addEventListener("click",function(){
		// 입력받은 input 요소의 값들을 JSON 객체로 만든다.
		let prodName =document.querySelector("#prodName").value;
		let prodBrand = document.querySelector("[name='prodBrand']:checked").value;
		let prodType = document.querySelector("[name='prodType']:checked").value;
		let prodSize = document.querySelector("#prodSize").value;
		let prodDescript = document.querySelector("#prodDescript").value;
		let prodImage = document.querySelector("#prodImage").files[0]
		let formData = new FormData();
		formData.append("prodName",prodName);
		formData.append("prodImage",prodImage)
		formData.append("prodBrand",prodBrand)
		formData.append("prodType",prodType)
		formData.append("prodSize",prodSize)
		formData.append("prodDescript",prodDescript)


		fetch("/bokhang01/ajax/register2",{
			method : "post",
			body : formData
		}).then((res)=>{
			return res.text();
		}).then((result) =>{
			console.log(result)
			if(result == "OK"){
				document.querySelector("#registerResult").append(prodName + "상품이 등록이 완료되었습니다.");
			}
		})
	})
})
</script>
</html>







