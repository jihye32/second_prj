<%@page import="kr.co.sist.user.review.ReviewDTO"%>
<%@page import="kr.co.sist.user.review.ReviewManageService"%>
<%@page import="kr.co.sist.user.restarea.RestareaDetailDTO"%>
<%@page import="kr.co.sist.user.restarea.RestareaDetailService"%>
<%@page import="kr.co.sist.user.restarea.ExtraFacilitiesDTO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ include file="../fragments/siteProperty.jsp"%>



<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.util.HashMap"%>
<%@ page import="java.util.ArrayList"%>
<%@ page import="java.sql.SQLException"%>
<%@ page import="java.lang.Math"%>

<%-- 현재 파일명: detail_rest.jsp --%>


<%!/**
		 * ExtraFacilitiesDTO 리스트를 받아 HTML <li> 목록으로 렌더링하는 함수.
		 * @param list 출력할 시설 DTO 리스트
		 * @param notFoundMessage 데이터가 없을 때 출력할 메시지
		 * @return 렌더링된 HTML 문자열
		 */

	private String renderFacilitiesList(List<ExtraFacilitiesDTO> list, String notFoundMessage, String contextPath) {
		StringBuilder html = new StringBuilder();

		if (list != null && !list.isEmpty()) {
			for (ExtraFacilitiesDTO facility : list) {
				html.append("<li>");
				html.append("<p class=\"img\">");

				// 이미지 경로와 alt 속성에 DTO 데이터 사용
				String img = facility.getFacility_img();
				String imgSrc = contextPath + "/resource/images/fac_1/basic1.png"; // 기본 이미지

				if (img != null && !img.isEmpty()) {
					if (img.startsWith("/")) {
						imgSrc = contextPath + img;
					} else {
						imgSrc = contextPath + "/" + img;
					}
				}

				html.append("<img src=\"").append(imgSrc).append("\" alt=\"").append(facility.getFacility_name())
						.append("\" class=\"img\" onerror=\"this.src='../resource/images/review/no_image.png';\" />");

				html.append("</p>");
				html.append("<dl>");
				// 시설 이름 (dt)
				html.append("<dt>").append(facility.getFacility_name()).append("</dt>");
				// 시설 설명 (dd)
				html.append("<dd>").append(facility.getFacility_phrase()).append("</dd>");
				html.append("</dl>");
				html.append("</li>");
			}
		} else {
			html.append("<li><p>").append(notFoundMessage).append("</p></li>");
		}

		return html.toString();
	}%>

<%
// =======================================================================
// 1. 요청 파라미터 처리 및 기본 데이터 설정
// =======================================================================

String codeStr = request.getParameter("rest_area_code");
int rest_area_code = 1004;
if (codeStr != null && !codeStr.isEmpty()) {
	try {
		rest_area_code = Integer.parseInt(codeStr);
	} catch (NumberFormatException e) {
		e.printStackTrace();
	}
}
String sort = request.getParameter("sort");
if (sort == null || sort.isEmpty()) {
	sort = "new"; // 기본 최신순
}

RestareaDetailService service = RestareaDetailService.getInstance();

RestareaDetailDTO restareaDetail = null;
List<ExtraFacilitiesDTO> lookPlaces = null;
List<ExtraFacilitiesDTO> foodPlaces = null;
List<ExtraFacilitiesDTO> conveniencePlaces = null;
Map<String, List<RestareaDetailDTO>> restareaMap = new HashMap<>();

String lookPlacesHtml = "";
String foodPlacesHtml = "";
String conveniencePlacesHtml = "";

