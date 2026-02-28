<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>자주 묻는 질문 관리 - 글쓰기</title>
<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css"	rel="stylesheet">

<!-- jQuery -->
<script	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
 
<!-- summernote5 -->
<link href="https://cdn.jsdelivr.net/npm/summernote@0.9.0/dist/summernote-lite.min.css" rel="stylesheet" />
<script src="https://cdn.jsdelivr.net/npm/summernote@0.9.0/dist/summernote-lite.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">
.note-resizebar {
    display: none;
}
.note-editor, .note-frame{
	margin-bottom:6px;
}
#answer{
	height: 673px;
	width: 100%;
	border: 1px solid #DDD; 
	border-radius: 10px; 
	padding: 10px;
}
</style>
<script type="text/javascript">
$(function(){
	$("#saveBtn").click(function(){
		//유효성 검증 후
		if($("#question").val().trim() == ""){
			alert("질문을 작성해주세요.");
			return;
		}
		if($("#answer").val().trim() == ""){
			alert("답변을 작성해주세요.");
			return;
		}
		$("#frm").submit(); //값을 back-end로 전송
	});//click
});//ready
function moveList(){
	location.href="faq_list.jsp";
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
				<div id="contents">
				<div id ="top">
				<div>
					<input type="button" value="목록" class="btn btn-outline-secondary" id="btnList" onclick="moveList()"/>
				</div>
				</div><!-- top -->
	
				<form method="post" action="faq_write_process.jsp" id="frm">
				<div id="middle">
				<div style="margin-bottom:10px">
					<input type="text" class = "form-control form-control-lg"  name = "question" placeholder= "질문을 작성해주세요" id ="question"/>
				</div>
				<div>
					<textarea id="answer" name = "answer"></textarea>
				</div>
				</div><!-- middle -->
	
				<div id="bottom" class="d-flex justify-content-end">
				<div>
					<input type="button" value="취소" class="btn btn-outline-secondary" onclick="moveList()"/>
					<input type="button" class = "btn btn-secondary" id="saveBtn" value="추가" class="btn btn-outline-secondary"/>
				</div>
				</div><!-- bottom -->
				</form>
				</div><!-- contents -->
			</main>
		</div>
	</div>
</body>
</html>