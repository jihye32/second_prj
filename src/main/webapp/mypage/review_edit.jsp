<%@page import="kr.co.sist.user.review.ReviewDTO"%>
<%@page import="kr.co.sist.user.review.ReviewManageService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%@page import="com.oreilly.servlet.multipart.DefaultFileRenamePolicy"%>
<%@ include file="../fragments/siteProperty.jsp"%>



<%
    request.setCharacterEncoding("UTF-8");

    String ctx = request.getContextPath();   // 웹경로 기본

    /* =====================================================
       로그인 세션 체크 (★ 수정: 하드코딩 제거)
    ===================================================== */
    String loginId = (String)session.getAttribute("id");
    if(loginId == null){
        response.sendRedirect("/2nd_prj_restArea/member/login.jsp");
        return;
    }

    /* GET 또는 POST review_num */
    String strNum = request.getParameter("review_num");
    int reviewNum = (strNum != null)? Integer.parseInt(strNum) : 0;

    ReviewManageService service = ReviewManageService.getInstance();

    /* ------------------------------------------------------------------ */
    /* POST (Multipart)                                                   */
    /* ------------------------------------------------------------------ */
    if ("POST".equalsIgnoreCase(request.getMethod())) {

        String saveDir = application.getRealPath("/resource/images/review");
        int size = 1024 * 1024 * 10; // 10MB
        
        java.io.File f = new java.io.File(saveDir);
        if(!f.exists()){
            f.mkdirs();
        }

        MultipartRequest mr = new MultipartRequest(
            request,
            saveDir,
            size,
            "UTF-8",
            new DefaultFileRenamePolicy()
        );

        String act = mr.getParameter("act");

        /* ------------------ 수정 ------------------ */
        if("modify".equals(act)) {

            int restCode = Integer.parseInt(mr.getParameter("rest_area_code"));
            int rating = Integer.parseInt(mr.getParameter("rating"));
            String content = mr.getParameter("content");

            String newImg = mr.getFilesystemName("review_img");  // 새 이미지
            ReviewDTO origin = service.selectReview(reviewNum);

            // 기존 이미지 경로 유지
            String finalImgPath = origin.getReview_img();

            if(newImg != null){
                // ★ DB에는 contextPath 없이 저장
                finalImgPath = "/resource/images/review/" + newImg;
            }

            ReviewDTO dto = new ReviewDTO();
            dto.setReview_num(reviewNum);
            dto.setRest_area_code(restCode);
            dto.setReview_rate(rating);
            dto.setReview_contents(content);
            dto.setReview_img(finalImgPath);

            service.updateReview(dto);

            response.sendRedirect(
            	    "review_edit_success.jsp?rest_area_code=" + restCode
            	);

            return;
        }

        /* ------------------ 삭제 ------------------ */
        if("delete".equals(act)) {
            service.deleteReview(reviewNum);
            response.sendRedirect("userReview.jsp");
            return;
        }
    }

    /* ------------------------------------------------------------------ */
    /* GET 조회                                                           */
    /* ------------------------------------------------------------------ */
    ReviewDTO dto = service.selectReview(reviewNum);
    if(dto == null){
        out.println("없는 리뷰");
        return;
    }

    /* =====================================================
       ★ 본인 리뷰 여부 검증 (추가 로직 아님, 보안 필수)
       → UI/디자인 영향 없음
    ===================================================== */
    if(!loginId.equals(dto.getUser_id())){
        response.sendRedirect("myPage.jsp");
        return;
    }

    String restAreaName = dto.getRest_area_name();
    int rating = dto.getReview_rate();
    String content = dto.getReview_contents();
    String photoPath = dto.getReview_img();        // DB 저장 경로
    String photoName = (photoPath != null)? photoPath.substring(photoPath.lastIndexOf("/")+1) : "";
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%= restAreaName %> 리뷰 수정</title>

<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_sub.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_review_edit.css" />

<link rel="shortcut icon" type="image/x-icon"
    href="${CommonURL}/resource/images/favicon.ico" />

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>


<script>
$(document).ready(function () {
    const $stars = $('#ratingStars span');
    let currentRating = $('#ratingStars').data('initial-rating');

    function updateStars(r){
        $stars.each(function(i){
            $(this).css('color', i < r ? 'gold' : '#ccc');
        });
    }
    updateStars(currentRating);

    $stars.on('mouseover', function(){
        updateStars($(this).data('value'));
    }).on('mouseout', function(){
        updateStars(currentRating);
    }).on('click', function(){
        currentRating = $(this).data('value');
        $('#hiddenRatingInput').val(currentRating);
    });

    $('#fileUpload').on('change', function(e){
        const file = e.target.files[0];
        if(file){
            $('#fileNameDisplay').text(file.name);
            $('#previewImage').attr('src', URL.createObjectURL(file)).show();
        }
    });
});

