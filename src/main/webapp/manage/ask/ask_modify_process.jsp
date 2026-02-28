<%@page import="kr.co.sist.admin.ask.AskService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %>
<jsp:useBean id="aDTO" class="kr.co.sist.admin.ask.AskDTO" scope="page"/>
<jsp:setProperty property="*" name="aDTO"/>
<%
AskService as = new AskService();
 
boolean flag = as.modify(aDTO);
pageContext.setAttribute("flag", flag);
%>
<script type="text/javascript">
<c:choose>
<c:when test="${flag}">
var msg = "답변 작성 완료했습니다.";
alert(msg);
location.href = "ask_list.jsp";
</c:when>
<c:otherwise>
var msg = "답변 저장 중 문제가 발생했습니다.";
alert(msg);
history.back();
</c:otherwise>
</c:choose>
</script>