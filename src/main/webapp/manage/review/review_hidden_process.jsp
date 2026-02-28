<%@page import="kr.co.sist.admin.review.ReviewDTO"%>
<%@page import="kr.co.sist.admin.review.ReviewService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../common/login_check.jsp" %>
<%
ReviewService rs = new ReviewService();
ReviewDTO rDTO = new ReviewDTO();
int num = 0;
try{
	num = Integer.parseInt(request.getParameter("num"));
	String flag = request.getParameter("flag");
	rDTO.setNum(num);
	rDTO.setHidden_flag(flag);
	rs.modify(rDTO);
}catch(NumberFormatException nfe){ 
}

response.sendRedirect(request.getParameter("url"));
%>