<%@page import="kr.co.sist.admin.dashboard.ReviewDTO"%>
<%@page import="java.time.temporal.IsoFields"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.util.Calendar"%>
<%@page import="kr.co.sist.admin.dashboard.JoinUserDTO"%>
<%@page import="org.json.simple.JSONObject"%>
<%@page import="org.json.simple.JSONArray"%>
<%@page import="kr.co.sist.admin.dashboard.VisitorDTO"%>
<%@page import="java.util.List"%>
<%@page import="kr.co.sist.admin.dashboard.DashboardService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%request.setCharacterEncoding("UTF-8");%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>대시보드</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@300;400;500;700&display=swap" rel="stylesheet">
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css" rel="stylesheet">

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<jsp:include page="../template/admin_style_css.jsp" />

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
/* 카드 공통 스타일 */
.card {
	border: none;
	border-radius: 20px;
	box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
	padding: 25px;
	background-color: #fff;
	height: 100%;
}

.card-title {
	color: #888;
	font-size: 0.95rem;
	font-weight: 500;
	margin-bottom: 10px;
}

/* 폰트 스타일 */
.big-number-lg {
	font-size: 3.5rem;
	font-weight: 700;
	color: #333;
	line-height: 1.2;
}

.big-number {
	font-size: 1.8rem;
	font-weight: 700;
	color: #333;
}

