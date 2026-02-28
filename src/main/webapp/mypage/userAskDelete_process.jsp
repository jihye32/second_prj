<%@page import="kr.co.sist.user.mypage.AskDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    String askNumStr = request.getParameter("askNum");
    String userId = (String)session.getAttribute("id");

    if(userId == null) {
        response.sendRedirect("../login/userLogin.jsp");
        return; 
    }
    
    if(askNumStr == null) {
        out.println("<script>alert('잘못된 접근입니다.'); history.back();</script>");
        return;
    }

    int askNum = Integer.parseInt(askNumStr);

    AskDAO dao = AskDAO.getInstance();
    
    int result = dao.deleteAsk(askNum);

    if(result == 1) {
        out.println("<script>alert('문의 내역이 삭제되었습니다.'); location.href='userAskList.jsp';</script>");
    } else {
        out.println("<script>alert('삭제에 실패했습니다. 잠시 후 다시 시도해주세요.'); history.back();</script>");
    }
%>