<%@page import="kr.co.sist.user.ask.AskListDTO"%>
<%@page import="kr.co.sist.user.mypage.AskDetailDTO"%>
<%@page import="kr.co.sist.user.mypage.AskService"%>
<%@page import="kr.co.sist.user.ask.AskListService"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<%@ include file="../fragments/siteProperty.jsp"%>

<%
request.setCharacterEncoding("UTF-8");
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
		$("#btnSearch").click(function() {
			searchAsk();
		});// click

	});// ready

	function searchAsk() {
		if ($("#keyword").val().trim() != null) {
			$("#boardSearchFrm").submit();
		}// end if
	}// searchBoard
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
						<li>문의내역</li>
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
					<li class="on" id="MU00018"><a
						href="${CommonURL}/mypage/userAskList.jsp"
						title="문의내역 페이지로 이동">문의내역</a></li>
					<li class="" id="MU00019"><a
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
			<div class="cont" id="cont">
				<h3>문의내역</h3>
				<form action="userAskList.jsp" id="boardSearchFrm">
					<fieldset class="searchBox">
						<select title="검색어 분류 " name="field" id="field"
							style="height: 30px;">
							<option value="1">제목</option>
							<option value="2">내용</option>
						</select> <input type="text" name="keyword" id="keyword" placeholder="검색어를 입력해주세요.">
						<!-- <input type="hidden" name="currentPage" value=""> -->
						<!-- <input type="text" style="display: none;"> <input
							type="button" value="검색" id="btnSearch"> -->
							<button type="button" onClick="searchAsk()">검색하기</button>
					</fieldset>
				</form>
				<jsp:useBean id="rDTO" class="kr.co.sist.user.ask.AskRangeDTO"
					scope="page" />
				<jsp:setProperty property="*" name="rDTO" />
				<%
						AskListService als = AskListService.getInstance();
						rDTO.setId((String) session.getAttribute("id"));

						// 1.총 게시글의 수
						int totalCount = als.totalCnt(rDTO);

						// 2.한 화면에 보여줄 게시물의수
						int pageScale = als.pageScale();

						// 3.총 페이지의 수
						int totalPage = als.totalPage(totalCount, pageScale);

						// 4.시작번호
						String tempPage = request.getParameter("currentPage");

						int currentPage = 1;
						if (tempPage != null) {// 사용자가 pagination을 클릭하여 정상적인 값이 입력된 경우
							try {
								currentPage = Integer.parseInt(tempPage);
							} catch (NumberFormatException nfe) {
							} // end catch
						} // end if

						int startNum = als.startNum(currentPage, pageScale);

						// 5.끝번호
						int endNum = als.endNum(startNum, pageScale);

						// rDTO는 시작 번호와 끝 번호를 web parameter로 받지 않는다.
						// 연산된 값(1항~5항)으로 설정한다.
						rDTO.setStartNum(startNum);
						rDTO.setEndNum(endNum);

						// 6.시작번호와 끝번호 사이에 해당하는 모든 게시글을 조회
						List<AskListDTO> askList = als.searchAskList(rDTO);
						//List<BoardDTO> boardList = bs.searchBoardList(rDTO);

						rDTO.setUrl("userAskList.jsp");
						rDTO.setTotalPage(totalPage);

						String pagination = als.pagination(rDTO);

						pageContext.setAttribute("totalCount", totalCount);
						pageContext.setAttribute("pageScale", pageScale);
						pageContext.setAttribute("totalPage", totalPage);
						pageContext.setAttribute("currentPage", currentPage);
						pageContext.setAttribute("startNum", startNum);
						pageContext.setAttribute("endNum", endNum);
						pageContext.setAttribute("askList", askList);
						pageContext.setAttribute("pagination", pagination);
				%>

				<div class="tbl">
					<p class="total">
						총 게시물 <em>${totalCount}</em>
					</p>
					<table summary="문의사항 게시글 목록" class="tblList">
						<caption>문의사항 게시글 목록</caption>
						<colgroup>
							<col width="6%" />
							<col width="44%">
							<col width="20%">
							<col width="20%">
							<col width="10%" />
						</colgroup>
						<thead>
							<tr>
								<th scope="col">번호</th>
								<th scope="col">제목</th>
								<th scope="col">휴게소</th>
								<th scope="col">등록일</th>
								<th scope="col">문의상태</th>
							</tr>
						</thead>
						<tbody>
							<c:if test="${empty askList }">
								<tr>
									<td colspan="6" style="text-align: center;">작성된 문의사항이
										없습니다.</td>
								</tr>
							</c:if>

							<c:forEach var="adDTO" items="${askList}" varStatus="i">
								<tr>
									<td><c:out
											value="${ totalCount-(currentPage-1)*pageScale-i.index }" /></td>
									<td><a
										href="userAskDetail.jsp?askNum=${adDTO.askNum}">${adDTO.askTitle}</a></td>
										<!-- ?restAreaCode=${adDTO.restAreaCode}&field=${param.field}&keyword=${param.keyword}&currentPage=${currentPage} -->
									<td><c:out value="${adDTO.restAreaName }" /></td>
									<td><fmt:formatDate pattern="yyyy-MM-dd a HH:mm"
											value="${adDTO.inputDate}" /></td>
									<td><c:out
											value="${empty adDTO.answerContents?'답변대기중':'답변완료'}" /></td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
				<div id="pagination" style="text-align: center;">
					<c:out value="${pagination}" escapeXml="false" />
				</div>
				<!--//본문-->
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