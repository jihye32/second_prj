<%@page import="kr.co.sist.user.joinfrm.MemberJoinService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="../fragments/siteProperty.jsp"%>
<%
    // 중복 확인 처리
    String checkId = request.getParameter("checkId");
    String resultMessage = "";
    boolean isAvailable = false;

    if(checkId != null && !checkId.trim().isEmpty()){
        MemberJoinService mjService = MemberJoinService.getInstance();

        try {
            boolean isDup = mjService.checkIdDup(checkId);

            if(isDup){
                resultMessage = "<div class='unavailable'>이미 사용중인 아이디입니다.</div>";
                isAvailable = false;
            } else {
                resultMessage = "<div class='available'>사용 가능한 아이디입니다.</div>";
                isAvailable = true;
            }
        } catch(Exception e){
            e.printStackTrace();
            resultMessage = "<div class='unavailable'>오류가 발생했습니다. 다시 시도해주세요.</div>";
            isAvailable = false;
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
<link rel="shortcut icon" type="image/x-icon"
   href="${CommonURL}/resource/images/favicon.ico" />
<meta charset="UTF-8">
<title>쌍용휴게소 안내센터</title>

<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
<!-- bootstrap CDN 끝 -->

<style type="text/css">
div{text-align:center}
#title{font-size:30px; font-weight:bold}
#confirmId{color:red}
.available{color:blue; font-weight:bold; margin-top:10px;}
.unavailable{color:red; font-weight:bold; margin-top:10px;}
#useBtn{margin-top:10px;}
</style>

<!-- jQuery CDN 시작 -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<script type="text/javascript">
// 중복확인 완료된 ID 저장
let verifiedId = "<%= checkId != null && isAvailable ? checkId : "" %>";

// jQuery ready 사용 (window.onload보다 권장)
$(document).ready(function(){
    // 부모창에서 아이디 가져오기
    const urlParams = new URLSearchParams(location.search);
    const checkId = urlParams.get("checkId");

    // checkId 파라미터가 없을 때만 부모창에서 값 가져오기
    if(checkId === null && window.opener) {
        try {
            let parentId = window.opener.document.getElementById("id").value;
            if(parentId && parentId.trim() !== "" && parentId !== "null"){
                document.getElementById("idCheck").value = parentId;
            }
        } catch(e) {
            console.log("부모창에서 값을 가져올 수 없습니다.");
        }
    }

    // 핵심! 아이디 입력값이 변경되면 중복확인 상태 초기화
    $("#idCheck").on("input", function(){
        let currentId = $(this).val().trim();
        let regId = /^[a-zA-Z0-9]+$/;
        
        // 입력값이 중복확인된 ID와 다르면 사용하기 버튼 숨김
        if(currentId !== verifiedId){
            $("#useBtn").hide();
            $("#output").html(""); // 이전 메시지 제거
        }
        
        // 유효성 검사
        if(currentId.length > 0 && (currentId.length < 4 || !regId.test(currentId))){
            $("#output").html("<div class='unavailable'>아이디는 4자 이상의 영문자와 숫자만 입력 가능합니다.</div>");
            $("#useBtn").hide();
        } else if(currentId.length >= 4 && currentId === verifiedId) {
            $("#useBtn").show(); // 중복확인된 ID로 되돌리면 다시 표시
        }
    });
    
    // Enter 키로 중복확인
    $("#idCheck").keypress(function(e){
        if(e.which === 13) { // Enter 키
            check();
        }
    });
});

// 중복 확인 함수 (핵심!)
function check(){
    let id = document.getElementById("idCheck").value.trim();
    let regId = /^[a-zA-Z0-9]+$/;
    
    // 유효성 검사
    if(id === ""){
        alert("아이디를 입력해주세요.");
        document.getElementById("idCheck").focus();
        return;
    }
    
    if(id.length < 4){
        alert("아이디는 4자 이상 입력해주세요.");
        document.getElementById("idCheck").focus();
        return;
    }
    
    if(!regId.test(id)){
        alert("아이디는 영문자와 숫자만 입력 가능합니다.");
        document.getElementById("idCheck").focus();
        return;
    }
    
    // 중복확인 페이지로 이동 (현재 페이지를 다시 로드하면서 checkId 파라미터 전달)
    location.href = "idCheck.jsp?checkId=" + encodeURIComponent(id);
}

// 사용하기 버튼 - 부모창에 값 전달하고 창 닫기
function applyId(){
    let id = document.getElementById("idCheck").value.trim();
    
    // 중복확인된 ID와 현재 입력값이 다르면 경고
    if(id !== verifiedId){
        alert("중복확인을 다시 진행해주세요.");
        return;
    }
    
    if(!window.opener){
        alert("부모 창을 찾을 수 없습니다.");
        return;
    }
    
    try {
        // 부모창의 id 필드에 값 설정
        window.opener.document.getElementById("id").value = id;
        // 부모창의 id 필드를 읽기전용으로 변경
        window.opener.document.getElementById("id").readOnly = true;
        if(window.opener.document.getElementById("idChecked")){
            window.opener.document.getElementById("idChecked").value = "true";
        }
        
        window.close();
    } catch(e) {
    }
}
</script>
</head>
<body>
<br>
<div>
<br>
<span id="title">ID CHECK 아이디 중복확인</span>
<br>
<div>사용하고자 하는 아이디를 입력해주세요.<br>
아이디 중복확인 후 사용 가능한 아이디로 선택하시면 됩니다.</div>
<br>
<input type="text" id="idCheck" placeholder="4글자 이상 입력" 
       value="<%= checkId != null ? checkId : "" %>" autofocus>
<input type="button" id="idBtn" class="btn btn-secondary" value="ID 중복확인" onclick="check()"><br>

<div id="output"><%= resultMessage %></div>

<% if(isAvailable){ %>
    <input type="button" id="useBtn" class="btn btn-primary" value="사용하기" onclick="applyId()" style="display:inline-block;">
<% } else { %>
    <input type="button" id="useBtn" class="btn btn-primary" value="사용하기" onclick="applyId()" style="display:none;">
<% } %>

</div>
</body>
</html>