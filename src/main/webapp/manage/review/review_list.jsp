<%@page import="kr.co.sist.admin.review.RestareaDTO"%>
<%@page import="kr.co.sist.admin.common.Common"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.admin.review.ReviewDTO"%>
<%@page import="kr.co.sist.admin.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%request.setCharacterEncoding("UTF-8");%>
<%@ include file="../common/login_check.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="auto">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>리뷰 관리</title>
 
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
<!-- font-awesome CDN 시작 -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
<!-- jQuery -->
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">
.pagination {
	justify-content: center;
}

.page-item.active a {
	border-color: gray;
	background-color: gray;
	color: white;
	box-shadow: none;
}

.page-link, nav span {
	color: #333;
}

.page-link {
	border: 1px solid #ccc !important;
}

.page-item-hover a {
	color: rgb(51, 51, 51) !important;
}

.list_title {
	width: 45%
}

.writer {
	width: 15%;
	text-align: center;
}

.rest-area {
	width: 20%;
	text-align: center;
}

.review-rate, .hidden-btn {
	width: 7%;
	text-align: center;
}
.form-control{
	width:500px;
}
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
	width: 200px;
	border: none;
}

#keyword input:focus {
	outline: none !important;
}
</style>
<script type="text/javascript">
	$(function() {
		$('#btnWrite').click(function() {
			location.href = "notice_write.jsp"
		});
		<c:if test="${not empty param.code}">
		//<select>의 option을 선택 상태로.
		$("#code").val("${param.code}");
		</c:if>
	});//ready
	
function hiddenReview(num, flag){
	var msg = "해당 리뷰를 숨기시겠습니까?";
	if( flag == 'Y'){
	msg = "해당 리뷰 숨기기를 해제하시겠습니까?"
	}
	if (confirm(msg)) {
		location.href="review_hidden_process.jsp?num="+num+"&flag="+flag+"&url=review_list.jsp";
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
					class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">

					<!-- 선택한 사이드바 이름 -->
					<h1 class="h2">리뷰 관리</h1>
				</div>
				<div>
					<div id="top" class="d-flex justify-content-start">
					<form action="review_list.jsp">
						<div class="input-group" style="width:600px">
							<%
							ReviewService rs = new ReviewService();
							List<RestareaDTO> restareaList = rs.searchRestarea();
							pageContext.setAttribute("restareaList", restareaList);
							%>
							<select class="form-select" name="code" id="code" >
								<option value="0">모든 휴게소</option>
								<c:forEach var="restDTO" items="${restareaList}">
									<option value="${ restDTO.rest_area_code }">${ restDTO.rest_area_name }</option>
								</c:forEach>
							</select>
								<div id="keyword">
									<i class="fa-solid fa-magnifying-glass"></i> <input type="text"
										placeholder="내용" name="search" id="search">
								</div>
								<input
									type="button" value="검색" id="btnSearch" class="btn btn-outline-secondary">
									
						</div>
					</form>
					</div>
					<!-- top -->

					<div id="middle">
					<%
					Common c = new Common();
					int pageScale = 11  ;
					
					String codeStr = request.getParameter("code");
					String searchStr = request.getParameter("search");
					if(searchStr == null) searchStr = "";
					int code = 0;
					if(codeStr != null){
						try{
						code = Integer.parseInt(codeStr);
						}catch (NumberFormatException nfe){
						}
					}
					String pageStr = request.getParameter("pagination");
					int pageNum = 1;
					if(pageStr != null){
						pageNum = Integer.parseInt(pageStr);
					}
					
					int startNum = c.startNum(pageNum, pageScale);
					int endNum = c.endNum(startNum, pageScale);
					
					List<ReviewDTO> reviewList = rs.searchReview(code, searchStr, startNum, endNum);
					
					String btnActive = "";
					String btnValue = "숨김 가능";
					
					pageContext.setAttribute("reviewList", reviewList);
					%>
						<table class="table table-hover">
						<thead>
								<tr>
									<th class="rest-area">휴게소명</th>
									<th class="list_title">내용</th>
									<th class="review-rate">별점</th>
									<th class="writer">작성자</th>
									<th class="date">작성일자</th>
									<th class="hidden-btn">숨기기</th>
								</tr>
							<c:if test="${ empty reviewList }">
									<tr>
										<td colspan="3">리뷰가 없습니다.</td>
									</tr>
							</c:if>
							</thead>
							<c:forEach var="rDTO" items="${reviewList}">
								<tr style="vertical-align: middle;">
									<td class=rest-area><span>${rDTO.rest_area_name}</span></td>
									<td class="list_title"><a class="nav-link text-black" href="review_detail.jsp?num=${rDTO.num}">${ rDTO.contents }
										<c:if test="${ not empty rDTO.img }">
											<svg class="bi" aria-hidden="true">
											<use xlink:href="#file_image"/></svg>
										</c:if> 
										</a></td>
									<td class=review-rate><span>${rDTO.rate}</span></td>
									<td class="writer"><span>${rDTO.user_id}</span></td>
									<td class="date"><c:out value="${rDTO.date}" /></td>
									<td class="hidden-btn">
									<c:if test="${rDTO.hidden_flag eq 'Y'}"><% btnActive = "active"; btnValue="숨김 상태";%></c:if>
									<input type="button" class="btn btn-sm btn-outline-secondary <%=btnActive %>" onClick="hiddenReview('${rDTO.num}', '${rDTO.hidden_flag}')" value="<%=btnValue%>">
									</td>
									<% 
									btnActive = ""; 
									btnValue = "숨김 가능";
									%>
								</tr>
							</c:forEach>
						</table>
					</div>
					<!-- middle -->
					
					<div id="bottom">
						<%
						int totalPage= c.totalPage(rs.totalCount(code, searchStr), pageScale);
						String paginationStr = c.pagination("review_list.jsp?code="+code+"&search="+searchStr+"&pagination=", pageNum, totalPage);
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
		</div>
		<!-- row -->
	</div>
</body>
</html>