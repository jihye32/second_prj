<%@page import="java.io.File"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.admin.notice.NoticeService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %>
<%
boolean flag = false;
int num = 0;
try {
	num = (int)session.getAttribute("num");
}catch(NumberFormatException nfe){ 
}

NoticeService ns = new NoticeService();
List<String> files = ns.searchDetailNotice(num).getFileName();

File saveDir = new File("C:/dev/workspace/2nd_prj_restArea/src/main/webapp/manage/upload");
File file= null;
for(String fileName : files){
	file = new File(saveDir.getAbsolutePath()+File.separator+fileName);
	file.delete();
}

flag = ns.deleteNotice(num);
pageContext.setAttribute("flag", flag);
%>
<script type="text/javascript">
<c:choose>
<c:when test="${flag}">
var msg = "글을 삭제했습니다.";
alert(msg);
location.href = "notice_list.jsp";
</c:when>
<c:otherwise>
var msg = "글 삭제 중 문제가 발생했습니다.";
alert(msg);
history.back();
</c:otherwise>
</c:choose>
</script>
