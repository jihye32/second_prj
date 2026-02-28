<%@page import="kr.co.sist.user.mypage.AskService"%>
<%@page import="kr.co.sist.user.mypage.AskDetailDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../fragments/siteProperty.jsp"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%
//예시이므로 실제 로그인하게 되면 지움
String id=(String)session.getAttribute("id");

String line=request.getParameter("line");
String restArea=request.getParameter("rest");
String title=request.getParameter("title");
String ask=request.getParameter("ask");

AskDetailDTO askDTO=new AskDetailDTO();
AskService askService=AskService.getInstance();

askDTO.setLine(line);
askDTO.setRestAreaName(restArea);
askDTO.setAskTitle(title);
askDTO.setAskDetail(ask);
askDTO.setId(id);



askService.addNewAsk(askDTO);
response.sendRedirect("userAskList.jsp");


%>
<!-- <script type="text/javascript">

$(function() {

function(){
window.location.href="${CommonURL}/mypage/userAskList.jsp"
	
}
		
	

	});// ready -->
	


</script>