try {
	restareaDetail = service.getRestareaDetail(rest_area_code);

	lookPlaces = service.getLookPlace(rest_area_code);
	foodPlaces = service.getFoodPlace(rest_area_code);
	conveniencePlaces = service.getConveniencePlace(rest_area_code);

	lookPlacesHtml = renderFacilitiesList(lookPlaces, "볼거리 시설 정보가 없습니다.", request.getContextPath());

	foodPlacesHtml = renderFacilitiesList(foodPlaces, "먹거리 시설 정보가 없습니다.", request.getContextPath());

	conveniencePlacesHtml = renderFacilitiesList(conveniencePlaces, "편의시설 정보가 없습니다.", request.getContextPath());

	// =======================================================================
	// 2. 사이드바 휴게소 목록 조회 및 그룹화
	// =======================================================================
	List<RestareaDetailDTO> allRestareas = service.getAllRestareas();

	for (RestareaDetailDTO dto : allRestareas) {
		String line = dto.getLine();
		if (line == null || line.isEmpty()) {
	line = "기타 노선";
		}
		restareaMap.computeIfAbsent(line, k -> new ArrayList<>()).add(dto);
	}

} catch (SQLException e) {
	e.printStackTrace();
	restareaDetail = null;
}

pageContext.setAttribute("restareaMap", restareaMap);
pageContext.setAttribute("currentRestAreaCode", rest_area_code);

if (restareaDetail == null) {
	// 필요시 에러 처리
}

// =======================================================================
// 3. DB 기반 리뷰 페이징 데이터
// =======================================================================

int curPage = 1;
String pageParam = request.getParameter("page");
if (pageParam != null && !pageParam.isEmpty()) {
	try {
		curPage = Integer.parseInt(pageParam);
	} catch (Exception e) {
		curPage = 1;
	}
}

int pageSize = 5; // 한 페이지당 리뷰 수
int startRow = (curPage - 1) * pageSize + 1;
int endRow = curPage * pageSize;

ReviewManageService reviewService = ReviewManageService.getInstance();

// 총 리뷰 개수
int reviewTotalCount = reviewService.selectReviewCount(rest_area_code);

// 페이징된 리뷰 목록
List<ReviewDTO> reviewList = reviewService.selectPagedReviewList(rest_area_code, startRow, endRow, sort);

// 총 페이지 수
int totalPage = (int) Math.ceil(reviewTotalCount / (double) pageSize);

// 평균 별점 (전체 리뷰 기준)
// 평균 별점 (해당 휴게소 전체 리뷰 기준, 페이지네이션 무관)
double averageRating = reviewService.selectAverageRating(rest_area_code);

String reviewWriteUrl = "/2nd_prj_restArea/restarea/review_write.jsp?rest_area_code=" + rest_area_code;

int satisfiedCount = reviewService.getSatisfiedReviewCount(rest_area_code);

int satisfiedPercent = 0;
if (reviewTotalCount > 0) {
	satisfiedPercent = (satisfiedCount * 100) / reviewTotalCount; // 소수점 자동 버림
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset=UTF-8>
<title>휴게소 상세: <%=restareaDetail != null ? restareaDetail.getRest_area_name() : "정보 없음"%></title>

<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_base.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_common.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_sub.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/a_detail_rest.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/b_common.css">
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/b_sub.css" />
<link rel="stylesheet" type="text/css"
	href="${CommonURL}/resource/css/b_reaction.css" />

<link rel="shortcut icon" type="image/x-icon"
	href="${CommonURL}/resource/images/favicon.ico" />

<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script>
function changeSort(sort){
    location.href =
        "detail_rest.jsp?rest_area_code=<%=rest_area_code%>&sort=" + sort;
}
</script>

<style type="text/css">
/* ---------------------------------------------------- */
/* 첫 번째 코드의 CSS 스타일로 복원 */
/* ---------------------------------------------------- */

/* + / - 아이콘 오른쪽 정렬 */
.accordion-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	cursor: pointer;
}

.accordion-header .toggle-icon {
	font-size: 18px;
	font-weight: bold;
	transition: 0.25s ease;
}

/* 콘텐츠 숨김 기본값 */
.accordion-content {
	display: none;
}
/* 현재 페이지 on 상태에 대한 스타일은 외부 CSS에 의존합니다. */
</style>
<script type="text/javascript"
	src="//dapi.kakao.com/v2/maps/sdk.js?appkey=bba04df0a7402efee03bcf3e651e7aa2	"></script>
