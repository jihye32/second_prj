<%@page import="kr.co.sist.admin.review.ReviewDTO"%>
<%@page import="kr.co.sist.admin.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%request.setCharacterEncoding("UTF-8");%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>
<%
ReviewService rs= new ReviewService();
String numStr = request.getParameter("num");
if(numStr == null){
	response.sendRedirect("review_list.jsp");
	return;
}
int num = 1;
try{
	num = Integer.parseInt(numStr);
}catch (NumberFormatException nfe){
	response.sendRedirect("review_list.jsp");
	return;
}
ReviewDTO rDTO = rs.searchDetailReview(num);
pageContext.setAttribute("num", rDTO.getNum());
pageContext.setAttribute("content", rDTO.getContents());
pageContext.setAttribute("date", rDTO.getDate());
pageContext.setAttribute("imgText", rDTO.getImg());
pageContext.setAttribute("id", rDTO.getUser_id());
pageContext.setAttribute("name", rDTO.getUser_name());
pageContext.setAttribute("rate", rDTO.getRate());
pageContext.setAttribute("restarea", rDTO.getRest_area_name());
pageContext.setAttribute("flag", rDTO.getHidden_flag());
%>
<!DOCTYPE html>
<html lang="en" data-bs-theme="auto">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>리뷰 관리 - 상세보기</title>

<!-- bootstrap CDN 시작 -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link
	href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css"
	rel="stylesheet">

<!-- jQuery -->
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">

</style>
<script type="text/javascript">
$(function() {
	$('#btnList').click(function() {
		location.href = "review_list.jsp"
	});
	
});//ready
function hiddenReview(num, flag){
	var msg = "해당 리뷰를 숨기시겠습니까?";
	<c:if test="${flag eq 'Y'}">
	msg = "해당 리뷰 숨기기를 해제하시겠습니까?"
	</c:if>
	if (confirm(msg)) {
		location.href="review_hidden_process.jsp?num="+num+"&flag="+flag+"&url=review_detail.jsp?num="+num;
	}
}
</script>
</head>
<body>
	<header class="navbar sticky-top bg-dark flex-md-nowrap p-0"
		data-bs-theme="dark">
		<jsp:include page="../template/admin_header.jsp" />
	</header>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="../template/admin_sidebar.jsp" />
			<main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
				<div
					class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2"></div>
				<div id="top">
					<div>
						<input type="button" value="목록" class="btn btn-outline-secondary"	id="btnList"/>
					</div>
				</div>
				<!-- top -->

				<div id="middle">
					<div style="margin-bottom: 10px">
						<div>
							작성자 : <c:out value = "${ id }"/>
						</div>
						<div style="display: flex; justify-content: space-between;">
							<div>
								<label style="width: 200px"><span>
								<c:forEach begin="1" end="${ rate }">
								★
								</c:forEach>
								<c:out value = "${ rate }"/></span></label> <label><c:out value = "${ restarea }"/></label>
							</div>
							<div>
								<label>작성일 : <span>${date}</span></label>
							</div>
						</div>
					</div>
					<div class="d-flex justify-content-between">
						<div class="col-md-3 order-md-1 text-center p-2 pt-0">
						<c:choose>
						<c:when test="${ empty imgText }">
							<img src="${CommonURL}/resource/images/review/no_image.png" style="width:350px"
								class="rounded img-fluid" alt="이미지 없음">
						</c:when>
						<c:otherwise>
						<!-- 
						C:\dev\workspace\2nd_prj_restArea\src\main\webapp
						/resource/images/review/스크린샷 2025-12-02 153821.png
						경로 pic에서 가져옴
						-->
							<img src="${CommonURL}${ imgText }" style="width:350px"
								class="rounded img-fluid" alt="이미지 오류">
						</c:otherwise>
						</c:choose>
						</div>
						<div class="col-md-9 order-md-3"
							style="border: 1px solid #DDD; border-radius: 10px; padding: 10px; margin-bottom:6px">
							<c:out value = "${ content }"/>
							</div>
					</div>
				</div>
				<!-- middle -->

				<div id="bottom" class="d-flex justify-content-end">
					<div>
						<input type = "hidden" name = "num" value="${ param.num }">
						<input type = "hidden" name = "hidden_flag" value="${ flag }">
						<input type="button" class="btn btn-outline-secondary <%= "Y".equals(rDTO.getHidden_flag())?"active":""  %>" 
						id="btn-check" onClick="hiddenReview('${param.num}', '${flag}')" 
						value="<%= "Y".equals(rDTO.getHidden_flag())?"숨김 상태":"숨김 가능"  %>">
					</div>
				</div>
				<!-- bottom -->
			</main>
		</div>
		<!-- row -->
	</div>
</body>
</html>