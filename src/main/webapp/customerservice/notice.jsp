<%@page import="kr.co.sist.user.customerservice.NoticeDTO"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.user.customerservice.NoticeService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>  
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

<script type="text/javascript">
	$(function() {

		$("#btnSearch").click(function(){
			searchBoard();
		});//click
		
		$("#keyword").keyup(function( evt ){
			if(evt.which == 13){
				searchBoard();
			}//end if
		});//keyup
		
		<c:if test="${ not empty param.keyword }">
		//<select>의 option을 선택 상태로
		$("#field").val("${ param.field }")
		//<input에 값 설정 
		$("#keyword").val("${ param.keyword }")
		</c:if>
	    
		
		function searchBoard(){
			if($("#keyword").val().trim() != ""){
				$("#boardSearchFrm").submit();
			}//end if
		}//searchBoard
		
		
		
	});// ready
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
		<div class="topVis help">
			<!-- inline style 속성 삭제하면 기존 이미지 나옵니다 -->
			<div class="inner">
				<p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
				<div class="location">
					<ul>
						<ul>
						<li>메인</li>
						<li>고객 센터</li>
						<!-- 중간 파란색 바 위치 -->
						<li>공지사항</li>
					</ul>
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

	<jsp:useBean id="noticeDTO" class="kr.co.sist.user.customerservice.NoticeDTO" scope="page"/>
	<jsp:setProperty property="*" name="noticeDTO"/>
<jsp:useBean id="nrDTO" class="kr.co.sist.user.customerservice.NoticeRangeDTO" scope="page"/>
<jsp:setProperty property="*" name="nrDTO"/>
<%
	NoticeService noticeService=NoticeService.getInstance();
	//전체 게시글 보여주기
	List<NoticeDTO> boardList=noticeService.searchAllNoticeList();
	pageContext.setAttribute("boardList", boardList);
	
	
	//1.총 게시글의 수
	int totalCount=noticeService.totalCnt(nrDTO);
	
	//2.한 화면에 보여줄 게시물의 수
	int pageScale=noticeService.pageScale();
	
	//3.총 페이지의수
	int totalPage= noticeService.totalPage(totalCount, pageScale);
	
	//4.시작번호
	String tempPage=request.getParameter("currentPage");
	
	int currentPage=1;
	if( tempPage != null ){//사용자가 pagination을 클릭하여 정상적인 값이 입력된 경우
		try{
			currentPage=Integer.parseInt(tempPage);
		}catch(NumberFormatException nfe){
		}//end catch
	}//end if
	
	int startNum=noticeService.startNum(currentPage, pageScale);
	//1페이지 클릭 : 1*10-10+1 =1 , 2페이지 클릭 : 2*10-10+1 = 11
	//5.끝번호
	int endNum=noticeService.endNum(startNum, pageScale);

	//rDTO는 시작번호와 끝번호를 web parameter로 받지 않고, 
	//연산된 값(위 1항~5항)으로 설정 한다. 
	
	nrDTO.setStartNum(startNum);
	nrDTO.setEndNum(endNum);
	
	//6. 시작번호와 끝 번호사이에 해당하는 게시글을 조회
	List<NoticeDTO> search=noticeService.searchNoticeList(nrDTO);
	//글 제목이 20글자를 초과하면 19자까지만 보여주고 나머지는 ...으로 처리.
	noticeService.titleSubStr( search );
	nrDTO.setUrl("notice.jsp");
	nrDTO.setTotalPage(totalPage);
	
	String pagination=noticeService.pagination(nrDTO);
	
	
			
	pageContext.setAttribute("totalCount", totalCount);
	pageContext.setAttribute("pageScale", pageScale);
	pageContext.setAttribute("totalPage", totalPage);
	pageContext.setAttribute("currentPage", currentPage);
	pageContext.setAttribute("startNum", startNum);
	pageContext.setAttribute("endNum", endNum);
	pageContext.setAttribute("pagination", pagination);
	pageContext.setAttribute("search", search);
	
	pageContext.setAttribute("noticeService", noticeService);
	
	
	
	
	
%>



			<!-- 여기 내용 편집하시면 됩니다!! -->
			<div class="cont" id="cont">
				<h3>공지사항</h3>
				<div class="cont" id="cont">
				<form action="notice.jsp" id="boardSearchFrm">
					<fieldset class="searchBox">
						<select title="검색어  분류 " name="field" id="field">
							<option value="1">제목</option>
							<option value="2">내용</option>
						</select>
						<label class="hidden" for="searchBox">검색어</label>
						<input type="text" name="keyword" id="keyword" title="검색어 입력" placeholder="검색어를 입력해주세요."
							onkeypress="if(event.keyCode=='13'){event.preventDefault(); getNoticeList(1)}"></input>
						<input type="hidden" name="currentPage" value="${ tempPage }"/>
						<button type="button" id="btnSearch">검색하기</button>
					</fieldset>
				</form>
				
<c:choose >
<c:when test="${	empty search }" >
<div style="text-align:center">
					해당 검색결과가 없습니다.
</div>
</c:when>
<c:otherwise>
				<div class="tbl">
					<p class="total">총 게시물 <em><c:out value="${ totalCount}"/></em></p>
				<div style="min-height: 500px">
				
					<table summary="공지사항 게시글 목록" class="tblList">
						<caption>공지사항 게시글 목록</caption>
						<colgroup>
							<col width="6%" />
							<col>
							<col width="24%" />
						</colgroup>
						<thead>
							<tr>
								<th scope="col">번호</th>
								<th scope="col">제목</th>
								<th scope="col">등록일</th>
							</tr>
						</thead>
						<tbody>
						
					

<c:forEach  var="notice" items="${ search }" varStatus="i">
<tr id="1547">
<td scope="col"><c:out value="${ totalCount-(currentPage-1)*pageScale -i.index }"/></td>

<c:set var="fileFlag" value="${noticeService.searchAttachFile(notice.num) }"/>
<!-- 첨부파일이 있는지 확인 -->

<c:choose>
<c:when test="${fileFlag }">
<td scope="col" class="file tblTitle" title="첨부파일 ">
<a href="${CommonURL}/customerservice/noticeDetail.jsp?num=${notice.num }">
<c:out value="${notice.title }"/></a></td>

</c:when>
<c:otherwise>
<td scope="col" class="" title="첨부파일" style="text-align:left">
<a href="${CommonURL}/customerservice/noticeDetail.jsp?num=${notice.num }">
<c:out value="${notice.title }"/></a></td>
</c:otherwise>
</c:choose>

<td scope="col"><fmt:formatDate pattern="yyyy-MM-dd a HH:mm" value="${ notice.input_date }"/></td></tr>
</c:forEach>

						
						
						</tbody>
						</table>
						</div>
		</c:otherwise>
</c:choose>
						
						
					</div>
						<div id="pagination" style="text-align: center">
						<c:out value="${ pagination }" escapeXml="false"/>
					</div>
					

	</div>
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