<%@page import="kr.co.sist.siteProperty.SiteProperty"%>
<%@page import="kr.co.sist.user.joinfrm.MemberJoinDTO"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@page import="java.util.Base64"%>
<%@page import="java.security.MessageDigest"%>
<%@page import="kr.co.sist.chipher.DataEncryption"%>
<%@page import="kr.co.sist.user.joinfrm.MemberJoinDTO"%>
<%@page import="kr.co.sist.user.joinfrm.MemberJoinService"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.sql.Date"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
MemberJoinDTO mjDTO=new MemberJoinDTO();
//아이디는 할 필요없음
String id=request.getParameter("id");
//암호화 
//16자의 키
String key=SiteProperty.spVO.getKey();
DataEncryption de=new DataEncryption(key);
mjDTO.setId(id);

String password=request.getParameter("password");
MessageDigest md=MessageDigest.getInstance("SHA-1");
md.update(password.getBytes());
byte[]shaArr=md.digest();
String sha=new String(Base64.getEncoder().encode(shaArr));

mjDTO.setUserPass(sha);

//이름 양방향
String name=request.getParameter("name");
String chiperName=de.encrypt(name);
mjDTO.setName(chiperName);

//생일 암호화 필요없음
String birth = request.getParameter("birth");
if (birth != null && !birth.trim().isEmpty()) {
    mjDTO.setBirth(Date.valueOf(birth));
} else {
}//end else


//전번 양방향
String tel=request.getParameter("tel");
String chiperTel=de.encrypt(tel);
mjDTO.setTel(chiperTel);

String cell=request.getParameter("cell");
String chiperCell=de.encrypt(cell);
mjDTO.setPhone(chiperCell);


String email1 = request.getParameter("email1");
String email2 = request.getParameter("email2");

//만약 도메인주소 직접 입력이면 그 값 가져오기 id="emailUserInput"
String emailCustom = request.getParameter("emailUserInput");

if("직접 입력".equals(email2)){
    email2 = emailCustom;
}

//이메일 양방향
String email = email1 + "@" + email2;
String chiperEmail=de.encrypt(email);
mjDTO.setEmail(chiperEmail);

//성별 암호화 필요없음
//라디오버튼은 만약 남자면 1, 여자면 2로 들어감
//이것을 M,F로 변경
String gender=request.getParameter("gender");
if(gender.equals("1")){
	gender="M";
}else{//2
	gender="F";
}
mjDTO.setGender(gender);


//우편번호 양방향
String zipcode=request.getParameter("zipcode");
String chiperZip=de.encrypt(zipcode);
mjDTO.setPostcode(chiperZip);

String addr=request.getParameter("addr");
String chiperAddr=de.encrypt(addr);
mjDTO.setAddress(chiperAddr);

String addrDetail=request.getParameter("addrDetail");
String chiperAddrDetail=de.encrypt(addrDetail);
mjDTO.setAddressDetail(chiperAddrDetail);

mjDTO.setJoinDate(Date.valueOf(LocalDate.now()));
mjDTO.setDeleteFlag("N");//가입할 때는 deleteflag무조건 false로 주기

MemberJoinService mjService=MemberJoinService.getInstance();
mjService.joinMember(mjDTO);

response.sendRedirect("joinDone.jsp");

%>