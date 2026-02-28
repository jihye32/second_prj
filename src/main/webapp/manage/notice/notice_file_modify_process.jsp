<%@page import="kr.co.sist.admin.notice.NoticeService"%>
<%@page import="org.json.simple.JSONObject"%>
<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@page import="java.io.File"%>
<%@ page language="java" contentType="application/json; charset=UTF-8"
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

String originFileName = mr.getParameter("originalFileName");
String modifyFile = mr.getFilesystemName("modifyFile");//서버에 있는 파일명. 같은 이름 존재 불가능

//업로드된 파일의 크기를 얻어서, 업로드 가능 크기와 비교
File compareFile= new File(saveDir.getAbsolutePath()+File.separator+modifyFile);
boolean flag = false;
if(flag=(compareFile.length() > maxSize)){
	compareFile.delete();
}

if(!flag){
	NoticeService ns = new NoticeService();
	flag = ns.modifyFile(originFileName, modifyFile);
}

if(flag){
	File originFile= new File(saveDir.getAbsolutePath()+File.separator+originFileName);
	originFile.delete();
}
JSONObject jsonObj = new JSONObject();
jsonObj.put("resultFlag", flag);
jsonObj.put("uploadName", modifyFile);

%>
<%=jsonObj.toJSONString()%>