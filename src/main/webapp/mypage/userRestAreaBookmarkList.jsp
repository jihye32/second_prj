<%@page import="kr.co.sist.user.restarea.RestAreaRangeDTO"%>
<%@page import="kr.co.sist.user.mypage.BookmarkRestAreaService"%>
<%@page import="kr.co.sist.user.restarea.RestAreaDTO"%>
<%@page import="kr.co.sist.user.restarea.RestAreaService"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
   pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ include file="../fragments/siteProperty.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>쌍용휴게소 안내센터</title>

<!-- 퍼온 css 시작-->
<link rel="stylesheet" type="text/css"
   href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
   href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
   href="${CommonURL}/resource/css/a_sub.css" />

<link rel="stylesheet" type="text/css"
   href="${CommonURL}/resource/css/b_common.css">
<link rel="stylesheet" type="text/css"
   href="${CommonURL}/resource/css/b_sub.css" />
<link rel="stylesheet" type="text/css"
   href="${CommonURL}/resource/css/b_reaction.css" />

<link rel="shortcut icon" type="image/x-icon"
   href="${CommonURL}/resource/images/favicon.ico" />
<!-- 퍼온 css 끝   -->

<style type="text/css">
/* 즐겨찾기 버튼 스타일 */
.favorite-btn {
   background: transparent;
   border: none;
   font-size: 24px;
   color: #f44336; /* 기본 빨간색 */
   cursor: pointer;
   padding: 0;
   transition: transform 0.3s ease;
}

.favorite-btn:hover {
   transform: scale(1.2); /* 마우스를 올리면 크기가 커짐 */
}

.favorite-btn .icon {
   font-size: 24px;
   transition: color 0.3s ease;
}
/* 즐겨찾기 버튼을 포함한 <td> 중앙 정렬 */
.favorite-td {
   text-align: center; /* 가로 가운데 정렬 */
   vertical-align: middle; /* 세로 가운데 정렬 */
}
/* 바로가기 버튼 스타일 */
.shortcut-btn {
   background: transparent;
   border: none;
   font-size: 30px; /* 아이콘 크기 조정 */
   color: #2196F3; /* 파란색 */
   cursor: pointer;
   padding: 5px;
   transition: transform 0.3s ease;
}

.shortcut-btn:hover {
   transform: scale(1.2); /* 마우스를 올리면 아이콘 크기 커짐 */
   color: #1E88E5; /* 마우스를 올리면 색상 변경 */
}

.shortcut-btn i {
   font-size: 30px; /* 아이콘 크기 */
   vertical-align: middle;
   transition: color 0.3s ease;
}
</style>
<!-- jQuery CDN 시작 -->
<script
   src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<!-- jQuery CDN 끝 -->

<script type="text/javascript">
   // 즐겨찾기 버튼 토글 함수
   function toggleFavorite(button, code) {
      // 버튼에 'active' 클래스를 토글
      button.classList.toggle('active');

      // 버튼 상태에 따라 아이콘 변경
      const icon = button.querySelector('.icon');
      var addFlag = "";
      var removeFlag = "";
      if (button.classList.contains('active')) {
         if (confirm("즐겨찾기 취소 하시겠습니까?")) {
            $.ajax({
               url : 'userRestAreaBookmarkListProcess.jsp', // 즐겨찾기 추가 요청 URL
               method : 'POST',
               data : {
                  restAreaCode : code,
                  addFlag : false,
                  removeFlag : true
               },
               dataType : "JSON",
               success : function(jsonObj) {
                  if (jsonObj.resultFlag) {
                     button.classList.toggle('active');
                     icon.textContent = '♡'; // 즐겨찾기 제거 시
                  }// end if
               },
               error : function(xhr) {
                  alert("오류가 발생했습니다. 다시 시도해주세요.1234");
                  alert("error code : " + xhr.status + ", msg : "
                        + xhr.statusText);
                  console.log(xhr.status);
                  return;
               }
            });// ajax
         }// end if / confirm 즐겨찾기 취소 하시겠습니까?
      } else {
         if (confirm("즐겨찾기 하시겠습니까?")) {
            $.ajax({
               url : 'userRestAreaBookmarkListProcess.jsp', // 즐겨찾기 추가 요청 URL
               method : 'POST',
               data : {
                  restAreaCode : code,
                  addFlag : true,
                  removeFlag : false
               },
               dataType : "JSON",
               success : function(jsonObj) {
                  if (jsonObj.resultFlag) {
                     button.classList.add('active');
                     icon.textContent = '♥'; // 즐겨찾기 추가
                  }// end if
               },
               error : function(xhr) {
                  alert("오류가 발생했습니다. 다시 시도해주세요.1234");
                  alert("error code : " + xhr.status + ", msg : "
                        + xhr.statusText);
                  console.log(xhr.status);
                  return;
               }
            });// ajax
         }// end if
      }// end else

   }// toggleFavorite
   
   function searchAsk() {
	$("#restAreaSearchFrm").submit();
}
</script>

