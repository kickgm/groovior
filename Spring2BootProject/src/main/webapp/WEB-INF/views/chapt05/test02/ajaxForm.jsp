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
		문제)
		파일을 업로드합니다.<br/>
		비동기 요청을 이용해 파일을 서버로 업로드하고
		서버로부터 전달받은 업로드 한 파일의 파일명, 크기, ContentType을 출력해주세요.
		이때, 이미지 파일인 경우라면 썸네일을 함께 출력하고 일반적인 파일이면 파일명만 출력해주세요
		
		C ------------------------- Server
											전송한 파일명, 크기, ContentType 출력
											3개의 출력 데이터 다시 Client callback으로 전달
											
		전달받은 데이터 결과 출력
		이때, 이미지 파일이면 썸네일까지 출력
		일반 파일이면 파일명 출력
	
	 -->
	 <input type="file" id="inputFile">
	 
	 <div id="resultArea">
	 
	 </div>
</body>
<script type="text/javascript">
document.addEventListener("DOMContentLoaded",function(){
	let fileId = document.querySelector("#inputFile");
	let resultArea = document.querySelector("#resultArea");
	fileId.addEventListener("change",function(event){
		console.log(event.target.files);
		let formData = new FormData();
		let files = event.target.files;
		let file = files[0];
		let img = document.createElement("img");
		formData.append("file",file);

		

		fetch("/chapt05/test02/upload",{
			method : "post",
			headers : {},
			body : formData
		}).then((res) =>{
			return res.json()
		}).then((data) =>{
			let text = "";
			text += "파일 크기 : " + data.fileSize + " byte"
			text += "파일 타입 : " + data.getContentType 
			
			// 내가 선택한 파일을 이용한 썸네일 출력
			let file = event.target.files[0];
			let reader = new FileReader();
			reader.onload = function(e) {
			    img.setAttribute("src", e.target.result);
				img.style.width = "200px";
			};
			reader.readAsDataURL(file);

			console.log(text);
			resultArea.append(text);
		})
		resultArea.appendChild(img);
		
	})
})

</script>


</html>