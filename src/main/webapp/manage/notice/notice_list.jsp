<%@page import="kr.co.sist.admin.notice.NoticeDTO"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.admin.common.Common"%>
<%@page import="kr.co.sist.admin.notice.NoticeService"%>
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

<title>공지사항 관리</title>

<!-- font-awesome CDN 시작 -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css" rel="stylesheet">

<!-- jQuery -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">
#keyword {
	border: 1px solid rgb(222, 226, 230);
	padding-top: 5px;
	padding-left: 10px;
	border-radius: 5px;
	margin-right: 5px;
}

#keyword i {
	color: gray;
}

#keyword input {
	width: 300px;
	border: none;
}

#keyword input:focus {
	outline: none !important;
}

</style>
<script type="text/javascript">
$(function(){
	$('#btnWrite').click(function(){
		location.href = "notice_write.jsp"
	});
	
	$('#searchBtn').click(function(){
		$("#searchFrm").submit();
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
					class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
					<h1 class="h2"><!-- 선택한 사이드바 이름 -->공지사항 관리</h1>
				</div>
				<%
				NoticeService ns = new NoticeService();
				Common c = new Common();
				
				int pageCnt=15;
				
				String searchStr = request.getParameter("search");
				if(searchStr == null) searchStr = "";
				String pageStr = request.getParameter("pagination");
				int maxPageNum = c.totalPage(ns.totalCount(searchStr), pageCnt); //생성되는 pagination의 개수

				int pageNum = 1; //선택한 pagination. 첫 화면에서는 1이 기본.
				if(pageStr!=null){
					pageNum = Integer.parseInt(pageStr);
				}
				int startNum = c.startNum(pageNum, pageCnt);
				int endNum = c.endNum(startNum, pageCnt);
				
				%>
				<div>
					<div id="top" class="d-flex justify-content-between">
						<div>
							<input type="button" value="글쓰기" class="btn btn-outline-secondary" id="btnWrite"/>
						</div>
						<form action="notice_list.jsp" id="searchFrm" method="get">
						<div class="input-group">
							<div id="keyword">
									<i class="fa-solid fa-magnifying-glass"></i> <input type="text"
										placeholder="제목" name="search" id="search">
								</div>
								<input
									type="button" value="검색" id="btnSearch" class="btn btn-outline-secondary">
									</div>
						</form>
					</div><!-- top -->

					<%
					List<NoticeDTO> list = ns.searchNoticeList(searchStr, startNum, endNum);
					pageContext.setAttribute("noticeList", list);
					%>
					<div id="middle">
						<table class="table table-hover">
							<thead>
								<tr>
									<th class="list_title">공지사항 제목</th>
									<th class="date">수정일자</th>
									<th class="date">작성일자</th>
								</tr>
							</thead>
							<!-- 16줄까지 가능. 그 이후는 새로운 화면? 새로운 리스트로 보여주기 -->
							<c:if test="${ empty noticeList }">
								<thead>
									<tr>
										<td colspan="3">공지사항이 없습니다.</td>
									</tr>
								</thead>
							</c:if>
							<c:forEach var="nDTO" items="${noticeList}">
								<!-- service에서 가져온 공지사항 뿌려주기 -->
								<tr>
									<td class="list_title"><a class="nav-link text-black" href="notice_detail.jsp?num=${nDTO.num}">${nDTO.title}</a></td>
									<td class="date"><c:out value="${nDTO.modify_date}" /></td>
									<td class="date"><c:out value="${nDTO.date}" /></td>
								</tr>
							</c:forEach>
						</table>
					</div>
					<!-- middle -->
				
					<div id="bottom">
						<%
						int totalPage= c.totalPage(ns.totalCount( searchStr), pageCnt);
						String paginationStr = c.pagination("notice_list.jsp?search="+searchStr+"&pagination=", pageNum, totalPage);
						%>
						<nav aria-label="Page navigation example">
							<ul class="pagination" id="pagination-ul">
								<c:out value="<%= paginationStr %>" escapeXml="false"></c:out>
							</ul>
						</nav>
					</div>
					<!-- bottom -->
				</div>
			</main>
		</div><!-- row -->
	</div>
</body>
</html>