 <%@page import="kr.co.sist.admin.faq.FaqService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %>
<%
FaqService fs = new FaqService();

boolean flag = fs.delete((int)session.getAttribute("num"));
pageContext.setAttribute("flag", flag);
%>
<script type="text/javascript">
<c:choose>
<c:when test="${flag}">
var msg = "글을 삭제했습니다.";
alert(msg);
location.href = "faq_list.jsp";
</c:when>
<c:otherwise>
var msg = "글 삭제 중 문제가 발생했습니다.";
alert(msg);
history.back();
</c:otherwise>
</c:choose>
</script>