$(document).ready(function () {

    const $reviewContent = $("textarea[name='content']");
    const limit = 600;

    $("form").on("submit", function(e){

        const act = $("#act").val();

        if(act === "delete"){
            return true;
        }

        if(act === "modify"){

            const content = $reviewContent.val();
            const trimmed = content.trim();

            if(trimmed.length === 0){
                alert("리뷰는 공백으로 수정할 수 없습니다.");
                e.preventDefault();
                return false;
            }

            if(trimmed.length > limit){
                alert("리뷰는 최대 "+limit+"자까지 입력 가능합니다.");
                e.preventDefault();
                return false;
            }

        }

        return true;
    });

});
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
            <p>고속도로 <span>휴게소의</span> <span>모든것</span><br />쌍용 휴게소 허브</p>
            <div class="location">
                <ul>
                    <li>메인</li>
                    <li>마이페이지</li>
                    <li>리뷰 수정</li>
                </ul>
            </div>
        </div>
    </div>

    <section class="inner">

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
					<li class="on" id="MU00020"><a
						href="${CommonURL}/mypage/userReview.jsp"
						title="작성리뷰 페이지로 이동">작성리뷰</a></li>
					<li class="" id="MU00021"><a
						href="${CommonURL}/mypage/userRestAreaBookmarkList.jsp"
						title="휴게소 즐겨찾기 목록 페이지로 이동">휴게소 즐겨찾기 목록</a></li>
				</ul>
			</aside>

        <div class="review-write-wrap">

            <div class="review-write-header">
                <h3 class="pageTitleH3"><%= restAreaName %> 리뷰 수정</h3>
                고객님의 소중한 의견을 들려주세요.
            </div>

            <form method="post" enctype="multipart/form-data"
                  action="review_edit.jsp?review_num=<%=reviewNum%>">

                <input type="hidden" name="act" id="act">
                <input type="hidden" name="review_num" value="<%=reviewNum%>">
                <input type="hidden" name="rest_area_code" value="<%=dto.getRest_area_code()%>">
                <input type="hidden" name="rating" id="hiddenRatingInput" value="<%=rating%>">

                <table class="review-form-table">
                    <tbody>

                        <tr>
                            <th>휴게소명</th>
                            <td><span class="highlight-value"><%= restAreaName %></span></td>
                        </tr>

                        <tr>
                            <th>별점 평가</th>
                            <td>
                                <div class="rating-stars" id="ratingStars" data-initial-rating="<%= rating %>">
                                    <span data-value="1">★</span>
                                    <span data-value="2">★</span>
                                    <span data-value="3">★</span>
                                    <span data-value="4">★</span>
                                    <span data-value="5">★</span>
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <th>내용</th>
                            <td>
                                <textarea class="content-textarea" name="content"><%= content %></textarea>
                            </td>
                        </tr>

                        <tr>
                            <th>사진 업로드</th>
                            <td>
                                <div class="photo-upload-wrap">

                                    <div class="photo-preview">
                                        <% if(photoPath != null){ %>
                                            <img id="previewImage"
                                                 src="<%= request.getContextPath() + photoPath %>"
                                                 style="display:block;">
                                        <% } else { %>
                                            <img id="previewImage" src="" style="display:none;">
                                        <% } %>
                                    </div>

                                    <div class="upload-controls">
                                        <label for="fileUpload" class="upload-button">사진 업로드</label>
                                        <input type="file" id="fileUpload" name="review_img" accept="image/*">
                                        <div id="fileNameDisplay"><%= photoName %></div>
                                    </div>

                                </div>
                            </td>
                        </tr>

                    </tbody>
                </table>

                <div style="text-align:center; margin-top:40px;">
                    <button type="submit" class="submit-button"
                        onclick="document.getElementById('act').value='modify'">
                        수정
                    </button>

                    <button type="submit" class="delete-button"
                        onclick="return confirm('정말 삭제하시겠습니까?') ? document.getElementById('act').value='delete' : false;">
                        삭제
                    </button>
                </div>

            </form>
        </div>

    </section>
</main>

<footer>
    <jsp:include page="../fragments/footer.jsp"/>
</footer>

</body>
</html>
