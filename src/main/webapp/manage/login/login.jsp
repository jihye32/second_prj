<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- 로그인 버튼 클릭하면 login_chk.jsp로 이동함 -->
<!DOCTYPE html>
<html lang="en" data-bs-theme="auto">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>고속도로 휴게소 관리자 로그인</title>
<link rel="shortcut icon" href="http://192.168.10.89/team_second_prj/admin/template/favicon.ico" type="image/x-icon">
<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
<!-- jQuery CDN 시작 -->
<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<jsp:include page="login_style_css.jsp" />
<script type="text/javascript">
let flag = true;

$(function(){
	$('#btnLogin').click(function(){
		emptyChk();
	});
});//ready

function emptyChk(){
	var id = $("#floatingInput").val();
	var pass = $("#floatingPassword").val();
	if(id.replace(/ /g,"")==""){
		$("#floatingInput").addClass("is-invalid");
		flag = false;
	}
	if(pass.replace(/ /g,"")==""){
		$("#floatingPassword").addClass("is-invalid");
		flag=false;
	}
	if(flag){
		loginChk(id, pass);
	}
}

function changeId(){
	if(!flag){
	$("#floatingInput").removeClass("is-invalid");
	}
}
function changePw(){
	if(!flag){
	$("#floatingPassword").removeClass("is-invalid");
	}
}

function loginChk(id, pass){
	$.ajax({
		url:"login_chk.jsp",
		type:"post",
		data:{id:id, password:pass},
		dataType:"JSON",
		error : function(xhr){
			alert("서버에서 문제가 발생하였습니다.");
			console.log(xhr.status);
		},
		success : function(jsonObj){
			$("#idWarning").html(jsonObj.idResult?move():"아이디/비밀번호 확인 필요");
		}
	});
}

function move(){
	location.href = "../dashboard/dashboard.jsp";
}
</script>

</head>
<body class="d-flex align-items-center py-4 bg-body-tertiary">
	<main class="form-signin w-100 m-auto">
			<!-- 로고 -->
			<img class="mb-4" src="../template/icon.png"
				alt="" width="72"><h1 class="h3 mb-3 fw-normal">로그인</h1>
 			<div class="form-floating">
				<input type="text" class="form-control" id="floatingInput" name = "id"
					placeholder="ID" onblur="changeId()"> <label for="floatingInput">ID</label>
			</div>
			<div class="form-floating">
				<input type="password" class="form-control" id="floatingPassword" name = "pass"
					placeholder="Password" onblur="changePw()"> <label for="floatingPassword">Password</label>
			</div>
			<input type="button" class="btn btn-primary w-100 py-2" id="btnLogin" value="로그인">
			<div id = "idWarning"></div>
	</main>
</body>
</html>