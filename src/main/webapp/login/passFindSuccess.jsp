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
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/passFindSuccess.css">

<style type="text/css">
</style>
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
	$(function() {
	});
	
	function checkPass(f) {
		if(f.newPw.value == "") {
			alert("새 비밀번호를 입력해주세요.");
			f.newPw.focus();
			return false;
		}
		if(f.newPw.value != f.newPwConfirm.value) {
			alert("비밀번호 확인이 일치하지 않습니다.");
			f.newPwConfirm.value = "";
			f.newPwConfirm.focus();
			return false;
		}
		return true;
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
                   
                   <div class="pw_reset_wrap">
                        
                        <h2 class="pw_reset_head">비밀번호 재설정</h2>

                        <form action="resetPw_process.jsp" method="post" onsubmit="return checkPass(this)">
                            
                            <input type="hidden" name="user_id" value="${requestScope.targetId}" />
                            
                            <div class="pw_input_area">
                                <div class="input_row">
                                    <label for="newPw">새 비밀번호 입력</label>
                                    <input type="password" id="newPw" name="newPw" placeholder="새 비밀번호"/>
                                </div>
                                <div class="input_row">
                                    <label for="newPwConfirm">새 비밀번호 입력확인</label>
                                    <input type="password" id="newPwConfirm" name="newPwConfirm" placeholder="비밀번호 확인"/>
                                </div>
                            </div>

                            <div class="btn_group">
                                <button type="submit" class="btn_common">확인</button>
                                <button type="button" class="btn_common" onclick="history.back();">취소</button>
                            </div>
                        </form>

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