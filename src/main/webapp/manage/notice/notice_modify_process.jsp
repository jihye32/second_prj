<%@page import="kr.co.sist.admin.notice.NoticeService"%>
<%@page import="kr.co.sist.admin.notice.NoticeDTO"%>
<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@page import="java.io.File"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %>
<% request.setCharacterEncoding("UTF-8");%>
<jsp:useBean id="nDTO" class="kr.co.sist.admin.notice.NoticeDTO" scope="page"/>
<jsp:setProperty property="*" name="nDTO"/> 
<%
int num = (int)session.getAttribute("num");
nDTO.setNum(num);
System.out.println(nDTO.toString());
NoticeService ns = new NoticeService();
boolean flag = ns.modifyNotice(nDTO);

pageContext.setAttribute("flag", flag);
%>
<script type="text/javascript">
<c:choose>
<c:when test="${ flag }">
alert("공지사항이 수정되었습니다.");
location.href = "notice_list.jsp";
</c:when>
<c:otherwise>
alert("공지사항 수정 중 문제가 발생하였습니다.");
history.back();
</c:otherwise>
</c:choose>
</script>