<%@page import="kr.co.sist.admin.notice.NoticeService"%>
<%@page import="java.io.File"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%request.setCharacterEncoding("UTF-8");%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %>
<%
String fileName = request.getParameter("fileName");
File saveDir = new File("C:/dev/workspace/2nd_prj_restArea/src/main/webapp/manage/upload");
File file= new File(saveDir.getAbsolutePath()+File.separator+fileName);

file.delete();
 
NoticeService ns = new NoticeService();
boolean flag = ns.deleteFile(fileName);

int num = (int)session.getAttribute("num");
pageContext.setAttribute("flag", flag);
pageContext.setAttribute("noticeNum", num);
%>
<script type="text/javascript">
<c:choose>
<c:when test="${ flag }">
alert("파일이 삭제되었습니다.");
location.href = "notice_detail.jsp?num=${noticeNum}";
</c:when>
<c:otherwise>
alert("삭제 중 문제가 발생했습니다.");
history.back();
</c:otherwise>
</c:choose>
</script>
