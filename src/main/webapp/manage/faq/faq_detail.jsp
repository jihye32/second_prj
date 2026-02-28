<%@page import="kr.co.sist.admin.faq.FaqDTO"%>
<%@page import="kr.co.sist.admin.faq.FaqService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>

<%
FaqService fs= new FaqService();
int num = 0;
try{
	num= Integer.parseInt(request.getParameter("num"));
}catch(NumberFormatException nfe){ 
	response.sendRedirect("faq_list.jsp");
	return;
}
FaqDTO fDTO = fs.searchDetailFaq(num);

session.setAttribute("num", fDTO.getNum());
pageContext.setAttribute("fDTO", fDTO);
%>
<!DOCTYPE html>
<html lang="en" data-bs-theme="auto">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>자주 묻는 질문 관리 - 상세보기</title>

<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css"	rel="stylesheet">

<!-- jQuery -->
<script	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">
.note-resizebar {
    display: none;
}
.note-editor, .note-frame{
	margin-bottom:6px;
}
#answer{
	height: 624px;
	width: 100%;
	border: 1px solid #DDD; 
	border-radius: 10px; 
	padding: 10px;
}
</style>
<script type="text/javascript">
$(function(){
	$("#btnList").click(function(){
		location.href="faq_list.jsp";
	});
	$("#modifyBtn").click(function() {
		$("#frm").submit();
	});
	$("#deleteBtn").click(function() {
		//삭제 여부 확인 창 생성
		if(confirm("삭제하시겠습니까?")){
			//Yes 누르면 삭제 시킴
			location.href="faq_delete_process.jsp";
		}
	});
});//ready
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
						<input type="button" value="목록" class="btn btn-outline-secondary" id="btnList"/>
					</div><!-- top -->
					<form action="faq_modify_process.jsp" method="post" id="frm">
					<div id="middle">
						<div>
							<input type = "hidden" name = "num" value="${ num }">
							<input type="text" class="form-control form-control-lg" name="question"
								placeholder="질문을 작성해주세요" value="${ fDTO.getQuestion() }"/>
						</div>
						<div style="padding: 11px;">
							<label class="col-sm-2 col-form-label">작성일 : <span>${ fDTO.getInput_date() }</span></label>
							<label class="col-sm-2 col-form-label">수정일 : <span>${ fDTO.getModify_date() }</span></label>
						</div>
						<div>
								<textarea id="answer" name="answer">${ fDTO.getAnswer() }</textarea>
						</div>
					</div>
					<!-- middle -->

					<div id="bottom" class="d-flex justify-content-end">
						<div>
							<input type="button" class = "btn btn-danger" id="deleteBtn" value="삭제" class="btn btn-outline-secondary" />
							<input type="button" class = "btn btn-secondary" id="modifyBtn" value="수정" class="btn btn-outline-secondary" />
						</div>
					</div><!-- bottom -->
					</form>
				</div>
			</main>
		</div>
	</div>
</body>
</html>