.text-success-custom {
	color: #2ecc71;
	font-size: 1rem;
	font-weight: 600;
}
.text-warning-custom {
	color: #FF0000;
	font-size: 1rem;
	font-weight: 600;
}
.text-custom {
	color: #aaa;
	font-size: 1rem;
	font-weight: 600;
}
</style>
</head>
<body class="bg-light">
	<div id="wrap">
		<header class="navbar sticky-top bg-dark flex-md-nowrap p-0" data-bs-theme="dark">
			<jsp:include page="../template/admin_header.jsp" />
		</header>
		
		<div class="container-fluid">
			<div class="row">
				<jsp:include page="../template/admin_sidebar.jsp" />

				<main class="col-md-9 ms-sm-auto col-lg-10 px-md-4 my-4">
					<div
						class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
						<h1 class="h2">대시보드</h1>
					</div>
					<%
					DashboardService ds = new DashboardService();
					int todayVisitor = ds.searchTodayVisitor();
					int yesterDayVisitor = ds.searchYesterDayVisitor();
					int visitor = todayVisitor - yesterDayVisitor;
					int visitorRate = 0;
					if(yesterDayVisitor > 0){
						visitorRate = (visitor*100)/yesterDayVisitor;
					}else{
						visitorRate = (visitor*100);
					}
					
					pageContext.setAttribute("todayVisitor", todayVisitor);
					pageContext.setAttribute("visitorRate", visitorRate);
					%>
					<div id="middle">
						<div class="row mb-4">
							<div class="col-md-4">
								<div
									class="card d-flex flex-column justify-content-center align-items-center text-center">
									<h5 class="card-title w-100 text-start">오늘 방문자 수</h5>
									<div class="my-auto">
										<div class="big-number-lg">${ todayVisitor }명</div>
										<div class="mt-2">
											<c:choose>
												<c:when test="${ visitorRate > 0 }">
													<span class="text-success-custom"> ↑ ${ visitorRate }%
													</span>
												</c:when>
												<c:when test="${ visitorRate < 0 }">
													<span class="text-warning-custom"> ↓${ visitorRate }%
													</span>
												</c:when>
												<c:otherwise>
													<span class="text-custom"> - ${ visitorRate }% </span>
												</c:otherwise>
											</c:choose>
											<span style="color: #aaa; font-weight: 400;">(전일 대비)</span>
										</div>
									</div>
								</div>
							</div>

							<div class="col-md-8">
								<div class="card">
									<div class="row h-100 align-items-center">
										<div
											class="col-md-4 d-flex flex-column justify-content-center">
											<h5 class="card-title">지난 일주일간 방문자 추이</h5>
											<p class="text-muted small mb-4">요일별 방문자 수 그래프입니다.</p>
											<%
											List<VisitorDTO> visitorList = ds.searchWeekVisitor();
											String maxWeeked = "";
											int maxCnt = 0;
											double avgCnt = 0;
											String[] dayNames = {"월요일", "화요일", "수요일", "목요일", "금요일", "토요일", "일요일"};
											int[] weekVisitor = new int[7];
											for(VisitorDTO vDTO : visitorList){
												if(vDTO.getDayVisitor() > maxCnt){
													maxCnt = vDTO.getDayVisitor();
													maxWeeked = dayNames[vDTO.getWeekedNum()];
												}
												avgCnt += vDTO.getDayVisitor();
												weekVisitor[vDTO.getWeekedNum()] = vDTO.getDayVisitor();
											}											
											avgCnt = Math.round(avgCnt/7 * 100) / 100.0;
											
											JSONArray jArr = new JSONArray();
											for(int count : weekVisitor){
												jArr.add(count);
											}
											
											pageContext.setAttribute("visitorJson", jArr.toString());
											pageContext.setAttribute("avgCnt", avgCnt);
											pageContext.setAttribute("weekedFull", maxWeeked);
											%>
											<div class="mt-3">
												<div class="small text-muted mb-1">가장 많이 방문한 요일</div>
												<div class="fs-2 fw-bold text-dark">${ weekedFull }</div>
												<div class="small text-muted">평균 ${ avgCnt }명 방문</div>
											</div>
										</div>

										<div class="col-md-8">
											<div style="height: 250px; width: 100%;">
												<canvas id="visitorChart"></canvas>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>

						<div class="row">
							<div class="col-md-6">
							<%
							List<JoinUserDTO> joinList = ds.searchJoinUser();
							JoinUserDTO thisQuarterJDTO = ds.searchThisQuaterJoinUser();
							double maxJoinCnt = 0;
							for(JoinUserDTO jDTO : joinList){
								maxJoinCnt+=jDTO.getJoinCnt();
							}
							String color = "6f42c1,ff6b81,20c997,e9ecef";
							String[] colorArr = color.split(",");
							
							pageContext.setAttribute("thisQCnt", thisQuarterJDTO.getJoinCnt());
							pageContext.setAttribute("joinList", joinList);
							pageContext.setAttribute("colorArr", colorArr);
							%>
								<div class="card">
									<h5 class="card-title">분기 별 가입자</h5>
									<div class="small text-muted mb-1">이번 분기 가입자</div>
									<div class="big-number mb-1">${ thisQCnt }명</div>
									<p class="text-muted small mb-1 pt-4">전체 가입자 현황 비율</p>

									<div style="height: 100px; position: relative; width: 100%"
										class="mb-2">
										<canvas id="subscriberChart"></canvas>
									</div>

									<div
										class="d-flex justify-content-between px-1 text-center small text-muted">
										<%
										for(int i=0;i<joinList.size();i++){ %>
										<div>
											<span class="badge p-1 me-1" style="background-color: #<%=colorArr[i] %>;"> </span>
											<%=joinList.get(i).getQuarter() %>분기<br> <strong><%= Math.round(joinList.get(i).getJoinCnt()/maxJoinCnt * 1000) / 10.0 %>%</strong>
											<span class="text-secondary">(<%=joinList.get(i).getJoinCnt() %>명)</span>
										</div>
										<%} %>
									</div>
								</div>
							</div>
							<%
							List<ReviewDTO> reviewList = ds.searchReviewAvg();
		                     ReviewDTO rDTO = ds.searchMaxReview();
		                     int maxInd = 0;
		                     double maxRate = 0;
		                     for(int i =0; i< reviewList.size(); i++){
		                        if(reviewList.get(i).getRate() > maxRate){
		                           maxRate = reviewList.get(i).getRate();
		                           maxInd = i;
		                        }
		                     }
		                     String[] rateColor = new String[reviewList.size()];
		                     for(int i = 0; i<rateColor.length; i++){
		                        rateColor[i] = "#e9ecef";
		                        if(i == maxInd){
		                           rateColor[i]="#6f42c1";
		                        }
		                     }
		                     pageContext.setAttribute("reviewList", reviewList);
		                     pageContext.setAttribute("rDTO", rDTO);
		                     pageContext.setAttribute("rateColor", rateColor);
							%>
							<div class="col-md-6">
								<div class="card">
									<h5 class="card-title">휴게소 별점 현황</h5>
									<div class="row">
										<div class="col-5">
											<div class="small text-muted mt-3">최고 평점 휴게소</div>
											<div class="fw-bold fs-3 mt-1">${ rDTO.getLine() }</div>
											<div class="text-success-custom">+${ rDTO.getRate() }</div>
										</div>
										<div class="col-7">
											<div style="height: 200px;">
												<canvas id="ratingChart"></canvas>
											</div>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
				</main>
			</div>
		</div>
	</div>

