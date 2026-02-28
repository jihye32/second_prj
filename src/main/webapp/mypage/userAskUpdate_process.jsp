<%@page import="kr.co.sist.user.mypage.AskDetailDTO"%>
<%@page import="kr.co.sist.user.mypage.AskDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    request.setCharacterEncoding("UTF-8");

    String askNumStr = request.getParameter("askNum");
    String askContents = request.getParameter("askContents");
    String userId = (String)session.getAttribute("id");

    if(userId == null) { 
        response.sendRedirect("../login/userLogin.jsp");
        return;
    }
    
    if(askNumStr == null || askContents == null) {
        out.println("<script>alert('잘못된 접근입니다.'); history.back();</script>");
        return;
    }

    int askNum = Integer.parseInt(askNumStr);

    AskDetailDTO dto = new AskDetailDTO();
    dto.setAskNum(askNum);
    dto.setAskDetail(askContents);

    AskDAO dao = AskDAO.getInstance();
    int result = dao.updateAsk(dto);

    if(result == 1) {
        out.println("<script>alert('문의 내용이 수정되었습니다.'); location.href='userAskDetail.jsp?askNum=" + askNum + "';</script>");
    } else {
        out.println("<script>alert('수정에 실패했습니다.'); history.back();</script>");
    }
%>