<script type="text/javascript">
window.onload=function(){
    
        
        // 첫 번째 코드의 아코디언 동작 방식 (다른 모든 아코디언 닫기)으로 복원
        $(".accordion-header").on("click", function() {

			const currentHeader = $(this);
			// currentHeader의 다음 형제 요소가 .accordion-content입니다.
			const currentContent = currentHeader.next(".accordion-content");
			const currentIcon = currentHeader.find(".toggle-icon");

			// 비활성 → 활성 (슬라이드 토글)
			currentContent.slideToggle(200);
			// 'active' 클래스를 토글하여 외부 CSS에서 스타일을 제어할 수 있게 합니다.
			currentHeader.toggleClass("active");

			// 아이콘 변경
			if (currentIcon.text() === "+") {
				currentIcon.text("-");
			} else {
				currentIcon.text("+");
			}

			// 다른 모든 아코디언 닫기 (하나만 열리도록)
			$(".accordion-header").not(currentHeader).each(function() {

				const otherHeader = $(this);
				const otherContent = otherHeader.next(".accordion-content");
				const otherIcon = otherHeader.find(".toggle-icon");

				if (otherContent.is(":visible")) {
					otherContent.slideUp(200);
					otherHeader.removeClass("active");
					otherIcon.text("+");
				}
			});
		});

        // 하위 메뉴 클릭 시 on 유지 (현재 페이지 이동 후에도 스타일 유지)
        $('#leftMenu .lnb_sub li a').on('click', function() {
            // 외부 CSS에 on 클래스가 정의되어 있어야 합니다.
            $('#leftMenu .lnb_sub li.on').removeClass('on');
            $(this).parent('li').addClass('on');
        });
        
        // 초기 로딩 시 현재 휴게소 노선 자동 펼침 (DB 연동 페이지에 필요한 로직)
        $('#leftMenu .accordion').each(function() {
            var $parentLi = $(this);
            // 하위 목록에 'on' 클래스(현재 휴게소)가 있는지 확인
            if ($parentLi.find('.lnb_sub li.on').length > 0) {
                // 부모 li에 active 클래스 추가 (선택된 노선 하이라이트/펼침)
                $parentLi.find('.accordion-header').addClass('active');
                $parentLi.find('.accordion-content').show(); // 초기에는 즉시 표시
                $parentLi.find('.accordion-header .toggle-icon').text('-');
            }
        });

        // 탭 이동
        window.tabMove = function(tabIndex) {
            $('.tour_wrap h3 a').removeClass('active');
            $('.tour_list').removeClass('on').slideUp(200);
            $('#tabMove' + tabIndex).addClass('active');
            $('#info' + tabIndex).addClass('on').slideDown(200);
        };
        tabMove(1);
		var templat = <%=restareaDetail != null ? restareaDetail.getLatitude() : 36.613528%>;
		var templng = <%=restareaDetail != null ? restareaDetail.getLongtitude() : 127.008056%>;
        var tempRestAreaName = '<%=restareaDetail != null ? restareaDetail.getRest_area_name() : "휴게소"%>';
        var mapContainer = document.getElementById('map'), // 지도를 표시할 div 
        mapOption = { 
            center: new kakao.maps.LatLng(templat, templng), // 지도의 중심좌표
            level: 3 // 지도의 확대 레벨
        };

    var map = new kakao.maps.Map(mapContainer, mapOption);

    // 마커가 표시될 위치입니다 
    var markerPosition  = new kakao.maps.LatLng(templat, templng); 

    // 마커를 생성합니다
    var marker = new kakao.maps.Marker({
        position: markerPosition
    });

    // 마커가 지도 위에 표시되도록 설정합니다
    marker.setMap(map);

    var iwContent = '<div style="padding:5px;">'+tempRestAreaName+'<br><a href="https://map.kakao.com/link/map/Hello World!,33.450701,126.570667" style="color:blue" target="_blank">큰지도보기</a> <a href="https://map.kakao.com/link/to/Hello World!,33.450701,126.570667" style="color:blue" target="_blank">길찾기</a></div>', // 인포윈도우에 표출될 내용으로 HTML 문자열이나 document element가 가능합니다
        iwPosition = new kakao.maps.LatLng(templat, templng); //인포윈도우 표시 위치입니다

    // 인포윈도우를 생성합니다
    var infowindow = new kakao.maps.InfoWindow({
        position : iwPosition, 
        content : iwContent 
    });
      
    // 마커 위에 인포윈도우를 표시합니다. 두번째 파라미터인 marker를 넣어주지 않으면 지도 위에 표시됩니다
    infowindow.open(map, marker); 
        
        
    }// onload
    
    // 별점 변환 함수
    function getStars(rating) {
        let stars = '';
        const fullStar = '★';
        const emptyStar = '☆';
        
        for (let i = 0; i < 5; i++) {
            if (i < Math.round(rating)) {
                stars += fullStar;
            } else {
                stars += emptyStar;
            }
        }
        return stars;
    }
    
    function redirectToWritePage() {
        window.location.href = '<%=reviewWriteUrl%>';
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
		<div class="topVis tour">
			<div class="inner">
				<p>
					고속도로 <span>휴게소의</span> <span>모든것</span> <br />쌍용 휴게소 허브
				</p>
				<div class="location">
					<ul>
						<li>메인</li>
						<li>휴게소 목록</li>
						<li>휴게소 상세</li>
					</ul>
				</div>
			</div>
		</div>
		<section class="inner">
			<aside>
				<h2 id="leftTitle">휴게소 목록</h2>
				<ul id="leftMenu">
					<li id="MU00016"><a href="restAreaList.jsp"
						title="휴게소 전체목록 페이지로 이동">휴게소 전체목록</a></li>

					<c:forEach var="entry" items="${restareaMap}" varStatus="status">
						<c:set var="lineName" value="${entry.key}" />
						<c:set var="restareas" value="${entry.value}" />

						<%-- 노선 그룹(accordion) --%>
						<li id="MU${17 + status.index}" class="accordion">
							<div class="accordion-header">
								${lineName} <span class="toggle-icon">+</span>
							</div> <%-- 휴게소 목록 --%>
							<ul class="lnb_sub accordion-content">

								<c:forEach var="ra" items="${restareas}">

									<c:choose>
										<c:when test="${ra.rest_area_code eq currentRestAreaCode}">
											<li class="on"><a
												href="detail_rest.jsp?rest_area_code=${ra.rest_area_code}">
													${ra.rest_area_name} </a></li>
										</c:when>
										<c:otherwise>
											<li><a
												href="detail_rest.jsp?rest_area_code=${ra.rest_area_code}">
													${ra.rest_area_name} </a></li>
										</c:otherwise>
									</c:choose>
								</c:forEach>

							</ul>
						</li>
					</c:forEach>
				</ul>
			</aside>



			<div class="cont" id="cont">
				<h3 class="pageTitleH3">
					<%=restareaDetail != null ? restareaDetail.getRest_area_name() : "휴게소"%>
					상세 정보
				</h3>

				<div>
					<div class="hr">&nbsp;</div>
					<h3 class="subTitleH3">
						<%=restareaDetail != null ? restareaDetail.getRest_area_name() : "휴게소"%>
						전경
					</h3>
					<%
					String titleImg = "/resource/images/title/basic.png";

					if (restareaDetail != null && restareaDetail.getTitle_img() != null && !restareaDetail.getTitle_img().isEmpty()) {
						titleImg = restareaDetail.getTitle_img();
					}
					%>


					<p>
						<img class="img100"
							onerror="this.src='${CommonURL}/resource/images/basic.png';"
							src="<%=request.getContextPath() + titleImg%>"
							alt="<%=restareaDetail != null ? restareaDetail.getTitle_phrase() : "휴게소 전경 이미지"%>" />
					</p>


					<h3 class="subTitleH3">
						<%=restareaDetail != null ? restareaDetail.getRest_area_name() : "휴게소"%>
						정보
					</h3>
					<ul class="comfortable">
						<li class="comfor1">
							<p class="tit">위치</p>
							<div class="con">
								<ul>
									<li>대지위치
										<p><%=restareaDetail != null ? restareaDetail.getAddress() : "주소 정보 없음"%></p>
									</li>
								</ul>
							</div>
						</li>
						<li class="comfor2">
							<p class="tit">연락처</p>
							<div class="con">
								<ul>
									<li>휴게소
										<p>
											<span class="ff_NB">TEL </span>
											<%=restareaDetail != null ? restareaDetail.getRest_area_tel() : "정보 없음"%><br />
										</p>
									</li>
									<li>주유소
										<p>
											<span class="ff_NB">TEL </span>
											<%=restareaDetail != null ? restareaDetail.getGas_station_tel() : "정보 없음"%><br />
										</p>
									</li>
								</ul>
							</div>
						</li>
						<li class="comfor3">
							<p class="tit">주요시설</p>
							<div class="con">
								<ul>
									<li>주차장규모
										<p><%=restareaDetail != null ? restareaDetail.getParking_scale() : "정보 없음"%></p>
									</li>
								</ul>
							</div>
						</li>
					</ul>

					<div class="tblTy01 mgt40">
						<h3 class="subTitleH3">휴게소 특징</h3>
						<table>
							<caption>휴게소의 특징</caption>
							<colgroup>
								<col style="width: 25%" span="4" />
							</colgroup>
							<thead>
								<tr>
									<th scope="col">고속도로 노선</th>
									<th scope="col">대표 음식</th>
									<th scope="col">추가일</th>
									<th scope="col">갱신일</th>
								</tr>
							</thead>
							<tbody>
								<tr>
									<td><%=restareaDetail != null ? restareaDetail.getLine() : "정보 없음"%></td>
									<td><%=restareaDetail != null ? restareaDetail.getFamous_food() : "정보 없음"%></td>
									<td><%=restareaDetail != null && restareaDetail.getAdd_date() != null ? restareaDetail.getAdd_date() : "정보 없음"%></td>
									<td><%=restareaDetail != null && restareaDetail.getUpdate_date() != null ? restareaDetail.getUpdate_date() : "정보 없음"%></td>
								</tr>
							</tbody>
						</table>
					</div>

					<div class="mgt40" style="text-align: center;">
						<div id="map"
							style="position: relative; width: 100%; height: 500px; border: 2px solid #ddd; border-radius: 8px; overflow: hidden;">
						</div>

					</div>

					<div class="tour_wrap mgt40">
						<h3 class="tit1" style="display: inline-block;">
							<a class="active" id="tabMove1" href="javascript:tabMove(1);"
								target="_self" title="볼거리">볼거리</a>
						</h3>
						<h3 class="tit2" style="display: inline-block;">
							<a id="tabMove2" href="javascript:tabMove(2);" target="_self"
								title="먹거리">먹거리</a>
						</h3>
						<h3 class="tit3" style="display: inline-block;">
							<a id="tabMove3" href="javascript:tabMove(3);" target="_self"
								title="편의시설">편의시설</a>
						</h3>
					</div>

					<div class="tour_list on" id="info1">
						<h4 class="tit_02">볼거리</h4>
						<ul>
							<%
							out.print(lookPlacesHtml);
							%>
						</ul>
					</div>

					<div class="tour_list" id="info2">
						<h4 class="tit_02">먹거리</h4>
						<ul>
							<%
							out.print(foodPlacesHtml);
							%>
						</ul>
					</div>

					<div class="tour_list" id="info3">
						<h4 class="tit_02">편의시설</h4>
						<ul>
							<%
							out.print(conveniencePlacesHtml);
							%>
						</ul>
					</div>

				</div>
			</div>
		</section>


		<script type="text/javascript">
    function redirectToWritePage() {
        // ★ 현재 보고 있는 휴게소 코드 그대로 넘김
        location.href = '<%=reviewWriteUrl%>';
			}
		</script>

		<div class="review-page-wrap">

			<h3 class="pageTitleH3" style="border-bottom: none;">
				리뷰 <span style="font-size: 0.8em; color: #999;"><%=reviewTotalCount%></span>
			</h3>

			<div class="review-summary-header">
				<div class="review-summary">
					<div class="score-box">
						<span class="rating-score"> <%=String.format("%.1f", averageRating)%>
						</span>
						<div class="review-count">
							<%=reviewTotalCount%>개의 리뷰
						</div>
					</div>
					<div class="satisfaction-box">
						<div class="star-rating">
							<script>
								document.write(getStars(
							<%=averageRating%>
								));
							</script>
						</div>
						<div class="satisfaction-text">
							방문자의
							<%=satisfiedPercent%>%가 이 휴게소에 만족했어요
						</div>

					</div>
				</div>
			</div>

			<div class="review-actions">
				<c:if test="${ not empty sessionScope.id }">
					<button class="write-button" onclick="redirectToWritePage()">작성</button>
				</c:if>

				<div class="review-filter-group">
					<select class="sort-by-select" onchange="changeSort(this.value)">
						<option value="new" <%="new".equals(sort) ? "selected" : ""%>>최신순</option>
						<option value="rate" <%="rate".equals(sort) ? "selected" : ""%>>별점순</option>
					</select>

				</div>
			</div>

			<ul class="review-list">
				<%
				if (reviewList != null && !reviewList.isEmpty()) {
					for (ReviewDTO r : reviewList) {
				%>
				<li class="review-item">
					<%
					if ("Y".equals(r.getHidden_flag())) {
					%> <!-- 🔒 관리자에 의해 숨김 처리된 리뷰 -->
					<div class="review-hidden"
						style="padding: 20px; color: #999; text-align: center; font-size: 0.95em;">
						관리자에 의해 숨김 처리된 리뷰입니다.</div> <%
 } else {
 %> <!-- ✅ 정상 리뷰 -->
					<div class="review-user-info">
						<span><%=r.getUser_id()%></span><br> <span
							style="color: #999;"><%=r.getReview_date()%></span>
					</div>

					<div class="review-content-wrap">

						<div class="star-rating">
							<script>
                document.write(getStars(<%=r.getReview_rate()%>));
            </script>
						</div>

						<div class="review-text">
							<%=r.getReview_contents()%>
						</div>

						<%
						if (r.getReview_img() != null && !r.getReview_img().isEmpty()) {
						%>
						<div class="review-photo">
							<%
							String imgPath = r.getReview_img();
							if (!imgPath.startsWith(request.getContextPath())) {
								imgPath = request.getContextPath() + imgPath;
							}
							%>
							<img src="<%=imgPath%>" alt="리뷰 이미지">
						</div>
						<%
						}
						%>

					</div> <%
 }
 %>

				</li>

				<%
				}
				} else {
				%>
				<li>등록된 리뷰가 없습니다.</li>
				<%
				}
				%>
			</ul>

			<ul class="pagination">
				<%
				if (curPage > 1) {
				%>
				<li><a
					href="detail_rest.jsp?rest_area_code=<%=rest_area_code%>&page=<%=curPage - 1%>&sort=<%=sort%>">
						이전 </a></li>
				<%
				}

				for (int i = 1; i <= totalPage; i++) {
				%>
				<li class="<%=(i == curPage ? "active" : "")%>"><a
					href="detail_rest.jsp?rest_area_code=<%=rest_area_code%>&page=<%=i%>&sort=<%=sort%>">
						<%=i%>
				</a></li>
				<%
				}

				if (curPage < totalPage) {
				%>
				<li><a
					href="detail_rest.jsp?rest_area_code=<%=rest_area_code%>&page=<%=curPage + 1%>&sort=<%=sort%>">
						다음 </a></li>
				<%
				}
				%>
			</ul>

		</div>


		<footer>
			<jsp:include page="../fragments/footer.jsp" />
		</footer>

	</main>
</body>
</html>