<%@page import="kr.co.sist.user.customerservice.FileDTO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.user.customerservice.NoticeDTO"%>
<%@page import="kr.co.sist.user.customerservice.NoticeService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" 
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../fragments/siteProperty.jsp"%>
<%
String num=request.getParameter("num");
if(num !=null){//입력된 번호가 있다면
	NoticeService noticeService=NoticeService.getInstance();
try{
	NoticeDTO noticeDTO=noticeService.searchNoticeDetail(Integer.parseInt(num));
	pageContext.setAttribute("noticeDTO", noticeDTO);

List<FileDTO>fileList=new ArrayList<FileDTO>();
	fileList=noticeService.showFileName(Integer.parseInt(num));
	pageContext.setAttribute("fileList", fileList);
	}catch(NumberFormatException nfe){
	nfe.printStackTrace();
		}//end catch
}//end if

	

%>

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

<script type="text/javascript">
	$(function() {
	});// ready
	
	function toList(){
		window.location.href = "${CommonURL}/customerservice/notice.jsp"
	}
</script>
</head>

<body>
<jsp:useBean id="fileDTO" class="kr.co.sist.user.customerservice.FileDTO" scope="page"/>
<jsp:setProperty property="*" name="fileDTO"/>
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
		<div class="topVis help">
			<!-- inline style 속성 삭제하면 기존 이미지 나옵니다 -->
			<div class="inner">
				<p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>고객 센터</li>
						<!-- 중간 파란색 바 위치 -->
						<li>공지사항</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<!--LEFT시작-->


			<!-- 사이드바 여기 수정하시면 됩니다! -->
			<aside>
				<h2 id="leftTitle">고객 센터</h2>
				<ul id="leftMenu">
					<li class="on" id="MU00016"><a href="${CommonURL}/customerservice/notice.jsp"
						title="공지사항 페이지로 이동">공지사항</a></li>
					<li class="" id="MU00017"><a href="${CommonURL}/customerservice/faq.jsp"
						title="자주 묻는 질문 페이지로 이동">자주 묻는 질문</a></li>
				</ul>
			</aside>
			<script>
				/* 원본 사이트에서는 왼쪽 사이드바가 script로 구현됨 */
			</script>

			<!--//LEFT-->

			<!--본문시작-->
			<!-- 여기 내용 편집하시면 됩니다!! -->
			<div class="cont" id="cont">
				<h3>공지사항</h3>
				<div class="tbl">
				
				
					<table summary="공지사항 게시글 상세보기" class="tblView al noticeView">
						<caption>공지사항 게시글 상세보기</caption>
						<colgroup>
							<col width="77%">
							<col width="13%">
<!-- 							<col width="10%"></col> -->
						</colgroup>
						<thead>
							<tr>
								<th scope="col" class="tblTitle"><c:out value="${ noticeDTO.title}"/></th>
								<th scope="col" class="ac date"><c:out value="${noticeDTO.input_date}"/></th>
<!-- 								<th scope="col" class="ac hit"></th> -->
							</tr>
						</thead>
					</table>
					

				
			<table class="tblView al noticeView">
				<tbody>
					<tr id="fileTr">
						<td colspan="3" class="file">
							<!-- <a href="#" class="foldBtn on"></a> --> <!-- foldBtn에 on 클래스 추가시 파일 목록 열림. -->
							첨부파일
<!-- 									<a href="#" class="allDown">모두 받기</a> -->
						
	<ul id="atch">
<c:forEach var="file" items="${ fileList }" varStatus="i">
	<li class="goList"><a href="${CommonURL}/customerservice/download.jsp?fileName=${file.fileName }" class="fileName"><c:out value="${ file.fileName}"/></a></li>
</c:forEach>
						</ul>
						</td>
					</tr>
					<tr>
						<td colspan="3" class="tblText"><p><br></p>${ noticeDTO.contents}</td>
					</tr>
				</tbody>
			</table>
			
					<ul class="viewCtrl"  >
						
						<li class="goList"><button id="list" class="btn btn-primary" onclick="toList()">목록</button></li>
					</ul>
				</div>
			</div>		</section>
	</main>
	<!--//SubContent-->

	<!--Footer-->

	<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>

	<!--//Footer-->


</body>
</html>