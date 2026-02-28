<%@page import="kr.co.sist.admin.ask.AskDTO"%>
<%@page import="kr.co.sist.admin.ask.AskService"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>

<%
AskService as = new AskService();
 
int num = 0;
try{
	String numStr = request.getParameter("num");
	num = Integer.parseInt(numStr);
}catch(Exception e){
	response.sendRedirect("ask_list.jsp");
	return;
}

AskDTO ask = as.searchOneAsk(num);

session.setAttribute("num", num);
pageContext.setAttribute("ask", ask);
%>
<!DOCTYPE html>
<html lang="en" data-bs-theme="auto">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>문의사항 관리 - 상세보기</title>

<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css"	rel="stylesheet">

<!-- jQuery -->
<script	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">

</style>
<script type="text/javascript">
$(function(){
	
});
function deleteAsk(){
	if(confirm("문의를 삭제하시겠습니까?")){
		location.href="ask_delete_process.jsp";
	}
}

function modifyAsk(str){
	if(confirm("답변을 "+str+"하시겠습니까?")){
		$("#frm").submit();
	}
}

function backList(){
	location.href="ask_list.jsp";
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
				<div>
					<div id="top" class="d-flex justify-content-start">
						<input type="button" value="목록" class="btn btn-outline-secondary" onclick="backList()"/>
					</div><!-- top -->
					
					<div id="middle">
						<div class="d-flex justify-content-between">
							<div style="margin-bottom: 10px">
								<label class="fs-3 fw-bold">${ ask.getTitle() }</label>
							</div>
							<div class="d-flex align-items-center">
								<label class="col-form-label text-center me-3">휴게소 : <span>${ ask.getRest_area_name() }</span></label>
								<label class="col-form-label text-center me-3">작성자 : <span>${ ask.getUser_id() }</span></label>
								<label class="col-form-label text-center">작성일 : <span>${ ask.getAsk_date() }</span></label>
							</div>
						</div><!-- 상단 제목 -->
						<div>
							<!-- 사용자가 입력한 내용이 나옴 -->
							<div style="border: 1px solid #DDD; border-radius: 10px; width: 100%; height: 330px; padding: 10px">
							${ ask.getAsk() }
							</div>
							<form action="ask_modify_process.jsp" method="post" id="frm">
							<input type="hidden" name="num" value="${ ask.getNum() }"/>
							<textarea name="answer" style="width: 100%; height: 340px; border: 1px solid #DDD; border-radius: 10px; padding: 10px; margin-top: 10px" placeholder="문의사항의 답변을 입력해주세요.">${ ask.getAnswer() }</textarea>
							</form>
						</div>
					</div><!-- middle -->

					<div id="bottom">
					<c:choose>
					<c:when test="${ not empty ask.getAnswer() }">
						<div  class="d-flex justify-content-end">
							<input type="button" value="취소" class="btn btn-outline-secondary me-1" onclick="backList()"/>
							<input type="button" value="수정" class="btn btn-secondary" onclick="modifyAsk('수정')"/>
						</div>
					</c:when>
					<c:otherwise>
						<div class="d-flex justify-content-between">
							<input type="button" value="삭제" class="btn btn-danger" onclick="deleteAsk()" />
						<div  class="d-flex justify-content-end">
							<input type="button" value="취소" class="btn btn-outline-secondary me-1" onclick="backList()"/>
							<input type="button" value="저장" class="btn btn-secondary"  onclick="modifyAsk('저장')"/>
						</div>
						</div>
					</c:otherwise>
					</c:choose>
					</div><!-- bottom -->
				</div>
			</main>
		</div>
	</div>
</body>
</html>