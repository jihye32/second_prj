<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ include file="../fragments/siteProperty.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>

<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/a_sub.css" />
<link rel="shortcut icon" type="image/x-icon" href="${CommonURL}/resource/images/favicon.ico" />
<link rel="stylesheet" type="text/css" href="${CommonURL}/resource/css/login.css">

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
    $(function() {
    });

    function loginCheck(obj) {
        if ($("#id").val().trim() == "") {
            alert("아이디를 입력해주세요.");
            $("#id").focus();
            return false;
        }
        if ($("#password").val().trim() == "") {
            alert("비밀번호를 입력해주세요.");
            $("#password").focus();
            return false;
        }
        return true;
    }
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
                        <li>로그인</li>
                        <li>로그인하기</li>
                    </ul>
                </div>
            </div>
        </div>
        <section class="inner">
            <aside>
                <h2 id="leftTitle">로그인</h2>
                <ul id="leftMenu">
                    <li class="on" id="MU00016"><a href="login.jsp">로그인</a></li>
                    <li class="" id="MU00017"><a href="idPassFind.jsp">아이디/비번 찾기</a></li>
                </ul>
            </aside>

            <div class="cont" id="cont">
                <h3>로그인</h3>
                <div class="login_wrap_inner">
                    <form name="login" id="login" method="post" action="loginProcess.jsp" onsubmit="return loginCheck(this);">
                        <p class="login_tit">
                            <span>LOGIN</span>회원전용서비스
                        </p>
                        <p class="login_subtit">로그인 후 확인하실 수 있습니다.</p>
                        
                        <p class="login_txt">
                            아이디와 비밀번호를 입력해주세요.<br />아직 회원이 아니신 분들은 회원가입 후 서비스를 이용하실 수 있습니다.
                        </p>
                        
                        <ul class="loginCon">
                            <li>
                                <div class="linp_wrap">
                                    <dl>
                                        <dt><label for="id">👤</label></dt>
                                        <dd><input type="text" name="id" id="id" placeholder="ID" /></dd>
                                    </dl>
                                    <dl>
                                        <dt><label for="password">🔒</label></dt>
                                        <dd><input type="password" name="password" id="password" placeholder="Password" /></dd>
                                    </dl>
                                </div> 
                                <a class="login_btn" href="javascript:;" id="loginBtn" onclick="$('#login').submit()">로그인</a>
                            </li>

                            <li class="last">
                                <div>
                                    <span>아직 회원이 아니신가요?</span> 
                                    <a href="${CommonURL}/joinfrm/join.jsp">회원가입</a>
                                </div>
                                <div>
                                    <span>정보를 분실하셨나요?</span> 
                                    <a href="idPassFind.jsp">아이디/비밀번호 찾기</a>
                                </div>
                            </li>
                        </ul>
                    </form>
                </div>
            </div>
        </section>
    </main>
    <footer>
        <jsp:include page="../fragments/footer.jsp" />
    </footer>
</body>
</html>