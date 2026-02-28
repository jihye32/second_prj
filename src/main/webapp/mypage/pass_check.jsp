<%@page import="kr.co.sist.siteProperty.SiteProperty"%>
<%@page import="java.util.Base64"%>
<%@page import="java.security.MessageDigest"%>
<%@page import="kr.co.sist.chipher.DataEncryption"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    String password = request.getParameter("password");
    String key=SiteProperty.spVO.getKey();

    try {
    	 
    	MessageDigest md=MessageDigest.getInstance("SHA-1");
    	md.update(password.getBytes());
    	byte[]shaArr=md.digest();
    	String cipherPass=new String(Base64.getEncoder().encode(shaArr));
        
        
        out.print(cipherPass);
        
    } catch(Exception e) {
        out.print("error");
    }
%>