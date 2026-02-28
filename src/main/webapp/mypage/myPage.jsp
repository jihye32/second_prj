<%@page import="kr.co.sist.user.mypage.MypageService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../fragments/siteProperty.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>

<!-- 퍼온 css 시작-->
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_sub.css" />

<link rel="shortcut icon" type="image/x-icon"
	href="${CommonURL}/resource/images/favicon.ico" />
<!-- 퍼온 css 끝	-->

<style type="text/css">
#passCheck{text-align:center}
</style>
<!-- jQuery CDN 시작 -->
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<!-- jQuery CDN 끝 -->
<%

MypageService myPageService=MypageService.getInstance();

//예시이므로 실제 로그인하게 되면 지움
String id=(String)session.getAttribute("id");
//String id="test1217";
String pass=myPageService.searchPass(id);//db에서 암호화된 값 가져옴

pageContext.setAttribute("pass", pass);



%>
<script type="text/javascript">
$(function() {
	
});// ready

		
function verified(){
	
		
			$.ajax({
				url:"pass_check.jsp",
				type:"GET",
				data:{password: $("#password").val().trim()	},//입력한 값 보내서 암호화하고
				dataType:"text",
				success:function(response){//받아옴

	if("${pass}" !=response.trim() || $("#password").val().trim()==""){
	alert("비밀번호를 올바르게 입력해주세요.");
	return;
}else{
	window.location.href="myPage_myInfo.jsp";
	}//end else
				
				}//success
			});

		
}//verified

</script>
</head>

<body>
	<!-- Top -->
	<header>
	<c:if test="${ empty sessionScope.id }">
			<jsp:include page="../fragments/header_login.jsp" />
		</c:if>

		<c:if test="${ not empty sessionScope.id }">
			<jsp:include page="../fragments/header_logout.jsp" />
		</c:if>
	</header>
	<!--//Top-->

	<!--SubContent-->
	<!-- 중간 파란색 바 경로 여기 수정하시면 됩니다. -->
	<main>
		<div class="topVis login">
			<!-- inline style 속성 삭제하면 기존 이미지 나옵니다 -->
			<div class="inner">
				<p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>마이페이지</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<!--LEFT시작-->


			<!-- 사이드바 여기 수정하시면 됩니다! -->
			<aside>
				<h2 id="leftTitle">마이페이지</h2>
				<ul id="leftMenu">
					<li class="on" id="MU00016"><a
                  href="#void"
                  title="내정보 페이지로 이동">내정보</a></li>
               <li class="" id="MU00018"><a
                  href="#void"
                  title="문의내역 페이지로 이동">문의내역</a></li>
               <li class="" id="MU00019"><a
                  href="#void"
                  title="문의사항 작성 페이지로 이동">문의사항 작성</a></li>
               <li class="" id="MU00020"><a
                  href="#void"
                  title="작성리뷰 페이지로 이동">작성리뷰</a></li>
               <li class="" id="MU00021"><a
                  href="#void"
                  title="휴게소 즐겨찾기 목록 페이지로 이동">휴게소 즐겨찾기 목록</a></li>
				</ul>
			</aside>
			<script>
				/* 원본 사이트에서는 왼쪽 사이드바가 script로 구현됨 */
			</script>

			<!--//LEFT-->

			<!--본문시작-->
			<!-- 여기 내용 편집하시면 됩니다!! -->
			<div class="cont" id="cont">
				<h3>마이페이지</h3>
<%


%>
				
				<!--//본문-->
				<div id="passCheck">
				<span style="font-size:25px; font-weight:bold;">회원정보 확인</span><br><br>
				<span style="font-size:20px;">고객님의 개인정보 보호를 위해 비밀번호를 입력해주세요.</span><br><br><br>
				<span style="font-size:15px;">비밀번호</span><br>
				<input type="password" id="password" name="password" placeholder="비밀번호" 
				style="width:300px; height:50px"
				onkeypress="if(event.keyCode=='13'){verified()}">
				<br><br>
				<input type="button" value="확인" style="width:300px; height:50px" onclick="verified()">
				
				</div>
				
			</div>
		</section>
	</main>
	<!--//SubContent-->

	<!--Footer-->

	<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>

	<!--//Footer-->


</body>
</html>