<%@page import="kr.co.sist.user.restarea.RestareaDetailService"%>
<%@page import="kr.co.sist.user.restarea.RestareaDetailDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
    <%@ include file="../fragments/siteProperty.jsp"%>
<%
    int restAreaCode = 0;
    try {
        restAreaCode = Integer.parseInt(request.getParameter("rest_area_code"));
    } catch(Exception e) {
        restAreaCode = 0;
    }

    String currentRestAreaName = "휴게소";

    if(restAreaCode != 0){
        RestareaDetailDTO ra =
            RestareaDetailService
                .getInstance()
                .getRestareaDetail(restAreaCode);
        if(ra != null){
            currentRestAreaName = ra.getRest_area_name();
        }
    }

    String detailRestAreaUrl =
        "/2nd_prj_restArea/restarea/detail_rest.jsp?rest_area_code=" + restAreaCode;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title><%= currentRestAreaName %> 리뷰 등록 완료</title>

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
	
	<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>


<style type="text/css">

</style>

<script type="text/javascript">
    $(function() {
        // LNB 아코디언 (상위 메뉴)
        $('.lnbMenu > li > a').on('click', function(e) { 
            e.preventDefault(); 
            var $parentLi = $(this).parent('li'); 
            if ($parentLi.hasClass('on')) {
                $parentLi.removeClass('on');
                $(this).siblings('.depth2').slideUp(200); 
            } else {
                $('.lnbMenu > li.on').removeClass('on').children('.depth2').slideUp(200);
                $parentLi.addClass('on');
                $(this).siblings('.depth2').slideDown(200); 
            }
        });

        // LNB 하위 메뉴 클릭
        $('.lnbMenu .depth2 li a').on('click', function() {
            $(this).closest('.lnbMenu').find('.depth2 li.on').removeClass('on');
            $(this).parent('li').addClass('on');
        });
    });
    
    // ✨ 수정된 함수: detail_rest.jsp로 이동
    function goBackToReviewList() {
        window.location.href = '<%= detailRestAreaUrl %>';
    }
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
		<div class="topVis tour">
			<!-- inline style 속성 삭제하면 기존 이미지 나옵니다 -->
			<div class="inner">
				<p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>휴게소 상세</li>
						<!-- 중간 파란색 바 위치 -->
						<li>리뷰 작성</li>
					</ul>
				</div>
			</div>
		</div>

 <div class="success-message-wrap">
    <div class="success-icon-box"></div>
    <div class="success-message">
        <%= currentRestAreaName %>에 대한 리뷰가 정상적으로 등록되었습니다
    </div>
    <a href="javascript:goBackToReviewList();" class="return-button">돌아가기</a>
</div>
   </main>
<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>
    </body>
</html>