</head>

<body>
   <!-- Top -->
   <header>
      <c:if test="${ empty sessionScope.id }">
         <jsp:include page="../fragments/header_login.jsp" />
      </c:if>

      <c:if test="${ not empty sessionScope.id }">
         <jsp:include page="../fragments/header_logout.jsp" />
      </c:if>
   </header>
   <!--//Top-->

   <!--SubContent-->
   <!-- 중간 파란색 바 경로 여기 수정하시면 됩니다. -->
   <main>
      <div class="topVis login">
         <!-- inline style 속성 삭제하면 기존 이미지 나옵니다 -->
         <div class="inner">
            <p>고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브</p>
            <div class="location">
               <ul>
                  <li>메인</li>
                  <li>마이페이지</li>
                  <!-- 중간 파란색 바 위치 -->
                  <li>휴게소 즐겨찾기 목록</li>
               </ul>
            </div>
         </div>
      </div>
      <section class="inner">
         <!--LEFT시작-->


         <!-- 사이드바 여기 수정하시면 됩니다! -->
         <aside>
            <h2 id="leftTitle">마이 페이지</h2>
            <ul id="leftMenu">
               <li class="" id="MU00016"><a
                  href="${CommonURL}/mypage/myPage_myInfo.jsp"
                  title="내정보 페이지로 이동">내정보</a></li>
               <li class="" id="MU00018"><a
                  href="${CommonURL}/mypage/userAskList.jsp"
                  title="문의내역 페이지로 이동">문의내역</a></li>
               <li class="" id="MU00019"><a
                  href="${CommonURL}/mypage/userAskAdd.jsp"
                  title="문의사항 작성 페이지로 이동">문의사항 작성</a></li>
               <li class="" id="MU00020"><a
                  href="${CommonURL}/mypage/userReview.jsp"
                  title="작성리뷰 페이지로 이동">작성리뷰</a></li>
               <li class="on" id="MU00021"><a
                  href="${CommonURL}/mypage/userRestAreaBookmarkList.jsp"
                  title="휴게소 즐겨찾기 목록 페이지로 이동">휴게소 즐겨찾기 목록</a></li>
            </ul>
         </aside>
         <script>
            /* 원본 사이트에서는 왼쪽 사이드바가 script로 구현됨 */
         </script>

         <!--//LEFT-->

         <!--본문시작-->
         <!-- 여기 내용 편집하시면 됩니다!! -->
         <div id="contents" class="cont">
            <h3 style="color: #333">휴게소 즐겨찾기 목록</h3>
            <div>
            <form action="userRestAreaBookmarkList.jsp" id="restAreaSearchFrm">
                  <fieldset class="searchBox">
                     <select title="검색어 분류 " name="field" id="field"
                        style="height: 30px;">
                        <option value="1">휴게소명</option>
                        <option value="2">노선</option>
                     </select> <input type="text" name="keyword" id="keyword"
                        placeholder="검색어를 입력해주세요.">
                     <button type="button" onClick="searchAsk()">검색하기</button>
                  </fieldset>
               </form>
            </div>
            <jsp:useBean id="rarDTO" class="kr.co.sist.user.restarea.RestAreaRangeDTO"
               scope="page" />
   <jsp:setProperty property="*" name="rarDTO" />

            <div class="rest_wrap2 mb30">
               <h4 class="list_rest">편의시설 구분</h4>
               <ul class="convi_iconA">
                  <li class="sleep2">수면실</li>
                  <li class="shower2">샤워실</li>
                  <li class="rest2">쉼터</li>
                  <li class="nursing2">수유실</li>
                  <li class="phar2">약국</li>
                  <li class="espe2">농산물판매장</li>
               </ul>
            </div>

            <h4 class="list_typeA mg_n"></h4>

            <div class="manage_list mt-30">

               <div class="usefee_car">
                  <div class="layer_popup">
                     <div class="pop_car layer layer_league">
                        <div class="car_head">
                           <!-- <h1 class="stit">ex-화물차라운지란?</h1> -->
                        </div>
                        <div class="car_con"></div>
                     </div>
                  </div>
               </div>


               <!-- <table onclick="deleteItemFocus()"> -->
               <table>
                  <caption>휴게소 편의시설 안내 리스트</caption>
                  <colgroup>
                     <col style="">
                     <col style="width: 4%">
                     <col style="width: 14%">
                     <col style="width: 14%">
                     <col style="width: 22%">
                     <col style="width: 7%">
                     <col style="width: 9%">
                     <col style="width: 9%">
                  </colgroup>
                  <thead>
                     <tr>
                        <th colspan="2" scope="col">휴게소명</th>
                        <th scope="col">노선</th>
                        <th scope="col">전화번호</th>
                        <th scope="col">편의시설</th>
                        <th scope="col">세차장</th>
                        <th scope="col">경정비소</th>
                        <th scope="col">바로가기</th>
                     </tr>
                  </thead>
                  <tbody>
                     <%
                     String id = null;
                     id = (String) session.getAttribute("id");

                     RestAreaService ras = new RestAreaService();
                     BookmarkRestAreaService braService = new BookmarkRestAreaService();
                     
                     List<RestAreaDTO> list = null;
                     if (rarDTO.getKeyword() != null && !rarDTO.getKeyword().isEmpty()) {
                        list = ras.searchAllRestArea(rarDTO);// 전체 휴게소 리스트
                     } else{
                        list = ras.searchAllRestArea(new RestAreaRangeDTO());// 전체 휴게소 리스트
                     }// else
                        
                     List<Integer> BookmarkRestAreaCodeList = null;
                     if (id != null) {
                        BookmarkRestAreaCodeList = ras.searchBookMarkRestArea(id);
                     } // end if

                     for (RestAreaDTO raDTO : list) {
                        if (BookmarkRestAreaCodeList != null && BookmarkRestAreaCodeList.contains(raDTO.getRestAreaCode())) {
                     %>
                     <tr>
                        <th scope="row"><a
                           href="${CommonURL }/restarea/detail_rest.jsp?rest_area_code=<%=raDTO.getRestAreaCode()%>">
                              <%=raDTO.getRestAreaName()%></a></th>
                        <td>
                           <!-- 즐겨찾기 버튼 (♥) -->
                           <button class="favorite-btn" onclick="toggleFavorite(this,<%=raDTO.getRestAreaCode()%>);">
                              <span class="icon">♥
                              </span>
                           </button>
                        </td>
                        <td><%=raDTO.getLine()%></td>
                        <td class="cen"><%=raDTO.getTel()%></td>
                        <td class="convenient" valign="top">
                           <ul>
                              <%
                              if (raDTO.getSleepingRoom().equals("Y")) {
                              %>
                              <li class="sleep2">수면실</li>
                              <%
                              } // end if
                              %>
                              <%
                              if (raDTO.getShowerRoom().equals("Y")) {
                              %>
                              <li class="shower2">샤워실</li>
                              <%
                              } // end if
                              %>
                              <%
                              if (raDTO.getRestHub().equals("Y")) {
                              %>
                              <li class="rest2">쉼터</li>
                              <%
                              } // end if
                              %>
                              <%
                              if (raDTO.getNursingRoom().equals("Y")) {
                              %>
                              <li class="nursing2">수유실</li>
                              <%
                              } // end if
                              %>
                              <%
                              if (raDTO.getPharmacy().equals("Y")) {
                              %>
                              <li class="phar2">약국</li>
                              <%
                              } // end if
                              %>
                              <%
                              if (raDTO.getAgricultureMarket().equals("Y")) {
                              %>
                              <li class="espe2">농산물판매장</li>
                              <%
                              } // end if
                              %>
                           </ul>
                        </td>
                        <td class="cen"><%=raDTO.getCarWash()%></td>
                        <td class="cen"><%=raDTO.getCarRepair()%></td>
                        <td class="cen"><a
                           href="${CommonURL }/restarea/detail_rest.jsp?rest_area_code=<%=raDTO.getRestAreaCode()%>"
                           class="go-link"> <svg xmlns="http://www.w3.org/2000/svg"
                                 width="24" height="24" fill="none" stroke="#555"
                                 stroke-width="2" stroke-linecap="round"
                                 stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr>
                     <%
                        }// end if
                     }// end for
                     %>
                     <!-- <tr>
                        <th scope="row"><a
                           href="${CommonURL}/restarea/detail_rest.jsp">
                              강릉(강릉)</a></th>
                        <td>
                           즐겨찾기 버튼 (♥)
                           <button class="favorite-btn" onclick="toggleFavorite(this);">
                              <span class="icon">♥</span>
                           </button>
                        </td>
                        <td>인천기점 231</td>
                        <td class="cen">033-648-8850</td>
                        <td class="convenient" valign="top">
                           <ul>
                              <li class="nursing2">수유실</li>
                              <li class="rest2">쉼터</li>
                           </ul>
                        </td>
                        <td class="cen">X</td>
                        <td class="cen">X</td>
                        <td class="cen"><a href="#void" class="go-link"> <svg
                                 xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                 fill="none" stroke="#555" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr>

                     <tr>
                        <th scope="row"><a
                           href="${CommonURL}/restarea/detail_rest.jsp">
                              강릉(인천) </a></th>
                        <td>
                           즐겨찾기 버튼 (♥)
                           <button class="favorite-btn" onclick="toggleFavorite(this);">
                              <span class="icon">♥</span>
                           </button>
                        </td>
                        <td>인천기점 231</td>
                        <td class="cen">033-647-9970</td>
                        <td class="convenient" valign="top">
                           <ul>
                              <li class="sleep2">수면실</li>
                              <li class="shower2">샤워실</li>
                              <li class="rest2">쉼터</li>
                              <li class="nursing2">수유실</li>
                              <li class="phar2">약국</li>
                              <li class="espe2">농산물판매장</li>
                           </ul>
                        </td>
                        <td class="cen">X</td>
                        <td class="cen">X</td>
                        <td class="cen"><a href="#void" class="go-link"> <svg
                                 xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                 fill="none" stroke="#555" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr>
                     <tr>
                        <th scope="row"><a
                           href="${CommonURL}/restarea/detail_rest.jsp">
                              강릉(인천) </a></th>
                        <td>
                           즐겨찾기 버튼 (♥)
                           <button class="favorite-btn" onclick="toggleFavorite(this);">
                              <span class="icon">♥</span>
                           </button>
                        </td>
                        <td>인천기점 231</td>
                        <td class="cen">033-647-9970</td>
                        <td class="convenient" valign="top">
                           <ul>
                              <li class="nursing2">수유실</li>
                              <li class="espe2">농산물판매장</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                           </ul>
                        </td>
                        <td class="cen">X</td>
                        <td class="cen">X</td>
                        <td class="cen"><a href="#void" class="go-link"> <svg
                                 xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                 fill="none" stroke="#555" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr>
                     <tr>
                        <th scope="row"><a
                           href="${CommonURL}/restarea/detail_rest.jsp">
                              강릉(인천) </a></th>
                        <td>
                           즐겨찾기 버튼 (♥)
                           <button class="favorite-btn" onclick="toggleFavorite(this);">
                              <span class="icon">♥</span>
                           </button>
                        </td>
                        <td>인천기점 231</td>
                        <td class="cen">033-647-9970</td>
                        <td class="convenient" valign="top">
                           <ul>
                              <li class="nursing2">수유실</li>
                              <li class="espe2">농산물판매장</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                           </ul>
                        </td>
                        <td class="cen">X</td>
                        <td class="cen">X</td>
                        <td class="cen"><a href="#void" class="go-link"> <svg
                                 xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                 fill="none" stroke="#555" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr>
                     <tr>
                        <th scope="row"><a
                           href="${CommonURL}/restarea/detail_rest.jsp">
                              강릉(인천) </a></th>
                        <td>
                           즐겨찾기 버튼 (♥)
                           <button class="favorite-btn" onclick="toggleFavorite(this);">
                              <span class="icon">♥</span>
                           </button>
                        </td>
                        <td>인천기점 231</td>
                        <td class="cen">033-647-9970</td>
                        <td class="convenient" valign="top">
                           <ul>
                              <li class="nursing2">수유실</li>
                              <li class="espe2">농산물판매장</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                           </ul>
                        </td>
                        <td class="cen">X</td>
                        <td class="cen">X</td>
                        <td class="cen"><a href="#void" class="go-link"> <svg
                                 xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                 fill="none" stroke="#555" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr>
                     <tr>
                        <th scope="row"><a
                           href="${CommonURL}/restarea/detail_rest.jsp">
                              강릉(인천) </a></th>
                        <td>
                           즐겨찾기 버튼 (♥)
                           <button class="favorite-btn" onclick="toggleFavorite(this);">
                              <span class="icon">♥</span>
                           </button>
                        </td>
                        <td>인천기점 231</td>
                        <td class="cen">033-647-9970</td>
                        <td class="convenient" valign="top">
                           <ul>
                              <li class="nursing2">수유실</li>
                              <li class="espe2">농산물판매장</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                              <li class="rest2">쉼터</li>
                           </ul>
                        </td>
                        <td class="cen">X</td>
                        <td class="cen">X</td>
                        <td class="cen"><a href="#void" class="go-link"> <svg
                                 xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                 fill="none" stroke="#555" stroke-width="2"
                                 stroke-linecap="round" stroke-linejoin="round">
  <path d="M10 13a5 5 0 0 1 0-7l2-2a5 5 0 1 1 7 7l-1 1" />
  <path d="M14 11a5 5 0 0 1 0 7l-2 2a5 5 0 1 1-7-7l1-1" />
