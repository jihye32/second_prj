<%@page import="org.json.simple.JSONObject"%>
<%@page import="kr.co.sist.admin.login.LoginService"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
//유효성 검증(DB 확인)
String id = request.getParameter("id");
String pass = request.getParameter("password");

LoginService ls = new LoginService();

boolean loginFlag = ls.searchLoginInfo(id, pass);
 if(loginFlag){
//유효성 검증 성공 후 
Date date = new Date();
SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
session.setAttribute("date", sdf.format(date));
}

JSONObject jsonObj = new JSONObject();
jsonObj.put("idResult",loginFlag);
out.print(jsonObj.toJSONString());
%>