<%@page import="org.json.simple.JSONObject"%>
<%@page import="kr.co.sist.user.bookmark.BookmarkService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
String id = (String)session.getAttribute("id");

String codeParam = request.getParameter("restAreaCode");
if (codeParam == null) {
    response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
    out.print("{\"resultflag\":false}");
    return;
}
int code = Integer.parseInt(request.getParameter("restAreaCode"));
BookmarkService bs = BookmarkService.getInstance();
//1.JSONObject 생성
JSONObject jsonObj = new JSONObject();

if("true".equals(request.getParameter("removeFlag"))){ 
	boolean flag= bs.removeBookmark(id, code);
	jsonObj.put("resultFlag", flag);
}// end if

if("true".equals(request.getParameter("addFlag"))){
	boolean flag= bs.addBookmark(id, code);
	jsonObj.put("resultFlag", flag);
}// end if

out.print(jsonObj.toJSONString());
%>