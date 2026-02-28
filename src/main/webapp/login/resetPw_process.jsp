<%@page import="kr.co.sist.user.userinfo.UserInfoDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("UTF-8");
    String userId = request.getParameter("user_id"); 
    String newPw = request.getParameter("newPw");
    
    int cnt = 0;
    
    if(userId != null && !userId.isEmpty() && newPw != null) {
        UserInfoDAO dao = UserInfoDAO.getInstance();
        try { 
            cnt = dao.updatePass(userId, newPw);
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
    
    if(cnt == 1) {
%>
    <script type="text/javascript">
        alert("비밀번호가 성공적으로 변경되었습니다.\n로그인 페이지로 이동합니다.");
        location.href = "login.jsp"; 
    </script>
<%
    } else {
%>
    <script type="text/javascript">
        alert("비밀번호 변경에 실패했습니다. 다시 시도해주세요.");
        history.back();
    </script>
<%
    }
%>