</svg></td>
                     </tr> -->

                  </tbody>
               </table>
            </div>

         </div>
      </section>
   </main>
   <!--//SubContent-->

   <!--Footer-->

   <footer>
      <jsp:include page="../fragments/footer.jsp" />
   </footer>

   <!--//Footer-->


</body>
<style>
/* 테이블 자동 크기 조절 */
table {
   width: auto; /* 테이블 전체 폭을 콘텐츠에 맞춤 */
   table-layout: auto; /* 열 너비를 내용에 맞게 자동 조절 */
   max-width: 100%; /* 화면을 벗어나지 않도록 최대 폭 제한 */
   border-collapse: collapse; /* 테두리 겹침 제거 */
}

table th, table td {
   padding: 8px 12px; /* 셀 안쪽 여백 */
   text-align: left; /* 내용 왼쪽 정렬 */
   vertical-align: top; /* 세로 정렬 위쪽 */
}

/* 필요시 컨테이너에 스크롤 추가 */
#contents {
   overflow-x: auto; /* 표가 너무 넓으면 가로 스크롤 생성 */
}

.convi_iconA {
   display: flex; /* 가로 한 줄 배치 */
   flex-wrap: wrap; /* 화면이 좁으면 다음 줄로 넘기기 */
   gap: 10px; /* 아이콘 사이 간격 */
   list-style: none; /* 기본 점 제거 */
   padding: 0;
   margin: 0;
}
/* 편의시설 아이콘 영역 공통 정리 */
.convi_iconA li, .convenient ul li {
   display: inline-flex; /* 아이콘 + 텍스트 나란히 */
   align-items: center; /* 세로 가운데 정렬 */
   gap: 6px; /* 아이콘과 글자 사이 거리 */
   padding-left: 28px; /* 아이콘 넓이만큼 왼쪽 공간 확보 */
   height: 24px; /* 아이콘 크기만큼 높이 확보 */
   background-size: 20px 20px; /* 아이콘 크기 통일 */
   background-position: left center; /* 아이콘 왼쪽, 텍스트 중앙 */
   background-repeat: no-repeat;
   line-height: 24px; /* 텍스트가 아이콘과 겹치지 않게 */
}

/* td 안의 아이콘 리스트 여백 보정 */
.convenient ul {
   padding: 0;
   margin: 0;
   list-style: none;
}

.convenient ul li {
   margin-bottom: 4px;
}
</style>
</html>