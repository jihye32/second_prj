<%@page import="kr.co.sist.user.review.ReviewManageService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../fragments/siteProperty.jsp"%>


<%
    request.setCharacterEncoding("UTF-8");

    /* ===============================
       review_edit.jsp에서 휴게소 코드 수신
       =============================== */
    String codeParam = request.getParameter("rest_area_code");
    int restAreaCode = 0;

    if(codeParam != null){
        try{
            restAreaCode = Integer.parseInt(codeParam);
        }catch(Exception e){}
    }

    String currentRestAreaName = "휴게소";

    if(restAreaCode > 0){
        ReviewManageService service = ReviewManageService.getInstance();
        currentRestAreaName = service.getRestAreaName(restAreaCode);
        if(currentRestAreaName == null){
            currentRestAreaName = "휴게소";
        }
    }

    /* userReview.jsp 이동 */
    String userReviewUrl = request.getContextPath() + "/mypage/userReview.jsp";
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= currentRestAreaName %> 리뷰 수정 완료</title>

<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_sub.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_review_success.css" />

<link rel="shortcut icon" type="image/x-icon"
    href="${CommonURL}/resource/images/favicon.ico" />

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
    function goToUserReview(){
        location.href = "<%= userReviewUrl %>";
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
            <p>
                고속도로 <span>휴게소의</span> <span>모든것</span><br/>
                쌍용 휴게소 허브
            </p>
            <div class="location">
                <ul>
                    <li>메인</li>
                    <li>마이페이지</li>
                    <li>리뷰 수정</li>
                </ul>
            </div>
        </div>
    </div>

    <div class="success-message-wrap">
        <div class="success-icon-box"></div>

        <div class="success-message">
            <strong><%= currentRestAreaName %></strong>에 대한 리뷰가<br/>
            정상적으로 수정되었습니다.
        </div>

        <a href="javascript:goToUserReview();" class="return-button">
            작성한 리뷰로 돌아가기
        </a>
    </div>
</main>

<footer>
    <jsp:include page="../fragments/footer.jsp" />
</footer>

</body>
</html>
