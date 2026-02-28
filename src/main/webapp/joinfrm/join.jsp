<%@page import="kr.co.sist.user.joinfrm.MemberJoinService"%>
<%@page import="kr.co.sist.admin.member.MemberService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ include file="../fragments/siteProperty.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>

<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_sub.css" />

<link rel="shortcut icon" type="image/x-icon"
	href="${CommonURL}/resource/images/favicon.ico" />
<style type="text/css">
/* 회원가입 폼 */
.writeForm{margin-top:60px; text-align:left;}
.writeForm > table{width:100%; border-top:2px solid #888;}
.writeForm table .writeForm_col01{width:150px;}
.writeForm table .writeForm_col02{width:15%;}
.writeForm table .writeForm_col03{width:35%;}
/*.writeForm table tr{border-bottom:1px solid #e1e3e4; font-size:0;}*/
.writeForm > table > tbody > tr{border-bottom:1px solid #e1e3e4; }
.writeForm > table > tbody > tr > th{padding:10px; font-size:14px; color:#222; background:#f9f8f8}
.writeForm > table > tbody > tr > td{padding:15px 5px 15px 15px; color:#444;}
.writeForm table tr td input[type="text"]{height:37px; border:1px solid #dedede; font-size:14px; padding:0 20px; vertical-align:middle; box-sizing:border-box;}
.writeForm table tr td input[type="password"]{height:37px; border:1px solid #dedede; font-size:14px; padding:0 20px; vertical-align:middle; box-sizing:border-box;}
.writeForm table tr td input[type="file"]{width:60%; height:42px; border:1px solid #dedede; font-size:14px; padding:7px 20px; vertical-align:middle; box-sizing:border-box;}
.writeForm table tr td .inputTxt{width:248px;}
.writeForm table tr td .inputPass{width:248px;}
/*.writeForm table tr td .inputTxt{width:calc(30% - 40px);}*/
.writeForm table tr td .inputPass.size02{width:calc(40% - 40px); max-width:248px;}
.writeForm table tr td .inputNum{width:100px; text-align:center;}
.writeForm table tr td .inputNum:first-of-type{margin-right:10px;}
.writeForm table tr td .inputEmail{width:248px;}
.writeForm table tr td input[type="text"].inputEmail02 {vertical-align:top;}
.writeForm table tr td .inputTit{width:80%;}
.writeForm table tr td select {width:140px; height:37px; padding:0 0 0 10px; font-size:14px; color:#666; margin-right:10px; text-align:center; text-align-last: center; border-color:#dedede; vertical-align:top;}
.writeForm_top table tr td select{width:70%;}
.writeForm table tr td select.selecEmail{width:245px;}
.writeForm table tr td select option{text-align:center;}
.writeForm table tr td > span{margin:0 10px; font-size:14px; color:#444; vertical-align:middle;}
.writeForm table tr td span.label{font-size:14px;}
.writeForm table tr td.step span{color:#333; font-weight:500;}
.writeForm table tr td span a{font-size:18px;}
.writeForm table tr td textarea{width:100%; height:268px; padding:15px; margin:13px 0; resize:none; font-size:14px; box-sizing:border-box; border:1px solid #dedede;}
.writeForm_btn{text-align:center; margin-top:60px; font-size:0;}
.writeForm_btn a{display:inline-block; width:180px; height:50px; line-height:50px; color:#fff; font-size:15px;}
.writeForm_btn a:last-of-type{background:#87888a; margin-left:10px;}

.writeForm table tr td .label_wrap{margin:0;}
.writeForm table tr td a.id_ch{display:inline-block; width:140px; height:37px; line-height:35px; font-size:14px; color:#222; margin-left:10px; text-align:center; vertical-align:middle; box-sizing:border-box; border:1px solid #222;}
.writeForm table tr td a.zip_ch{display:inline-block; width:140px; height:37px; line-height:35px; font-size:14px; color:#222; margin-left:10px; text-align:center; vertical-align:middle; box-sizing:border-box; border:1px solid #222;}

.writeForm table tr td span.password_ch{font-size:14px; color:#666; margin:0 60px 0 40px;}
.writeForm table tr td.editor{padding:13px 0;}
.writeForm table tr td .addr{width:calc(50% - 40px);}

.writeForm table tr td{overflow:hidden;}
.writeForm table tr td select.selectNum{width:100px;}
.writeForm table tr td label{font-size:14px; margin-right:30px; vertical-align:middle;}
.writeForm table tr td label:last-of-type{margin-right:0;}
.writeForm table tr td input[type="checkbox"]{width:15px; height:15px; margin:0 10px 0 20px; vertical-align:middle;}
.writeForm table tr td input[type="radio"]{width:15px; height:15px; margin-right:10px; vertical-align:middle;}
.writeForm table tr td i{font-style:normal;}
.writeForm table tr td .modal-content input[type="checkbox"] {margin:4px 0 0 -20px;}

.writeForm table tr .spam_td{font-size:14px;}
.writeForm table tr .spam_td img{margin:0 10px; vertical-align:middle;}
.writeForm span.col01 {color:#ea1c5b; display:inline-block; margin-right:3px;}
.writeForm th span.col01 {margin-left:-9px;}
.writeForm td p.he_txt {margin-bottom:5px;}

th, td {text-align: left;}
.cont{position:absolute; left:500px}
footer{position:absolute; top:1400px}
  
</style>
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">


	function idCheck(){
		//이건 사용자가 중복확인을 하면 true가 됨
		//왜냐면 중복확인을 필수로 해야하기 때문,,안하면 가입못하도록 막기
		document.getElementById("idCheckedStatus").value = "true";
		
		var id = document.getElementById("id").value.trim();//사용자가 입력한 아이디
		if (id.length < 4 || !/^[a-zA-Z0-9]+$/.test(id)) {
            return;
        }

		// ID가 4자 이상, 영문/숫자일 경우에만 팝업 실행
		window.open("idCheck.jsp?id=" + id + "&type=idCheck",
				"idCheck",
				"width=500,height=400,top=" + (window.screenY+100) +
				",left=" + (window.screenX+250));
	}//중복확인 창


	
	$(function(){
		
		//아이디 입력 ajax
		$("#id").on("keyup change", function(){
			let id = $(this).val().trim();
			let regId = /^[a-zA-Z0-9]+$/;
			
			//만약 중복확인을 껐으면
			//중복확인을 다시 해야 함
			//$("#idCheckedStatus").val("false");//중복확인 값을 true false로 하기
			//왜냐하면 사용자가 값 수정할수도잇음
			
			
			if(id.length < 4 || !regId.test(id) ){
				$.ajax({
					url:"id_html.jsp", 
					type:"GET",
					dataType:"HTML",
					success:function(html){
						$("#idOutput").html(html);
					}
				});
			} else {
				$("#idOutput").html("");
			}
		});
		
		// 비밀번호, 비밀번호 확인 일치,길이 검사
		$("#password, #password2").on("keyup change", function(){
			let pass1 = $("#password").val().trim();
			let pass2 = $("#password2").val().trim();
			let isValid = true;
			
			//6~13
			if(pass2.length > 0 && (pass2.length < 6 || pass2.length > 13) ){
				isValid = false;
			}
			//비번,비번확인 같아야함
			if(pass1 !== pass2){
				isValid = false;
			}
			
			if(pass1.length > 0 && pass2.length > 0 && !isValid){
				$.ajax({
					url:"password_html.jsp", 
					type:"GET",
					dataType:"HTML",
					success:function(html){
						$("#passOutput").html(html);
					}
				});
			} else {
				$("#passOutput").html("");
			}
		});//password keyup change
		
		
		// 이름 유효성 검사한글, 영문만 
		$("#name").keyup(function(){
			let regName = /^[가-힣a-zA-Z]+$/;
			let name = $(this).val().trim();
			
			if(!regName.test(name) || name === ""){
				$.ajax({
					url:"name_html.jsp",
					type:"GET",
					dataType:"HTML",
					success:function(html){
						$("#nameOutput").html(html);
					}
				});
			} else {
				$("#nameOutput").html("");
			}
		});//name keyup
		
		
		// 전화번호 휴대폰 번호 
		let regTel = /^[0-9-]+$/;
		
		$("#tel, #cell").keyup(function(){
			let val = $(this).val().trim();
			let fieldId = $(this).attr('id');
			let outputId = fieldId === 'tel' ? '#telOutput' : '#cellOutput';
			
			// 길이 11~13자(일반적으로 하이픈 포함)
			if(val === "" || !regTel.test(val) || val.length < 11 || val.length > 13){
				$.ajax({
					url:"cell_html.jsp", // 오류 메시지를 담은 HTML 파일
					type:"GET",
					dataType:"HTML",
					success:function(html){
						$(outputId).html(html);
					}
				});
			} else {
				$(outputId).html("");
			}
		});//tel, cell keyup

		
		// 이메일 한글 포함 여부
		$("#email1").keyup(function(){
			let regEmail = /[ㄱ-힣]/g;
			let email1 = $(this).val().trim();
			
			if(regEmail.test(email1) || email1==""){
				$.ajax({
					url:"email_html.jsp",
					type:"GET",
					dataType:"HTML",
					success:function(html){
						$("#emailOutput").html(html);
					},
					error:function(xhr){
						alert(xhr.status);
					}
				});
			} else {
				$("#emailOutput").html("");
			}
		});//email1 keyup 
		
	

		
		// 이메일 직접 입력 처리
		$("#emailUserInput").hide(); //기본적으로 숨겨진상태

		$("#email2").change(function(){
			

			if( $(this).val()=== "직접 입력"){
				$("#emailUserInput").val("").show().focus();
			} else {
				$("#emailUserInput").hide();
			}
		});

	});
	
	
	function submit(){
		
		let form = document.getElementById('joinMemberForm');
		
	    if(form.id.value.trim() == "" || form.idCheckedStatus.value !== 'true' ){
	        alert("아이디 중복확인은 필수입니다.");
	        form.id.focus();
	        return false;
	    }
	    
	    let pass1 = form.password.value.trim();
	    let pass2 = form.password2.value.trim();
	    if(pass1 === "" || pass2 === ""){
	        alert("정보를 올바르게 입력해주세요.");
	        form.password.focus();
	        return false;
	    }
	    if(pass1 !== pass2){
	        alert("비밀번호가 일치하지 않습니다.");
	        form.password2.focus();
	        return false;
	    }
	    if(pass1.length < 6 || pass1.length > 13){
	        alert("비밀번호는 6자 이상 13자 이하로 입력해주세요.");
	        form.password.focus();
	        return false;
	    }
	    
	    // 3. 이름 검사 (필수 입력 & 형식)
	    let regName = /^[가-힣a-zA-Z]+$/;
	    if(form.name.value.trim().length >20 || form.name.value.trim() === "" || !regName.test(form.name.value.trim())){
	        alert("이름을 올바르게 입력해주세요(한글, 영문만 허용)");
	        form.name.focus();
	        return false;
	    }
	    
	    if(form.birth.value.trim() === ""){
	    	alert("생년월일을 입력해주세요.");
	        form.birth.focus();
	        return false;
	    }

	    let regTel = /^[0-9-]+$/;
	    if(form.tel.value.trim().length !== 13 || form.tel.value.trim() === "" || !regTel.test(form.tel.value.trim())){
	        alert("연락처를 올바르게 입력해주세요(숫자와 하이픈만 허용)");
	        form.tel.focus();
	        return false;
	    }
	    if(form.cell.value.trim() === "" || form.cell.value.trim().length !== 13 || !regTel.test(form.cell.value.trim())){
	        alert("휴대폰 번호를 올바르게 입력해주세요(하이픈 포함 13자)");
	        form.cell.focus();
	        return false;
	    }
	    
	    let email1 = form.email1.value.trim();
	    let email2 = form.email2.value;
	    let emailUserInput = form.emailUserInput.value.trim();
	    let regEmail = /[ㄱ-힣]/;

	    if( email1 === "" || regEmail.test(email1) ){
	        alert("이메일 주소를 올바르게 입력해주세요.");
	        form.email1.focus();
	        return false;
	    }
	    if(email2 === "" || (email2 === "직접 입력" && emailUserInput === "") ){
	        alert("이메일 도메인을 선택하거나 직접 입력해주세요.");
	        if(email2 === "직접 입력") { form.emailUserInput.focus(); }
	        else { form.email2.focus(); }
	        return false;
	    }
	    
	    let genderChecked = form.gender[0].checked || form.gender[1].checked;
	    if(!genderChecked){
	        alert("성별을 선택해주세요.");
	        form.gender[0].focus();
	        return false;
	    }

	    if(form.zipcode.value.trim() === "" || form.addr.value.trim() === ""){
	        alert("우편번호 검색을 통해 주소를 입력해주세요.");
	        document.getElementById('btnZipSearch').focus();
	        return false;
	    }
	    if(form.addrDetail.value.trim() === ""){
	        alert("상세 주소를 입력해주세요.");
	        form.addrDetail.focus();
	        return false;
	    }

	    if(confirm("회원가입을 진행하시겠습니까?")) {
	        document.getElementById('joinMemberForm').submit();
	    }
	}
	
	
</script>

<script src="//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>

<script type="text/javascript">
window.onload=function(){
	document.getElementById("btnZipSearch").addEventListener("click",findPostcode);
}


</script>

<script>
    //본 예제에서는 도로명 주소 표기 방식에 대한 법령에 따라, 내려오는 데이터를 조합하여 올바른 주소를 구성하는 방법을 설명합니다.
    function findPostcode() {
        new daum.Postcode({
            oncomplete: function(data) {
                // 팝업에서 검색결과 항목을 클릭했을때 실행할 코드를 작성하는 부분.

                // 도로명 주소의 노출 규칙에 따라 주소를 표시한다.
                // 내려오는 변수가 값이 없는 경우엔 공백('')값을 가지므로, 이를 참고하여 분기 한다.
                var roadAddr = data.roadAddress; // 도로명 주소 변수
                var extraRoadAddr = ''; // 참고 항목 변수

                // 법정동명이 있을 경우 추가한다. (법정리는 제외)
                // 법정동의 경우 마지막 문자가 "동/로/가"로 끝난다.
                if(data.bname !== '' && /[동|로|가]$/g.test(data.bname)){
                    extraRoadAddr += data.bname;
                }
                // 건물명이 있고, 공동주택일 경우 추가한다.
                if(data.buildingName !== '' && data.apartment === 'Y'){
                   extraRoadAddr += (extraRoadAddr !== '' ? ', ' + data.buildingName : data.buildingName);
                }
                // 표시할 참고항목이 있을 경우, 괄호까지 추가한 최종 문자열을 만든다.
                if(extraRoadAddr !== ''){
                    extraRoadAddr = ' (' + extraRoadAddr + ')';
                }

                // 우편번호와 주소 정보를 해당 필드에 넣는다.
                document.getElementById('zipcode').value = data.zonecode;
                document.getElementById("addr").value = roadAddr;
                document.getElementById("addrDetail").focus();
                
               
                
            }
        }).open();
    }//findPostcode
</script>
</head>

<body>
	<header>
	<c:if test="${ empty sessionScope.id }">
			<jsp:include page="../fragments/header_login.jsp" />
		</c:if>

		<c:if test="${ not empty sessionScope.id }">
			<jsp:include page="../fragments/header_logout.jsp" />
		</c:if>
	</header>
	<main>
		<div class="topVis login">
			<div class="inner">
				<p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>회원가입</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<div class="cont" id="cont">
				<h3>회원가입</h3>
				
				<form id="joinMemberForm" action="joinProcess.jsp" method="post">
				<input type="hidden" id="idCheckedStatus" name="idCheckedStatus" value="false"> 
				<div class="writeForm">
					<table>
				<colgroup>
					<col class="writeForm_col01" />
					<col width="*" />
				</colgroup>
				<tr>
					<th><label for="id">아이디</label></th>
					<td>
						<input data-value="아이디를 입력해주세요."name="id" id="id" class="inputTxt inputIdtype" type="text" maxlength="20"  />&nbsp;<input type="button" id="idDupCheck" value="ID 중복확인" onclick="idCheck()" class="btn btn-secondary">
					<div id="idOutput"  style="color:red"></div>
					</td>
				</tr>
				<tr>
					<th><label for="password">비밀번호</label></th>
					<td>
						<input data-value="비밀번호를 입력해주세요." name="password" id="password" class="inputPass size02" type="password"  />
						<span class="password_ch"><label for="password2">비밀번호 확인</label></span>
						<input data-value="비밀번호를 입력해주세요." name="password2" id="password2" class="inputPass size02 mmarT10" type="password"  /><br>
						<span>*6~13자의 영문, 숫자, 특수문자를 조합하여 입력</span>
						
						<div id="passOutput" style="color:red"></div>
					</td>
				</tr>
				<tr>
					<th><label for="name">이름</label></th>
					<td>
						<input data-value="이름을 입력해주세요." id="name" name="name" class="inputTxt inputName" type="text"  />
					<div id="nameOutput" style="color:red"></div>
					</td>
				</tr>
				<tr>
					<th scope="row"><label for="">생일</label></th>
					<td >
						<input type="date" id="birthInput" name="birth" data-value="생년월일을 입력해 주세요."/>
						<span id="CalregistdateIcon">
						
						</span>
					</td>
				</tr>
				<tr>
					<th>연락처</th>
					<td>
						<input type="text" name="tel" id="tel" value="" data-value=""  />
						<div id="telOutput"  style="color:red"></div>
						
					</td>
				</tr>
				<tr>
					<th>휴대폰</th>
					<td>
						<input type="text" name="cell" id="cell" value="" data-value="휴대폰 번호를 입력해주세요."  />
						<div id="cellOutput"  style="color:red"></div>
					</td>
				</tr>
				
				<tr>
					<th><label for="email">이메일</label></th>
					<td class="mail_type">
						<input data-value="이메일을 입력해주세요." name="email1" id="email1" class="inputEmail" type="text" maxlength="100"  /><span class="email_txt">@</span>
						<input type="text" id="emailUserInput" name="emailUserInput" class="inputEmail" >
						<select class="selecEmail" name="email2" id="email2" data-value="이메일을 선택해주세요.">
							<option value="">선택해주세요.</option>
							<option value='직접 입력' id="userInput" >직접 입력</option><option value='naver.com'   >naver.com</option><option value='daum.net'   >daum.net</option><option value='gmail.com'   >gmail.com</option>
						</select>
						<div id="emailOutput" style="color:red"></div>
						
					</td>
				</tr>
				<tr>
					<th><label for="gender">성별</label></th>
 					<td> 
						<input data-value="성별을 선택하세요." name="gender" type="radio" id="radio_check01" value="1" /><label for="radio_check01">남자</label>
 						<input name="gender" type="radio" id="radio_check02"  value="2"/><label for="radio_check02">여자</label>
 					</td> 
				</tr> 
				
				<tr>
					<th><label for="zipcode">우편번호</label></th>
					<td>
						<input data-value="우편번호를 입력해주세요." type="text" class="zipcode" id="zipcode" name="zipcode" value="" readonly="readonly"  />
						<input type="button" id="btnZipSearch" value="우편번호 검색" class="btn btn-secondary">
					</td>
				</tr>
				<tr>
					<th><label for="addr0">주소</label></th>
					<td class="addr_td">
						<input data-value="주소를 입력해주세요." type="text" id="addr" class="addr" name="addr" value="" readonly="readonly"  /><br />
						<input data-value="상세주소를 입력해주세요." type="text" id="addrDetail" class="addr" name="addrDetail" value="" style="margin-top:7px;"  />
					</td>
				</tr>
			</table>
		</div>
		<div class="writeForm_btn">
		<div id="alertDiv"></div>
			<a href="#" onClick="submit();" id="submitLink" style="background:blue">확인</a>
			
			<a href="#" onclick="document.getElementById('joinMemberForm').reset(); return false;">취소</a>
		</div>
		</form>
		</div>
		</section>
		
		
	</main>
	<footer>
		<jsp:include page="../fragments/footer.jsp" />
	</footer>

	</body>
</html>