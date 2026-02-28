<%@page import="kr.co.sist.user.mypage.AskDetailDTO"%>
<%@page import="kr.co.sist.user.mypage.AskDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ include file="../fragments/siteProperty.jsp"%>

<%
	String paramNum = request.getParameter("askNum");
	
	if(paramNum == null || "".equals(paramNum)){
		response.sendRedirect("userAskList.jsp");
		return;
	}
	
	int askNum = Integer.parseInt(paramNum);
	
	AskDAO dao = AskDAO.getInstance();
	AskDetailDTO dto = dao.selectAskDetail(askNum);

	if(dto == null) {
		out.println("<script>alert('삭제되거나 존재하지 않는 글입니다.'); history.back();</script>");
		return;
	}

	pageContext.setAttribute("dto", dto);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>

<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/a_sub.css" />
<link rel="shortcut icon" type="image/x-icon" href="${CommonURL}/resource/images/favicon.ico" />
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
	$(function() {
	});
	
	function moveList(){
		location.href="userAskList.jsp";
	}
	
	function deleteAsk(askNum){
		if(confirm("정말 삭제하시겠습니까? 삭제된 데이터는 복구할 수 없습니다.")){
			location.href = "userAskDelete_process.jsp?askNum=" + askNum;
		}
	}
	
	function updateAsk(){
		if(confirm("문의 내용을 수정하시겠습니까?")){
			$("#frm").attr("action", "userAskUpdate_process.jsp");
			$("#frm").submit();
		}
	}
</script>
</head>

<body>
	<header>
		<c:if test="${ empty sessionScope.id }">
			<jsp:include page="../fragments/header_login.jsp" />
		</c:if>					
		<c:if test="${ not empty sessionScope.id }">
			<jsp:include page="../fragments/header_logout.jsp" />
		</c:if>
	</header>

	<main>
		<div class="topVis login">
			<div class="inner">
				<p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>마이페이지</li>
						<li>문의내역</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<aside>
                <h2 id="leftTitle">마이 페이지</h2>
				<ul id="leftMenu">
					<li id="MU00016"><a href="${CommonURL}/mypage/myPage_myInfo.jsp">내정보</a></li>
					<li class="on" id="MU00018"><a href="${CommonURL}/mypage/userAskList.jsp">문의내역</a></li>
					<li id="MU00019"><a href="${CommonURL}/mypage/userAskAdd.jsp">문의사항 작성</a></li>
					<li id="MU00020"><a href="${CommonURL}/mypage/userReview.jsp">작성리뷰</a></li>
					<li id="MU00021"><a href="${CommonURL}/userRestAreaBookmarkList.jsp">휴게소 즐겨찾기 목록</a></li>
				</ul>
			</aside>

			<div class="cont" id="cont">
				<h3>
					<c:out value="${ dto.askTitle }"/> 
					<span style="font-size: 14px; margin-left:10px; color: ${ empty dto.answerContents ? '#dc3545' : '#198754' };">
						( <c:out value="${ empty dto.answerContents ? '답변 대기' : '답변 완료' }"/> )
					</span>
				</h3>
				
				<form method="POST" id="frm">
					<input type="hidden" name="askNum" value="${ dto.askNum }"/>
					
					<div id="middle">
						<div style="text-align: right;">
							<label class="col-form-label text-center">작성일 : 
								<span><fmt:formatDate value="${ dto.inputDate }" pattern="yyyy-MM-dd HH:mm"/></span>
							</label>
						</div>
						
						<div class="tbl">
							<textarea name="askContents" 
								${ (sessionScope.id ne dto.id) or (not empty dto.answerContents) ? 'readonly="readonly"' : '' }
								style="width: 100%; height: 340px; border: 1px solid #DDD; border-radius: 10px; padding: 10px; margin-top: 10px; resize: none;"
								placeholder="문의 내용"><c:out value="${ dto.askDetail }"/></textarea>
							
							<div style="border: 1px solid #DDD; border-radius: 10px; width: 100%; min-height: 250px; padding: 20px; margin-top: 10px; background-color: #f8f9fa;">
								<strong>[ 관리자 답변 ]</strong><br/><br/>
								
								<c:choose>
									<c:when test="${ empty dto.answerContents }">
										<span style="color: #999;">아직 등록된 답변이 없습니다. 조금만 기다려주세요.</span>
									</c:when>
									<c:otherwise>
										<div style="white-space: pre-wrap;"><c:out value="${ dto.answerContents }"/></div>
									</c:otherwise>
								</c:choose>
							</div>

						</div>
					</div>
					<div id="bottom" class="d-flex justify-content-between" style="margin-top: 20px;">
						<div>
							<input type="button" value="목록" class="btn btn1" id="btnList" onclick="moveList()" /> 
							
							<c:if test="${ sessionScope.id eq dto.id }"> 
								<input type="button" value="삭제" class="btn btn2" style="float: right;" onclick="deleteAsk(${dto.askNum})"/>
								
								<c:if test="${ empty dto.answerContents }">
									<input type="button" value="수정" class="btn btn2" style="float: right; margin-right: 5px;" onclick="updateAsk()"/> 
								</c:if>
							</c:if>
						</div>
					</div>
					</form>
			</div>
			</section>
	</main>
	
	<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>
</body>
</html>