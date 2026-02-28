<%@page import="kr.co.sist.user.userinfo.UserInfoDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");

    if(!"POST".equalsIgnoreCase(request.getMethod())){
        response.sendRedirect("idPassFind.jsp");
        return;
    }

    String name = request.getParameter("name");
    String id = request.getParameter("id"); 
    String email = request.getParameter("email");

    boolean isExist = false;
    UserInfoDAO dao = UserInfoDAO.getInstance();

    if(name != null && id != null && email != null) {
    	isExist = dao.selectCheckUser(name, id, email);
    }

    if (isExist) {
        request.setAttribute("targetId", id);
        pageContext.forward("passFindSuccess.jsp");
        
    } else {
        response.sendRedirect("passFindFail.jsp");
    }
%>