<%@page import="kr.co.sist.user.mypage.AskDetailDTO"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.user.mypage.AskService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
</style>
<!-- jQuery CDN 시작 -->
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<!-- jQuery CDN 끝 -->
<%
AskService askService = AskService.getInstance();


List<AskDetailDTO> lineList = askService.showLine();
pageContext.setAttribute("lineList", lineList);//전체 노선


%>
<script type="text/javascript">
	$(function() {

	$('#lineSelect').change(function(){
		
		$.ajax({
			url:"addProcess_json.jsp",
			data:{line:$("#lineSelect").val()},
			dataType:"JSON",
			type:"GET",
			success:function(jsonData){
				
			var restSelect=$("#restSelect");
			restSelect.empty();
		$.each(jsonData,function(i,askDTO){
		    //option
            let option=$("<option>").val(askDTO.restAreaName).text(askDTO.restAreaName);
            restSelect.append(option);
        });
    },
    error: function(xhr) {
        alert("휴게소 목록을 불러오는 데 실패했습니다.");
    }
		}); // ajax
		
	})//change
	
		
	
	});// ready
	
	function checkNull(){
		if($("#restSelect").val()=="" || $("#title").val()=="" || $("#ask").val()==""){
			alert("정보를 모두 입력해주세요.");
			return;
		}else{
			 document.getElementById('frm').submit();
		}
	}//checkNull
	
	function moveList(){
		window.location.href="${CommonURL}/mypage/userAskList.jsp"
		
	}//moveList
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
				<p>
					고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브
				</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>마이페이지</li>
						<!-- 중간 파란색 바 위치 -->
						<li>문의사항 작성</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<!--LEFT시작-->


			<!-- 사이드바 여기 수정하시면 됩니다! -->
			<aside>
				<h2 id="leftTitle">마이 페이지</h2>
				<ul id="leftMenu">
					<li class="" id="MU00016"><a
						href="${CommonURL}/mypage/myPage_myInfo.jsp"
						title="내정보 페이지로 이동">내정보</a></li>
					<li class="" id="MU00018"><a
						href="${CommonURL}/mypage/userAskList.jsp"
						title="문의내역 페이지로 이동">문의내역</a></li>
					<li class="on" id="MU00019"><a
						href="${CommonURL}/mypage/userAskAdd.jsp"
						title="문의사항 작성 페이지로 이동">문의사항 작성</a></li>
					<li class="" id="MU00020"><a
						href="${CommonURL}/mypage/userReview.jsp"
						title="작성리뷰 페이지로 이동">작성리뷰</a></li>
					<li class="" id="MU00021"><a
						href="${CommonURL}/mypage/userRestAreaBookmarkList.jsp"
						title="휴게소 즐겨찾기 목록 페이지로 이동">휴게소 즐겨찾기 목록</a></li>
				</ul>
			</aside>
			<script>
				/* 원본 사이트에서는 왼쪽 사이드바가 script로 구현됨 */
			</script>

			<!--//LEFT-->

			<!--본문시작-->
			<!-- 여기 내용 편집하시면 됩니다!! -->
			<!-- <div class="cont" id="cont">
				<h3>문의내역</h3>
				<form>
					<fieldset class="searchBox">
					<input type="button" value="목록">
					
					</fieldset>
				</form>
				<div class="tbl">
					<p class="total">
					</p> 	
					<textarea rows="" cols=""  ></textarea>
					<br>
					<textarea rows="" cols=""></textarea>
					<br>
					<input type="button" value="수정">
					<input type="button" value="삭제">
				</div>
			</div> -->
			


			<div class="cont" id="cont">
				<h3>문의사항 작성</h3>
<form method="POST" action="userAddProcess.jsp" id="frm">
					<div id="middle">
						<div>

					
						
							<label>노선 : </label>
				
		 <select id="lineSelect" name="line">
			<option selected="selected">선택해주세요</option>
	<c:forEach var="line" items="${ lineList }" varStatus="i">					
			<option ><c:out value="${line.line }"/></option>
			
	</c:forEach>
	
		</select>

	
							<label>휴게소 : </label>
	
	 <select id="restSelect" name="rest" style="width:190px">
	
	</select>
						</div>
					</div>
	
	<div class="tbl">
	<input type="text" name="title" id="title"
			style="width: 100%; height: 30px; border: 1px solid #DDD; border-radius: 10px; padding: 10px; margin-top: 10px"
			placeholder="문의 사항 제목"/>
		<!-- 사용자가 입력한 내용이 나옴 -->
		<textarea name="ask" id="ask"
			style="width: 100%; height: 340px; border: 1px solid #DDD; border-radius: 10px; padding: 10px; margin-top: 10px"
			placeholder="문의 사항을 입력해주세요"></textarea>
	</div>
					<!-- middle -->

					<div id="bottom" class="d-flex justify-content-between">
						<div>
						<br><br>
							<input type="button" value="목록" class="btn btn1" id="btnList"
								onclick="moveList()" />
						 <input type="button" value="작성" onclick="checkNull()"
								class="btn btn2" style="float: right;" />
						</div>
					</div>
				</form>
					<!-- bottom -->
			</div>
			<!-- contents -->
			<!--//본문-->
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