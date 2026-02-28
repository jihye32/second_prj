<%@page import="kr.co.sist.user.mypage.AskDetailDTO"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.user.mypage.AskService"%>
<%@ page language="java" contentType="application/json; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<% 
String selectedLine=request.getParameter("line");

AskService askService = AskService.getInstance();
 

List<AskDetailDTO> lineList = askService.showLine();
pageContext.setAttribute("lineList", lineList);//전체 노선

List<AskDetailDTO> restAreaList = null;
if (selectedLine != null) {
    //선택한 노선이름을 넣으면 해당하는 휴게소 목록나와야함
    restAreaList = askService.showRestAreaName(selectedLine);
}

if (restAreaList != null) {
    StringBuilder jsonBuilder = new StringBuilder();
    jsonBuilder.append("[");
    for (int i = 0; i < restAreaList.size(); i++) {
        AskDetailDTO askDTO = restAreaList.get(i);
        jsonBuilder.append("{\"restAreaName\":\"")
        .append(askDTO.getRestAreaName()).append("\"}");
        if (i < restAreaList.size() - 1) {
            jsonBuilder.append(",");
        }
    }
    jsonBuilder.append("]");
    out.print(jsonBuilder.toString());
} else {
    out.print("[]"); //결과가 없을 때 빈 배열 반환
}
out.flush();
return;


%>