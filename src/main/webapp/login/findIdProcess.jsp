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
    String email = request.getParameter("email");
    
    String foundId = null;
    UserInfoDAO dao = UserInfoDAO.getInstance();
    if(name != null && email != null && !name.isEmpty() && !email.isEmpty()) {
        try {
            foundId = dao.findIdByNameAndEmail(name, email);
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
    if (foundId != null) {
        request.setAttribute("foundName", name);
        request.setAttribute("foundId", foundId);
        
        pageContext.forward("idFindSuccess.jsp");
        
    } else {
        response.sendRedirect("idFindFail.jsp");
    }
%>