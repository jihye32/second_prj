<%@page import="java.util.Base64"%>
<%@page import="java.security.MessageDigest"%>
<%@page import="kr.co.sist.siteProperty.SiteProperty"%>
<%@page import="kr.co.sist.user.userinfo.UserInfoDAO"%>
<%@page import="kr.co.sist.user.userinfo.UserInfoDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    if (!"POST".equalsIgnoreCase(request.getMethod())) {
        response.sendRedirect("login.jsp");
        return;
    } 

    String id = request.getParameter("id");
    String pass = request.getParameter("password");   
    String moveUrl = "../index.jsp"; 
    
    boolean isLoginSuccess = false;
    String userName = ""; 

    if (id != null && !id.trim().isEmpty() && pass != null && !pass.trim().isEmpty()) {
        
        UserInfoDTO inputDTO = new UserInfoDTO();
        inputDTO.setUser_id(id);
        // 임성우 수정 시작

        //비번은 일방향
		String password=pass;
		MessageDigest md=MessageDigest.getInstance("SHA-1");
		md.update(password.getBytes());
		byte[]shaArr=md.digest();
		String sha=new String(Base64.getEncoder().encode(shaArr));
        
        inputDTO.setUser_pass(sha);// 일방향 암호화해서 setter로 dto에 저장
        // 임성우 수정 끝
        try {
            UserInfoDAO dao = UserInfoDAO.getInstance();
            UserInfoDTO resultDTO = dao.selectLogin(inputDTO);
            if (sha.equals(resultDTO.getUser_pass())) {
                isLoginSuccess = true;
                id = resultDTO.getUser_id();
                userName = resultDTO.getName();
            }
            
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
    
    if (isLoginSuccess) {
        session.setAttribute("id", id);
        session.setAttribute("name", userName);
        
        response.sendRedirect(moveUrl);
    } else {
%>
    <script type="text/javascript">
        alert("아이디 또는 비밀번호가 일치하지 않습니다.");
        history.back();
    </script>
<%
    }
%>