<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" info="header"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="../../fragments/siteProperty.jsp"%>
<a class="navbar-brand me-0 px-3 col-md-3 col-lg-2 text-white" href="${CommonURL}/manage/dashboard/dashboard.jsp">
	고속도로 휴게소
</a>
<div class="text-white" style="padding-right: 20px">
	<c:out value="${date}"/>
</div>
