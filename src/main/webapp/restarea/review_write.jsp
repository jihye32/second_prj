<%@page import="kr.co.sist.user.review.ReviewManageService"%>
<%@page import="kr.co.sist.user.review.ReviewDTO"%>
<%@page import="kr.co.sist.user.restarea.RestareaDetailService"%>
<%@page import="kr.co.sist.user.restarea.RestareaDetailDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	<%@ include file="../fragments/siteProperty.jsp"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>


<%
/* =====================================================
   0. 로그인 세션 체크 (★ 추가 – 비로그인 접근 차단)
===================================================== */
String loginId = (String)session.getAttribute("id");
if(loginId == null){
    response.sendRedirect("/2nd_prj_restArea/member/login.jsp");
    return;
}

/* =====================================================
   1. rest_area_code 수신
===================================================== */
int restAreaCode = 0;
try {
    restAreaCode = Integer.parseInt(request.getParameter("rest_area_code"));
} catch(Exception e) {
    restAreaCode = 0;
}

/* =====================================================
   2. 휴게소명 DB 조회
===================================================== */
String currentRestAreaName = "";
if(restAreaCode != 0){
    RestareaDetailDTO ra =
        RestareaDetailService.getInstance().getRestareaDetail(restAreaCode);
    if(ra != null){
        currentRestAreaName = ra.getRest_area_name();
    }
}