<script type="text/javascript">
	// --- 1. 주간 방문자 수 그래프 ---
	const ctxVisitor = document.getElementById('visitorChart').getContext('2d');
	const visitorData = ${visitorJson};
	new Chart(ctxVisitor, {
		type : 'bar',
		data : {
			labels : [ '월', '화', '수', '목', '금', '토', '일' ],
			datasets : [ {
				label : '방문자 수',
				data : visitorData,
				backgroundColor : '#6610f2',
				borderRadius : 5,
				barThickness : 25 
			} ]
		},
		options : {
			responsive : true,
			maintainAspectRatio : false, 
			plugins : { legend : { display : false } },
			scales : {
				y : {
					beginAtZero : true,
					grid : { borderDash : [ 5, 5 ] }
				},
				x : { grid : { display : false } }
			}
		}
	});

	// --- 2. 분기 별 가입자 수 ---
	const ctxSub = document.getElementById('subscriberChart').getContext('2d');
	new Chart(ctxSub, {
		type : 'bar',
		data : {
			labels : [ '가입자 비율' ],
			datasets : [ 
				 <c:forEach items="${joinList}" var="jDTO" varStatus="status">
		        {
		            // 1. 라벨 설정 (DTO에 분기 이름이 있다면 jDTO.quarterName 등을 사용, 여기선 인덱스로 대체)
		            label : '${status.count}분기', 

		            // 2. 데이터 설정
		            data : [ ${jDTO.joinCnt} ], 

		            // 3. 색상 설정: status.index를 이용해 colorArr 배열에서 가져옴 (#을 꼭 붙여주세요)
		            backgroundColor : '#${colorArr[status.index]}', 

		            barPercentage: 0.8, 
		            categoryPercentage: 1.0,

		            // 4. 테두리 둥글게 처리 (첫 번째 요소와 마지막 요소만 다르게 적용)
		            <c:choose>
		                <c:when test="${status.first}">
		                    borderRadius : { topLeft : 20, bottomLeft : 20 }
		                </c:when>
		                <c:when test="${status.last}">
		                    borderRadius : { topRight : 20, bottomRight : 20 }
		                </c:when>
		            </c:choose>
		        }
		        // 5. 마지막 데이터가 아니면 쉼표(,) 추가
		        <c:if test="${!status.last}">,</c:if>
		    </c:forEach> 
			]
		},
		options : {
			indexAxis : 'y',
			responsive : true,
			maintainAspectRatio : false,
			plugins : { legend : { display : false }, tooltip : { enabled : true } },
			scales : { x : { stacked : true, display : false }, y : { stacked : true, display : false } },
			layout : { padding : 0 } 
		}
	});

	// --- 3. 노선 별 휴게소 별점 ---
	const ctxRating = document.getElementById('ratingChart').getContext('2d');
	new Chart(ctxRating, {
		type : 'bar',
		data : {
			labels : [ <c:forEach items="${reviewList}" var="rDTO" varStatus="status">
						'${rDTO.line}'<c:if test="${!status.last}">,</c:if>
	    				</c:forEach> ],
			datasets : [ {
				label : '평점',
				data : [ <c:forEach items="${reviewList}" var="rDTO" varStatus="status">
				'${rDTO.rate}'<c:if test="${!status.last}">,</c:if>
				</c:forEach> ],
				backgroundColor : [ <c:forEach items="${rateColor}" var="color" varStatus="status">
	               '${color}'<c:if test="${!status.last}">,</c:if>
	                </c:forEach>],
				borderRadius : 4,
				barThickness : 10
			} ]
		},
		options : {
			indexAxis : 'y',
			responsive : true,
			plugins : { legend : { display : false } },
			scales : {
				x : { display : false, max : 5 },
				y : { grid : { display : false } }
			}
		}
	});
</script>
</body>
</html>