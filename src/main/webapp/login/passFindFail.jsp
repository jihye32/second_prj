<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../fragments/siteProperty.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>

<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_sub.css" />

<link rel="shortcut icon" type="image/x-icon"
	href="${CommonURL}/resource/images/favicon.ico" />
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/passFindFail.css">

<style type="text/css">
</style>
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
	$(function() {

	});// ready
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
						<li>로그인</li>
						<li>아이디/비번찾기</li>
						<li>비밀번호 찾기</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<aside>
				<h2 id="leftTitle">로그인</h2>
				<ul id="leftMenu">
					<li class="" id="MU00017"><a href="login.jsp"
						title="로그인 페이지로 이동">로그인</a></li>
					<li class="on" id="MU00016"><a href="idPassFind.jsp"
						title="아이디/비번찾기로 이동">아이디/비번찾기</a></li>
				</ul>
			</aside>
			
			<script>
				/* 원본 사이트에서는 왼쪽 사이드바가 script로 구현됨 */
			</script>

			<div class="cont" id="cont">
				<h3>아이디/비밀번호 찾기</h3>
				
                <div class="login_wrap_inner">
                    
                    <p class="login_tit"><span>SEARCH</span>비밀번호 찾기</p>
                   
                   <div class="find_result_wrap">
                        
                        <div class="result_box">
                            등록되지 않은 아이디입니다<br>
                            회원가입 하시겠습니까 ?
                            <a href="../joinfrm/join.jsp" class="link_go_signin">회원가입 페이지로 이동</a>
                        </div>

                        <div>
                            <a href="login.jsp" class="link_go_login">로그인 페이지로 이동</a>
                        </div>

                   </div>
                   </div>
                </div>
		</section>
	</main>
	<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>
</body>
</html>