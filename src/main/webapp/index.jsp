<%@page import="kr.co.sist.user.visitcount.VisitCountService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../fragments/siteProperty.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>
<%
VisitCountService vcs = VisitCountService.getInstance();
vcs.addVisitCount(request.getRemoteAddr());
%>
<!-- 퍼온 css 시작-->
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_sub.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_main.css" />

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

	});// ready
</script>
</head>

<body>
	<!-- Top -->
	<header>
	<c:if test="${ empty sessionScope.id }">
			<jsp:include page="fragments/header_login.jsp" />
		</c:if>					

		<c:if test="${ not empty sessionScope.id }">
			<jsp:include page="fragments/header_logout.jsp" />
		</c:if>
	</header>
	<!--//Top-->

	<!--SubContent-->
	<main>
		<section class="topVis mainVis">
			<ul class="" id="mainList">
				<li title="경기고속도로 이미지" class="on" style="background-image:url(${CommonURL}/resource/images/getImgPreview.jpg)"></li>
			</ul>
			<div class="inner" id="cont">	
				<p>
					도시를 더 <span>빠르게</span><br>더 <span>편리하게</span> 연결합니다.
				</p>

				<div class="trfInfo">
					<ul class="remark">
						<li class="smooth">원활<span>70km/h 이상</span></li>
						<li class="slow">지체<span>40~70km/h</span>
						</li>
						<li class="delay">정체<span>40km/h 미만</span></li>
					</ul>

					<article class="road">
						<svg id="trfSvg" data-name="" xmlns="http://www.w3.org/2000/svg"
							viewBox="0 0 523 699">
							<defs>
								<pattern id="slow1" width="7" height="7"
								patternUnits="userSpaceOnUse" viewBox="0 0 22 22">
									<rect width="25" height="25" fill="#ffcf10"></rect>
									<path d="M2 6h12L8 18 2 6zm18 36h12l-6 12-6-12z"
								fill="rgba(0,0,0,0.8)"></path>
									
								</pattern>
								<pattern id="slow2" width="6" height="6"
								patternUnits="userSpaceOnUse" viewBox="0 0 20 20">
									<rect width="25" height="25" fill="#ffa200"></rect>
									<path d="M2 6h12L8 18 2 6zm18 36h12l-6 12-6-12z"
								fill="rgba(0,0,0,0.8)"></path>
								</pattern>
								<pattern id="slow3" width="5" height="5"
								patternUnits="userSpaceOnUse" viewBox="0 0 18 18">
									<rect width="25" height="25" fill="#ff7e00"></rect>
									<path d="M2 6h12L8 18 2 6zm18 36h12l-6 12-6-12z"
								fill="rgba(0,0,0,0.8)"></path>
								</pattern>
								
								<pattern id="delay1" data-name="delay" width="8" height="8"
								patternUnits="userSpaceOnUse" viewBox="0 0 15 15">
									<rect width="25" height="25" fill="#ff5a00"></rect>
									<path fill="rgba(0,0,0,0.7)"
								d="M10 10c0-2.21-1.79-4-4-4-3.314 0-6-2.686-6-6h2c0 2.21 1.79 4 4 4 3.314 0 6 2.686 6 6 0 2.21 1.79 4 4 4 3.314 0 6 2.686 6 6 0 2.21 1.79 4 4 4v2c-3.314 0-6-2.686-6-6 0-2.21-1.79-4-4-4-3.314 0-6-2.686-6-6zm25.464-1.95l8.486 8.486-1.414 1.414-8.486-8.486 1.414-1.414z"></path>
								</pattern>
								<pattern id="delay2" data-name="delay" width="7" height="7"
								patternUnits="userSpaceOnUse" viewBox="0 0 14 14">
									<rect width="25" height="25" fill="#ff2a00"></rect>
									<path fill="rgba(0,0,0,0.7)"
								d="M10 10c0-2.21-1.79-4-4-4-3.314 0-6-2.686-6-6h2c0 2.21 1.79 4 4 4 3.314 0 6 2.686 6 6 0 2.21 1.79 4 4 4 3.314 0 6 2.686 6 6 0 2.21 1.79 4 4 4v2c-3.314 0-6-2.686-6-6 0-2.21-1.79-4-4-4-3.314 0-6-2.686-6-6zm25.464-1.95l8.486 8.486-1.414 1.414-8.486-8.486 1.414-1.414z"></path>
								</pattern>
								<pattern id="delay3" data-name="delay" width="6" height="6"
								patternUnits="userSpaceOnUse" viewBox="0 0 11 11">
									<rect width="25" height="25" fill="#ff0000"></rect>
									<path fill="rgba(0,0,0,0.7)"
								d="M10 10c0-2.21-1.79-4-4-4-3.314 0-6-2.686-6-6h2c0 2.21 1.79 4 4 4 3.314 0 6 2.686 6 6 0 2.21 1.79 4 4 4 3.314 0 6 2.686 6 6 0 2.21 1.79 4 4 4v2c-3.314 0-6-2.686-6-6 0-2.21-1.79-4-4-4-3.314 0-6-2.686-6-6zm25.464-1.95l8.486 8.486-1.414 1.414-8.486-8.486 1.414-1.414z"></path>
								</pattern>
								
								<filter id="shadow" x="0" y="0" width="300%" height="300%">
									<feOffset result="offOut" in="SourceAlpha" dx="1" dy="1"></feOffset>
									<feGaussianBlur result="blurOut" in="offOut" stdDeviation="2"></feGaussianBlur>
									<feBlend in="SourceGraphic" in2="blurOut" mode="normal"></feBlend>
								</filter> 
							</defs>
							
							<g class="vert" tabindex="0">
								<path id="0100005700"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M215.2,687.3c0.6,2.7-1.1,5.3-3.7,5.9c-0.4,0.1-0.7,0.1-1.1,0.1c-2.3,0-4.3-1.6-4.8-3.9l-2-9.3l9.6-2L215.2,687.3z"></path>
								<path id="0100005800"
								class="st up  slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow3 slow3 slow3 slow3 slow3 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2"
								d="M198.3,655.8l9.6-2l4.9,22.4l-9.6,2L198.3,655.8z"></path>
								<path id="0100005900"
								class="st up  slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 slow1 smooth3 smooth3 smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3"
								d="M207.5,651.9l-9.6,2l-1.3-6.1c0-0.2-0.1-0.4-0.1-0.6l9.6-2c0,0.1,0.1,0.3,0.1,0.4L207.5,651.9z"></path>
								<path id="0100006000"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M195.1,625.3l0.1-1.2h9.8l-0.2,2c-0.5,5.7-0.2,11.5,0.8,17.2l-9.6,2C194.9,638.7,194.5,632,195.1,625.3z"></path>
								<path id="0100006100"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M205.2,622.1h-9.8l0.9-11h9.8L205.2,622.1z"></path>
								<path id="0100006200"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M206.3,609.1h-9.8l1.3-16h9.8L206.3,609.1z"></path>
								<path id="0100006300"
								class="st up  slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth1 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M209.4,572.1l-1.6,19h-9.8l1.6-19H209.4z"></path>
								<path id="0100006400"
								class="st up  slow3 slow3 slow3 slow3 slow3 slow3 slow2 slow2 slow2 slow2 slow1 slow1 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth1 smooth1 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M201.3,551.1h9.8l-1.6,19.1h-9.8L201.3,551.1z"></path>
								<path id="0100006500"
								class="st up  smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M203.3,527.5h9.8l-1.8,21.5h-9.8L203.3,527.5z"></path>
								<path id="0100006600"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M205.3,504h9.8l-1.8,21.5h-9.8L205.3,504z"></path>
								<path id="0100006700"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M217.2,479.1l-1.9,22.8h-9.8l1.9-22.8H217.2z"></path>
								<path id="0100006800"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M219.3,453.7l-2,23.4h-9.8l2-23.4H219.3z"></path>
								<path id="0100006900"
								class="st up  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay2 delay2 delay2 delay1 delay1 delay1"
								d="M222.4,427.7l-2.9,24h-9.9l0.1-0.7l2.8-23.3H222.4z"></path>
								<path id="0100007000"
								class="st up  delay1 delay1 slow3 slow3 slow3 slow3 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1"
								d="M224.4,410.7l-1.8,15h-9.9l1.8-15H224.4z"></path>
								<path id="0100007100"
								class="st up  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 delay1 delay1 delay1 delay1 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1"
								d="M228.6,376l-3.9,32.8h-9.9l3.9-32.8H228.6z"></path>
								<path id="0100007200"
								class="st up  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 delay1 delay1 delay1 delay2 delay2 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1"
								d="M219.6,369h9.9l-0.6,5H219L219.6,369z"></path>
								<path id="0100007300"
								class="st up  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay1 delay1 delay1 slow3 slow2 slow1 slow1 slow2 slow2 slow3 slow3 slow3 slow2 slow3 slow3 delay1 delay1 delay1"
								d="M227.1,332.5c3.2,10.3,4.2,21,2.9,31.7l-0.3,2.7h-9.9l0.5-3.9c1.1-9.3,0.3-18.6-2.5-27.6l-1.6-5l9.9-1.2L227.1,332.5z"></path>
								<path id="0100007400"
								class="st up  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1"
								d="M219.4,307.9l6.1,19.4l-9.9,1.2l-6-19.2L219.4,307.9z"></path>
								<path id="0100007500"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M212.7,286.4l6.1,19.6l-9.8,1.4l-5.6-18c-0.8-2.6-1.5-5.2-2-7.8l9.8-1.1C211.6,282.5,212.1,284.5,212.7,286.4z"></path>
								<path id="0100007600"
								class="st up  slow3 slow3 slow3 slow2 slow2 slow2 slow2 slow2 slow2 slow3 slow3 slow3 slow3 delay1 slow3 slow3 slow3 slow2 slow2 slow2 slow3 slow3 slow3 slow3 slow3 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 delay1 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3"
								d="M199.9,269.7l9.8-0.8c0.1,3.3,0.5,6.5,1,9.7l-9.8,1.1C200.4,276.3,200.1,273,199.9,269.7z"></path>
								<path id="0100007700"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M228,174.6l-11.7,28.9c-0.4,1.1-0.8,2.2-1.2,3.3l-0.7,1.9c-1.7,5.4-2.7,11.1-3,16.8l-1.9,38c-0.1,1.1-0.1,2.2-0.1,3.4l-9.8,0.8c0-1.6,0-3.1,0.1-4.7l1.9-38c0.3-6,1.3-12,3-17.7c0,0,0.4-1.6,0.6-1.9c0.6-1.9,1.3-3.8,2.1-5.6l0-0.1l11.3-27.8L228,174.6z"></path>
								<path id="0100007800"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M237.5,151.7l-8.5,21l-9.4-2.8l8.5-21L237.5,151.7z"></path>
								<path id="0100007900"
								class="st up  smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3"
								d="M228.9,147l3.9-9.7c1.1-2.5,4-3.6,6.5-2.5c2.5,1.1,3.6,4,2.5,6.5l-3.5,8.6L228.9,147z"></path>
							</g>
							
							<g class="vert" tabindex="0">
								<path id="0100008000"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M200.7,138.6l4.2-10.2c1.1-2.5,4-3.6,6.4-2.6c2.5,1.1,3.6,4,2.6,6.5l-3.8,9.1L200.7,138.6z"></path>
								<path id="0100008100"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M199.9,140.5l9.5,2.8l-8.7,21l-9.5-2.8L199.9,140.5z"></path>
								<path id="0100008200"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1"
								d="M175.2,200.9c0.8-2.6,1.7-5.1,2.7-7.6l12.5-30l9.5,2.8l-12.9,31c-0.7,1.7-1.3,3.4-1.9,5.2L175.2,200.9z"></path>
								<path id="0100008300"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M174.6,202.8l9.8,1.4c-1.5,5.2-2.4,10.5-2.7,15.9l-1.8,36.1h-9.8l1.8-36.6C172.2,213.9,173.1,208.3,174.6,202.8z"></path>
								<path id="0100008400"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1"
								d="M179.8,258.3c-0.3,7.5,0.6,15,2.8,22.3l0.3,1l-9.9,1.1c-2.3-8-3.3-16.2-3-24.4H179.8z"></path>
								<path id="0100008500"
								class="st down  smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1"
								d="M173.6,284.7l9.9-1.1l4.9,16.5l-9.8,1.4L173.6,284.7z"></path>
								<path id="0100008600"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M197.6,330.7l-9.9,1.2l-8.5-28.5l9.8-1.4L197.6,330.7z"></path>
								<path id="0100008700"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M188.3,333.8l9.9-1.2l0.2,0.6c1.9,6.4,3,12.9,3.2,19.5l-9.8,0.6c-0.2-5.8-1.1-11.6-2.8-17.2L188.3,333.8z"></path>
								<path id="0100008800"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1"
								d="M191.8,355.2l9.8-0.6c0,3.6-0.1,7.2-0.6,10.9l-0.7,5.4h-9.9l0.9-6.7C191.6,361.3,191.8,358.3,191.8,355.2z"></path>
								<path id="0100008900"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M190.1,373h9.9l-1.2,9H189L190.1,373z"></path>
								<path id="0100009000"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3"
								d="M198.6,384l-3.2,24.8h-9.9l3.2-24.8H198.6z"></path>
								<path id="0100009100"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1"
								d="M195.1,410.7l-1.9,15h-9.9l1.9-15H195.1z"></path>
								<path id="0100009200"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1"
								d="M193,427.7l-2.4,18.5l-0.4,5.5h-9.8l0.5-6.6l2.2-17.4H193z"></path>
								<path id="0100009300"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M190,453.7l-1.9,23.4h-9.8l1.9-23.4H190z"></path>
								<path id="0100009400"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M178.1,479.1h9.8l-1.7,20.8h-9.8L178.1,479.1z"></path>
								<path id="0100009500"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M186,502l-1.9,23.5h-9.8l1.9-23.5H186z"></path>
								<path id="0100009600"
								class="st down  slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 slow1 slow2 slow2 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow3 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow2 slow3 slow3 slow3 slow3 slow3 slow2 slow2 slow3 slow3 slow3 slow3"
								d="M184,527.5l-1.8,21.5h-9.8l1.8-21.5H184z"></path>
								<path id="0100009700"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth2 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3"
								d="M172.2,551.1h9.8l-1.5,19.1h-9.8l1.6-19.2V551.1z"></path>
								<path id="0100009800"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M179.5,582.1h-9.8l0.8-10h9.8L179.5,582.1z"></path>
								<path id="0100009900"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M167.5,609.1l2-25h9.8l-2,25H167.5z"></path>
								<path id="0100010000"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M167.3,611.1h9.8l-0.9,11h-9.8L167.3,611.1z"></path>
								<path id="0100010100"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2"
								d="M178.2,651.8l-9.7,1.6l-1.2-6.2c-1.4-7-1.8-14.2-1.2-21.4l0.1-1.7h9.8l-0.2,2.5c-0.5,6.2-0.2,12.5,1.1,18.7L178.2,651.8z"></path>
								<path id="0100010200"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2"
								d="M170.7,664.3l-1.7-8.9l9.7-1.6l1.7,8.9L170.7,664.3z"></path>
								<path id="0100010300"
								class="st down  smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2"
								d="M174.6,684.1l-3.5-17.8l9.7-1.6l3.4,17.5L174.6,684.1z"></path>
								<path id="0100010400"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M186.4,693.3c0.5,2.7-1.2,5.3-3.9,5.8c-0.3,0.1-0.6,0.1-1,0.1c-2.3,0-4.3-1.6-4.8-4l-1.8-9.2l9.6-2L186.4,693.3z"></path>
							</g>
							
							<g class="horz" tabindex="0">
								<path id="0100003300"
								class="st up  delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2 delay2"
								d="M523.3,189.1c0.1,2.7-2.1,5-4.8,5c0,0-0.1,0-0.1,0c-1.8,0-9.4-1.1-19.5-2.6l1.5-9.7c9.6,1.5,16.5,2.5,18,2.5C521,184.3,523.2,186.4,523.3,189.1z"></path>
								<path id="0100003400"
								class="st up  slow3 slow3 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 slow3 delay1 delay1 delay1 slow3 slow3 slow3 slow3 slow3 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 slow3 slow3 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 slow3 slow3 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1"
								d="M496.9,191.3c-6.1-0.9-13-2-20-3.2l1.6-9.7c7.2,1.2,14,2.2,19.9,3.2L496.9,191.3z"></path>
								<path id="0100003500"
								class="st up  slow1 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2"
								d="M460.9,175.5c5.2,0.9,10.5,1.7,15.6,2.5l-1.6,9.7c-5.2-0.8-10.5-1.7-15.6-2.5L460.9,175.5z"></path>
								<path id="0100003600"
								class="st up  smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3"
								d="M457.3,184.9c-11-1.8-20.8-3.5-26.6-4.4l-0.4-0.1c-5.8-1.5-13-2-20.3-1.7v-9.8c8.1-0.3,16,0.3,22.5,2c7.9,1.3,17.1,2.9,26.4,4.4L457.3,184.9z"></path>
								<path id="0100003700"
								class="st up  slow2 slow1 slow1 slow1 smooth3 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1"
								d="M386.9,182.5l-0.4-10.2c6.5-1.8,14-3,21.4-3.4v9.9C400.5,179.2,393.1,180.5,386.9,182.5z"></path>
								<path id="0100003800"
								class="st up  slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M385,183.1c-0.6,0.2-1.2,0.5-1.8,0.7l-44,17.8l-0.6-10.4l41-16.5c1.6-0.7,3.3-1.3,5.1-1.8L385,183.1z"></path>
								<path id="0100003900"
								class="st up  slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 slow1 slow1 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M337.2,202.4l-17.8,7.2l-0.6-10.4l17.8-7.2L337.2,202.4z"></path>
								<path id="0100004000"
								class="st up  smooth3 smooth3 slow1 slow1 slow2 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth3 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M317.4,210.4l-13.4,5.4c-0.4,0.2-0.8,0.3-1.3,0.5l-0.4-10.4l14.4-5.8L317.4,210.4z"></path>
								<path id="0100004100"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2"
								d="M268.8,213.4c12-1.3,25.1-4,31.6-6.8l0.1,0l0.4,10.3c-8.1,2.7-20.8,5.2-32.5,6.4L268.8,213.4z"></path>
								<path id="0100004200"
								class="st up  smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2"
								d="M266.3,223.5c-3.7,0.3-7.4,0.5-10.6,0.5c-1.8,0-3.5-0.1-5.1-0.2l0.9-9.8c4.2,0.3,9.6,0.1,15.3-0.4L266.3,223.5z"></path>
								<path id="0100004300"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth1 smooth1 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M233.9,211.6l14.6,2.2c0.3,0,0.6,0.1,0.9,0.1l-0.9,9.8c-0.5-0.1-1-0.1-1.5-0.2l-14-2.1L233.9,211.6z"></path>
								<path id="0100004400"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M194.3,205.7l37.6,5.5l-0.9,9.8l-37.6-5.5L194.3,205.7z"></path>
								<path id="0100004500"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M191.4,215.3l-41.9-6.2l-1.4-0.2c-1.2-0.2-2.5-0.4-3.7-0.6l1.6-9.7c1.2,0.2,2.5,0.4,3.7,0.6l1.3,0.2l41.3,6.1L191.4,215.3z"></path>
								<path id="0100004600"
								class="st up  smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2"
								d="M134.6,196.2c3.1,0.8,6.3,1.4,9.6,2l-1.6,9.7c-3.2-0.6-6.4-1.2-9.6-2L134.6,196.2z"></path>
								<path id="0100010700"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M131,205.4c-9.1-2.4-17.7-6.2-24.3-13.4l-0.2-0.2c-0.6-0.7-8-10-15.9-22.4l9-4.2c7.1,10.8,13.5,19.1,14.4,20.2c4.8,5.2,11.4,8.1,18.6,10.2L131,205.4z"></path>
								<path id="0100004700"
								class="st up  smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth2 smooth2"
								d="M89.5,167.8c-3.1-5-6.3-10.3-9.1-15.9l9.3-3.4c2.7,5.2,5.8,10.4,8.8,15.1L89.5,167.8z"></path>
								<path id="0100004800"
								class="st up  smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 slow1 smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M79.4,150.1c-1.6-3.2-3-6.4-4.3-9.5l9.2-3.3c1.3,3.1,2.7,6.3,4.3,9.5L79.4,150.1z"></path>
								<path id="0100004900"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M83.7,135.4l-9.2,3.3c-0.9-2.5-1.7-4.9-2.3-7.2L72,131l-3.5-20.5l9.5-2.7l3.7,21.3C82.2,131.2,82.9,133.3,83.7,135.4z"></path>
								<path id="0100005000"
								class="st up  slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 slow1 smooth3 smooth3 smooth3 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth3 smooth3 smooth3 slow1 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M73.9,84.3l3.7,21.5l-9.5,2.7l-3.6-21.2L73.9,84.3z"></path>
								<path id="0100005100"
								class="st up  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 slow1 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow3 slow3 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1"
								d="M59.6,36.8c6.3,9.1,10.2,19.6,11.4,30.4l2.6,15.1l-9.4,3l-2.9-17c-1-9.2-4.3-18.2-9.7-26l-1-1.3l8.5-4.9L59.6,36.8z"></path>
								<path id="0100005200"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M46.8,19L58,34.5l-8.5,4.9L38.3,24L46.8,19z"></path>
								<path id="0100005300"
								class="st up  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M26.9,8.1c-1.6-2.2-1.1-5.3,1.1-6.9c2.2-1.6,5.3-1.1,6.9,1.1l10.9,15.2l-8.5,4.9L26.9,8.1z"></path>
							</g>
							
							<g class="horz" tabindex="0">
								<path id="0100000100"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M10.9,37.4l-9.8-14c-1.5-2.2-1-5.3,1.2-6.9c2.2-1.6,5.3-1,6.8,1.2l10.3,14.7L10.9,37.4z"></path>
								<path id="0100000200"
								class="st down  smooth3 smooth3 smooth2 smooth2 smooth3 smooth3 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M20.6,34.1l10.9,15.6L23,54.7L12.1,39.1L20.6,34.1z"></path>
								<path id="0100000500"
								class="st down  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 delay1 delay1 delay1 slow3 slow3 slow2 slow2 slow1 smooth3 smooth2 smooth2 smooth3 smooth3 smooth3 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3"
								d="M24.2,56.4l8.5-4.9l1.2,1.7c6.3,9.1,10.2,19.7,11.4,30.5l1,7.4l-9.5,3.1l-1.3-9.3c-1-9.3-4.3-18.3-9.7-26L24.2,56.4z"></path>
								<path id="0100000600"
								class="st down  slow1 slow2 slow3 slow2 slow2 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M50.4,119.8l-9.4,3.4l-3.8-27.1l9.5-3.1L50.4,119.8z"></path>
								<path id="0100000700"
								class="st down  slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1"
								d="M43.6,142l-2.4-16.7l9.4-3.4l2.4,16.7L43.6,142z"></path>
								<path id="0100000800"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M60,176.9C52.1,164,44.8,150.7,43.9,144l9.4-3.4l0.3,2.1c0.5,4.8,7.2,16.9,15.4,30L60,176.9z"></path>
								<path id="0100000900"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M65.9,186.2c-1.6-2.5-3.3-5.1-4.9-7.7l9-4.2c1.5,2.4,3.1,4.9,4.7,7.3L65.9,186.2z"></path>
								<path id="0100010800"
								class="st down  smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M126.6,232.2l-5-0.8l-0.2,0c-16.2-3.8-30.2-11.7-40.4-22.8l-0.4-0.5c-2.2-3.1-7.6-10.8-13.6-20.1l8.8-4.5c4.4,6.7,8.8,13.2,12.6,18.6c8.8,9.5,20.9,16.3,35.1,19.6l4.7,0.8L126.6,232.2z"></path>
								<path id="0100001000"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth3 smooth3 slow1 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow1 smooth3 smooth3 smooth2 smooth1 smooth1 smooth1 smooth2 smooth3 smooth3 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow2 slow1 slow1 slow1 smooth3 smooth3 smooth3 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1"
								d="M130.2,222.8l9.6,1.6l-1.6,9.7l-9.6-1.6L130.2,222.8z"></path>
								<path id="0100001100"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M188.9,242.6l-48.7-8.2l1.6-9.7l48,8.1L188.9,242.6z"></path>
								<path id="0100001200"
								class="st down  smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2"
								d="M228.4,249.2l-37.6-6.3l0.9-9.8l37.6,6.3L228.4,249.2z"></path>
								<path id="0100001300"
								class="st down  smooth2 smooth1 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth1 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2"
								d="M245.8,251.5c-2.2,0-4.4-0.2-6.6-0.5l-8.8-1.5l0.9-9.8l9.5,1.6c1.6,0.3,3.2,0.4,4.9,0.4c0.4,0,0.8,0,1.2,0l-0.9,9.9C245.9,251.5,245.8,251.5,245.8,251.5z"></path>
								<path id="0100001400"
								class="st down  smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2"
								d="M264.9,251.1c-1.3,0.1-2.6,0.2-4,0.3c-2,0.2-4.5,0.2-7,0.2c-1.2,0-2.5,0-3.7,0c-0.8,0-1.5,0-2.3,0l0.9-9.9c0.5,0,0.9,0,1.4,0c3.6,0,7.3,0.1,9.9-0.1c1.8-0.1,3.5-0.3,5.2-0.4L264.9,251.1z"></path>
								<path id="0100001500"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2"
								d="M267.4,241c15.5-1.4,26.2-2.9,34.2-5.8l0.4,10.2c-8.8,2.7-19.8,4.2-35.1,5.5L267.4,241z"></path>
								<path id="0100001600"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2"
								d="M319.2,238.8l-12,4.7c-1,0.4-2.1,0.8-3.2,1.2l-0.4-10.4l15-5.9L319.2,238.8z"></path>
								<path id="0100001700"
								class="st down  slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2"
								d="M320.5,227.7l17.8-7l0.6,10.3l-17.8,7L320.5,227.7z"></path>
								<path id="0100001800"
								class="st down  delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 delay1 slow3 slow3 slow3 slow3 slow3 slow2 slow1 smooth3 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 slow1 smooth3 smooth3 smooth2 smooth1 smooth1 smooth2 smooth2"
								d="M377.2,216.1l-36.3,14.2l-0.6-10.3l36.5-14.3L377.2,216.1z"></path>
								<path id="0100001900"
								class="st down  smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2"
								d="M403.7,208.1c-6.5,0.9-12.9,2.4-18.1,4.6l-0.1,0l-6.4,2.5l-0.4-10.4l3.2-1.2c6.4-2.7,14-4.5,21.8-5.5V208.1z"></path>
								<path id="0100002000"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2"
								d="M415.8,207.3c-3.3,0-6.7,0.2-10.1,0.6V198c3.5-0.3,6.9-0.5,10.3-0.5L415.8,207.3z"></path>
								<path id="0100002100"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth1 smooth1 smooth1"
								d="M447.2,211.9c-7.3-1.2-13-2.3-15.7-2.8l-0.2,0c-4-1-8.6-1.6-13.5-1.7l0.3-9.9c5.6,0.1,10.9,0.8,15.6,2c2.6,0.6,8.2,1.6,15.2,2.7L447.2,211.9z"></path>
								<path id="0100002200"
								class="st down  smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M450.8,202.5c6.3,1,13.5,2.2,21,3.4l-1.6,9.7c-7.4-1.2-14.7-2.4-21-3.4L450.8,202.5z"></path>
								<path id="0100002300"
								class="st down  smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth3 smooth3 smooth3 smooth3 smooth3 smooth2 smooth2 smooth2 smooth2 smooth2 smooth2"
								d="M492.7,219.1c-6.5-1-13.6-2.1-20.5-3.2l1.6-9.7c6.9,1.1,13.9,2.2,20.4,3.1L492.7,219.1z"></path>
								<path id="0100002400"
								class="st down  slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow2 slow2 slow2 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow2 slow2 slow2 slow1 slow1 slow1 slow1 smooth3 smooth3 smooth3 slow1 slow1 slow1 slow1 slow1 slow1 slow1 slow1 smooth3"
								d="M520.1,217.8c-0.3,2.7-2.7,4.6-5.4,4.3c-4.6-0.5-11.8-1.5-20.1-2.8l1.5-9.7c8.2,1.2,15.3,2.2,19.7,2.7C518.5,212.7,520.5,215.1,520.1,217.8z"></path>
							</g>
						
						</svg>

						<div class="stInfo delay" title="평택-화성고속도로(안녕방면) 구간 소통정보"
							style="display: none; left: 222px; top: 423px;">
							<strong><b>28</b>km/h</strong>
						</div>

						<div class="stName">
							<i class="ic1">봉담</i> <i class="tg tg1" title="봉담TG">봉담TG</i> <i
								class="jct4">화성JCT</i> <i class="ic2">정남IC</i> <i class="jct1">서오산JCT</i>
							<i class="rest1" title="오산휴게소 봉담방면">오산휴게소 봉담방면</i> <i
								class="rest2" title="오산휴게소 동탄방면">오산휴게소 동탄방면</i> <i class="ic3">북오산IC</i>
							<i class="jct5">동탄JCT</i> <i class="jct2">동탄</i> <i class="ic4">안녕</i>
							<i class="tg tg2" title="서오산TG">서오산TG</i> <i class="ic5">향남IC</i>
							<i class="tg tg3" title="북평택TG">북평택TG</i> <i class="ic6">양감IC</i>
							<i class="ic7">어연IC</i> <i class="jct3">평택JCT</i> <i class="ic8">오성</i>
						</div>
					</article>

				</div>

			</div>
		</section>

		<section class="banner" id="banner">
			<ul>
				<!-- 배너리스트 -->
			</ul>
			<div class="arw">
				<a class="prev" href="#">이전 배너 보기</a> <a class="next" href="#">다음
					배너 보기</a>
			</div>
		</section>

		<section class="quick inner" id="quickMenu">
			<h2>Quick Menu</h2>
			<ul>
				<li class=""><strong>공지사항</strong>공지사항 멘트!<a
					href="${CommonURL}/customerservice/notice.jsp">바로가기</a></li>
				<li class=""><strong>자주 묻는 질문</strong>자주 묻는 질문<a
					href="${CommonURL}/customerservice/faq.jsp">바로가기</a></li>
				<li class=""><strong>휴게소 안내</strong>쉬어갈 곳을 찾으시면<a
					href="${CommonURL}/restarea/restAreaList.jsp">바로가기</a></li>
			</ul>
		</section>
	</main>
	<!--//SubContent-->

	<!--Footer-->

	<footer>
	<div class="ftBanner">
		<em class="">관련사이트 바로가기</em>
		<ul class="inner">
			
			<li><a href="http://www.its.go.kr/" target="_blank" title="국가교통정보센터 홈페이지로 이동">
				<span>국가교통정보센터</span>
				<img src="${CommonURL}/resource/images/foot_banner_3.png" alt="국가교통정보센터 로고"></a></li>
			<li><a href="http://www.roadplus.co.kr/main/main.do" target="_blank" title="로드플러스 홈페이지로 이동">
				<span>로드플러스</span>
				<img src="${CommonURL}/resource/images/foot_banner_4.png" alt="로드플러스 로고"></a></li>
			<li><a href="https://www.ex.co.kr/" target="_blank" title="한국도로공사 홈페이지로 이동">
				<span>한국도로공사</span>
				<img src="${CommonURL}/resource/images/foot_banner_5.png" alt="한국도로공사 로고"></a></li>
		</ul>
		<button type="button" id="ftBtn">확인</button>
	</div>
		<jsp:include page="fragments/footer.jsp" />
	</footer>

	<!--//Footer-->


</body>
</html>