<%@page import="java.util.Enumeration"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.admin.notice.NoticeDTO"%>
<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="java.io.File"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@page import="kr.co.sist.admin.notice.NoticeService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %> 
<%
request.setCharacterEncoding("UTF-8");
//파일 저장 경로 설정
File saveDir = new File("C:/dev/workspace/2nd_prj_restArea/src/main/webapp/manage/upload");
//최대 크기 설정
int maxSize = 1024*1024*10;//10Mbyte로 제한
//업로드 크기 설정
int uploadSize = 1024*1024*600;//600Mbyte로 제한
//FileUpload 객체(MultipartRequest) 생성 -> 생성하자마자 업로드 됨.
MultipartRequest mr = new MultipartRequest(request, saveDir.getAbsolutePath(), uploadSize, "UTF-8", new DefaultFileRenamePolicy());
 
List<String> fileList = new ArrayList<String>();
Enumeration<String> files = mr.getFileNames();

boolean flag = false;
File compareFile= null;
while (files.hasMoreElements()) {
	String paramName = files.nextElement();
	String filesystemName = mr.getFilesystemName(paramName);

	compareFile = new File(saveDir.getAbsolutePath() + File.separator + filesystemName);
	if (compareFile.length() > maxSize) {
		compareFile.delete();
		flag = true;
		break;
	}

	if (filesystemName != null) {
		fileList.add(filesystemName);
	}
}
%>
<script type="text/javascript">
<c:if test="${flag}">
alert("저장할 수 있는 파일의 최대 크기는 10MByte 입니다.");
history.back();
</c:if>
</script>
<%
if (!flag) {
	NoticeDTO nDTO = new NoticeDTO();

	String title = mr.getParameter("title");
	String contents = mr.getParameter("contents");
	nDTO.setTitle(title);
	nDTO.setContents(contents);
	nDTO.setFileName(fileList);

	NoticeService ns = new NoticeService();

	flag = ns.write(nDTO);
}
pageContext.setAttribute("flag", flag);
%>
<script type="text/javascript">
<c:choose>
<c:when test="${flag}">
var msg = "글을 저장했습니다.";
alert(msg);
location.href = "notice_list.jsp";
</c:when>
<c:otherwise>
var msg = "글 작성 중 문제가 발생했습니다.";
alert(msg);
history.back();
</c:otherwise>
</c:choose>
</script>