/* =====================================================
   3. POST → 리뷰 등록 처리
===================================================== */
if("POST".equalsIgnoreCase(request.getMethod())){

    String saveDir = application.getRealPath("/resource/images/review");
    int size = 1024 * 1024 * 10;

    java.io.File dir = new java.io.File(saveDir);
    if(!dir.exists()) dir.mkdirs();

    com.oreilly.servlet.MultipartRequest mr =
        new com.oreilly.servlet.MultipartRequest(
            request, saveDir, size, "UTF-8"
        );

    int rating = Integer.parseInt(mr.getParameter("rating"));
    String content = mr.getParameter("review_content");
    String fileName = mr.getFilesystemName("review_photo");

    String imgPath = null;
    if(fileName != null){
        imgPath = "/resource/images/review/" + fileName;
    }

    ReviewDTO dto = new ReviewDTO();
    dto.setRest_area_code(restAreaCode);
    dto.setReview_rate(rating);
    dto.setReview_contents(content);
    dto.setUser_id(loginId); // ★ 수정: 로그인 세션 ID 사용
    dto.setReview_img(imgPath);
    dto.setHidden_flag("N");

    ReviewManageService.getInstance().insertReview(dto);

    response.sendRedirect(
    	    "/2nd_prj_restArea/restarea/review_success.jsp?rest_area_code=" + restAreaCode
    	);

    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>리뷰 작성</title>

<!-- 퍼온 css 시작 -->
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_sub.css" />
<link rel="stylesheet" type="text/css"
    href="${CommonURL}/resource/css/a_review_write.css" />
<link rel="shortcut icon" type="image/x-icon"
	href="${CommonURL}/resource/images/favicon.ico" />
<!-- 퍼온 css 끝 -->

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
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

<main>
<div class="topVis tour">
	<div class="inner">
		<p>고속도로 <span>휴게소의</span> <span>모든것</span><br/>쌍용 휴게소 허브</p>
		<div class="location">
			<ul>
				<li>메인</li>
				<li>휴게소 상세</li>
				<li>리뷰 작성</li>
			</ul>
		</div>
	</div>
</div>

<section class="inner">
<div class="review-write-wrap">

<div class="review-write-header">
	<h3 class="pageTitleH3"><%= currentRestAreaName %> 리뷰 작성</h3>
	고객님의 소중한 의견을 들려주세요. 빠른 개선을 통해 보다 나은 서비스로 보답하겠습니다.
</div>

<form id="reviewForm"
      action="review_write.jsp?rest_area_code=<%=restAreaCode%>"
      method="post"
      enctype="multipart/form-data">


<input type="hidden" name="rest_area_code" value="<%=restAreaCode%>">

<table class="review-form-table">
<tbody>

<tr>
	<th class="field-label">휴게소명</th>
	<td>
		<span class="highlight-value"><%= currentRestAreaName %></span>
	</td>
</tr>

<tr>
	<th class="highlight-label">별점 평가</th>
	<td>
		<div class="rating-stars" id="ratingStars">
			<span data-value="1">★</span>
			<span data-value="2">★</span>
			<span data-value="3">★</span>
			<span data-value="4">★</span>
			<span data-value="5">★</span>
		</div>
		<input type="hidden" name="rating" id="hiddenRatingInput" value="4">
	</td>
</tr>

<tr>
	<th class="field-label">내용</th>
	<td>
	<textarea class="content-textarea"
          name="review_content"
          id="reviewContent"
          maxlength="600"
          placeholder="내용을 입력하세요. (최대 600자)"></textarea>

  
        
	</td>
</tr>


<tr>
	<th class="field-label">사진 업로드</th>
	<td>
		<div class="photo-upload-wrap">
			<div class="photo-preview">
				<img id="previewImage" src="" alt="미리보기" style="display:none;">
			</div>
			<div class="upload-controls">
				<label for="fileUpload" class="upload-button">사진 업로드</label>
				<input type="file" id="fileUpload" name="review_photo"
				       accept="image/jpeg,image/png,image/jpg">
				<div class="file-name-display" id="fileNameDisplay">
					파일을 선택해주세요.
				</div>
				<div class="upload-info">
					※ 이미지만 업로드할 수 있으며, 용량은 최대 10MB로 제한합니다.
				</div>
			</div>
		</div>
	</td>
</tr>

</tbody>
</table>

<div class="submit-area">
	<button type="submit" class="submit-button">등록</button>
</div>

</form>
</div>
</section>
</main>

<footer>
	<jsp:include page="../fragments/footer.jsp" />
</footer>

<script>
$(document).ready(function() {

    /* =======================
       1. 별점 표시 처리
       ======================= */
	const $hiddenRating = $('#hiddenRatingInput');
	const $stars = $('#ratingStars span');
	let currentRating = parseInt($hiddenRating.val()) || 4;

	function updateStarDisplay(rating) {
		$stars.each(function(index) {
			$(this).css('color', index < rating ? 'gold' : '#ccc');
		});
	}

	updateStarDisplay(currentRating);

	$stars.on('mouseover', function() {
		updateStarDisplay($(this).data('value'));
	});

	$stars.on('click', function() {
		currentRating = $(this).data('value');
		$hiddenRating.val(currentRating);
		updateStarDisplay(currentRating);
	});

	$stars.on('mouseout', function() {
		updateStarDisplay(currentRating);
	});

    /* =======================
       2. 사진 업로드 미리보기
       ======================= */
	$('#fileUpload').on('change', function(e) {
		const file = e.target.files[0];
		const $preview = $('#previewImage');
		const $fileNameDisplay = $('#fileNameDisplay');

		if(file){
			$fileNameDisplay.text(file.name);
			$preview.attr('src', URL.createObjectURL(file)).show();
		}else{
			$fileNameDisplay.text('파일을 선택해주세요.');
			$preview.hide();
		}
	});

    /* =======================
       3. 리뷰 글자수 / 유효성 검사
          - 1글자 이상 600자 이하
          - 공백만 입력 시 alert
       ======================= */
    const limit = 600;
    const $reviewContent = $('#reviewContent');

    // 폼 submit 시 최종 검증
    $('#reviewForm').on('submit', function(){

        const content = $reviewContent.val();
        const trimmed = content.trim();

        // null 또는 공백
        if(trimmed.length === 0){
            alert("리뷰는 공백으로 작성 할 수 없습니다.");
            return false; // 전송 중단
        }

        // 1글자 미만 (사실 위에서 걸리지만 명시적으로 한 번 더)
        if(trimmed.length < 1){
            alert("최소 1자 이상 입력해주세요.");
            return false;
        }

        // 600자 초과
        if(trimmed.length > limit){
            alert("리뷰는 최대 " + limit + "자까지 입력 가능합니다.");
            return false;
        }

        // 통과 시 submit 허용
        return true;
    });

});
</script>

</body>
</html>
