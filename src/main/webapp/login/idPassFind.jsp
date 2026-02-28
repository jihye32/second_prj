<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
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
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/idPassFind.css">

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
				<p>
					고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브
				</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>로그인</li>
						<li>아이디/비번찾기</li>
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
					<p class="login_tit">
						<span>SEARCH</span>아이디/비밀번호 찾기
					</p>
					<p class="login_subtit">아이디 또는 비밀번호를 잊으셨나요?</p>
					<p class="login_txt">회원가입 시 등록한 정보를 입력해주시면 정보를 찾을 수 있습니다.</p>
					<ul class="loginCon">
						<li>
							<h4 class="section_tit">아이디 찾기</h4>
							<form action="findIdProcess.jsp" method="post">
								<div class="linp_wrap">
									<dl>
										<dt>
											<label for="findIdName">👤</label>
										</dt>
										<dd>
											<input type="text" name="name" id="findIdName"
												placeholder="이름" required />
										</dd>
									</dl>
									<dl>
										<dt>
											<label for="findIdEmail">✉️</label>
										</dt>
										<dd>
											<input type="email" name="email" id="findIdEmail"
												placeholder="이메일" required />
										</dd>
									</dl>
								</div>
								<button type="submit" class="btn_submit">아이디 찾기 확인</button>
							</form>
						</li>

						<li>
							<h4 class="section_tit">비밀번호 찾기</h4>
							<form action="findPassProcess.jsp" method="post">
								<div class="linp_wrap">
									<dl>
										<dt>
											<label for="findPwName">👤</label>
										</dt>
										<dd>
											<input type="text" name="name" id="findPwName"
												placeholder="이름" required />
										</dd>
									</dl>
									<dl>
										<dt>
											<label for="findPwId">🆔</label>
										</dt>
										<dd>
											<input type="text" name="id" id="findPwId"
												placeholder="아이디" required />
										</dd>
									</dl>
									<dl>
										<dt>
											<label for="findPwEmail">✉️</label>
										</dt>
										<dd>
											<input type="email" name="email" id="findPwEmail"
												placeholder="이메일" required />
										</dd>
									</dl>
								</div>
								<button type="submit" class="btn_submit">비밀번호 찾기 확인</button>
							</form>
						</li>

					</ul>
				</div>
			</div>
		</section>
	</main>
	<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>

	</body>
</html>