<%@page import="kr.co.sist.admin.ask.AskDTO"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.admin.common.Common"%>
<%@page import="kr.co.sist.admin.ask.AskService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="auto">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>문의사항 관리</title>

<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css" rel="stylesheet">

<!-- jQuery -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">
.list_title{
	width: 65%
}
.writer{
	width: 10%; 
	text-align: center;
}
.date{
	width: 15%; 
	text-align: center;
}
.answer{
	width: 10%; 
	text-align: center;
}
</style>
<script type="text/javascript">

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
					class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
					<h1 class="h2">
						<!-- 선택한 사이드바 이름 -->
						문의사항 관리
					</h1>
				</div>
				<div>
					<%
					AskService as = new AskService();
					Common c = new Common();

					int pageScale  = 16;

					String answerStr = request.getParameter("answer");
					String pageStr = request.getParameter("pagination");
					
					if(answerStr == null) {
						answerStr = "";
					}
					int pageNum = 1; //선택한 pagination. 첫 화면에서는 1이 기본.
					if(pageStr!=null){
						pageNum = Integer.parseInt(pageStr);
					}

					int maxPageNum = c.totalPage(as.totalCount(answerStr), pageScale); //생성되는 pagination의 개수
					int startNum = c.startNum(pageNum, pageScale);
					int endNum = c.endNum(startNum, pageScale);
					List<AskDTO> askList = as.searchAsk(answerStr, startNum, endNum);

					pageContext.setAttribute("askList", askList);
					%>
					<div id="top" class="d-flex justify-content-start">
						<!-- 해당 버튼을 클릭하면 그에 관한 목록만 나옴 -->
						<a href="ask_list.jsp?"> 
						<label class="btn btn-outline-secondary me-1 <%= request.getParameter("answer") == null || "".equals(request.getParameter("answer"))? "active": "" %>" for="allList">전체 목록</label></a>
						<a href="ask_list.jsp?answer=Y"> 
						<label class="btn btn-outline-secondary me-1 <%= "Y".equals(request.getParameter("answer"))?"active":""  %>" for="answer">답변 완료</label></a>
						<a href="ask_list.jsp?answer=N"> 
						<label class="btn btn-outline-secondary <%= "N".equals(request.getParameter("answer"))?"active":""  %>" for="allList">답변 예정</label></a>
					</div>
					<!-- top -->
					<div id="middle">
						<table class="table table-hover">
							<!-- 16줄까지 가능. 그 이후는 새로운 화면? 새로운 리스트로 보여주기 -->
							<thead>
								<tr>
									<th class="list_title">문의사항</th>
									<th class="writer">작성자</th>
									<th class="date">작성일자</th>
									<th class="answer">답변여부</th>
								</tr>
							<c:if test="${ empty askList }">
								<!-- service에서 가져온 문의사항 뿌려주기 -->
									<tr>
										<td>문의사항이 없습니다.</td>
									</tr>
							</c:if>
							</thead>
							<c:forEach var="aList" items="${ askList }">
								<tr>
									<td class="list_title"><a
										class="nav-link text-black" href="ask_modify.jsp?num=${ aList.num }"><span>${ aList.title }</span></a></td>
									<td class="writer"><span>${ aList.user_id }</span></td>
									<td class="date"><span>${ aList.ask_date }</span></td>
									<td class="date">
										<c:choose>
											<c:when test="${ not empty aList.answer }">
												답변 완료
											</c:when>
											<c:otherwise>
												답변 예정
											</c:otherwise>
										</c:choose>
									</td>
								</tr>
							</c:forEach>
						</table>
					</div>
					<div id="bottom">
						<%
						String paginationStr = c.pagination("ask_list.jsp?answer="+answerStr+"&pagination=", pageNum, maxPageNum);
						%>
						<nav aria-label="Page navigation example">
							<ul class="pagination" id="pagination-ul">
								<c:out value="<%= paginationStr %>" escapeXml="false"></c:out>
							</ul>
						</nav>
					</div>
				</div>
			</main>
		</div>
	</div>
</body>
</html>