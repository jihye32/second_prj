<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../common/login_check.jsp" %>
<!DOCTYPE html>
<html> 
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>공지사항 관리 - 글쓰기</title>
<!-- bootstrap CDN 시작 -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
<script	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>

<!-- 링크 수정 필요 -->
<link href="https://getbootstrap.com/docs/5.3/examples/dashboard/dashboard.css"	rel="stylesheet">

<!-- jQuery -->
<script	src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<!-- summernote5 -->
<link href="https://cdn.jsdelivr.net/npm/summernote@0.9.0/dist/summernote-lite.min.css" rel="stylesheet" />
<script src="https://cdn.jsdelivr.net/npm/summernote@0.9.0/dist/summernote-lite.min.js"></script>

<jsp:include page="../template/admin_style_css.jsp" />
<style type="text/css">
.note-resizebar {
    display: none;
}
.note-editor, .note-frame{
	margin-bottom:6px;
}
</style>
<script type="text/javascript">
$(function(){
	$('#contents').summernote({
		placeholder: '질문의 답변을 작성해주세요',
		tabsize: 2,
		height: 627,
		toolbar: [
		    // [groupName, [list of button]]
		    ['style', ['bold', 'italic', 'underline']],
		    ['fontsize', ['fontsize']],
		    ['color', ['color']],
		    ['para', ['ul', 'ol', 'paragraph']],
		    ['table', ['table']],
		    ['insert', ['link', 'picture']]
		  ]
	});
	$("#saveBtn").click(function(){
		//유효성 검증 후
		if($("#title").val().trim() == ""){
			alert("제목을 작성해주세요.");
			return;
		}
		if($("#contents").val().trim() == ""){
			alert("내용을 작성해주세요.");
			return;
		}
		$("#frm").submit(); //값을 back-end로 전송
	});//click
});//ready
function noticeList(){
	location.href="notice_list.jsp";
}

//파일 추가를 위한 고유 번호 카운트 (기존에 이미 있는 파일이 있다면 그 다음 번호부터 시작해야 함)
var cnt = 0; 

function appendFile(){
	var $mainInput = $("#upfile");
    // 1. 파일이 선택되었는지 확인
    if(!$("#upfile").val()){
        alert("추가할 파일을 먼저 선택해주세요.");
        return;
    }
    var fileName = $("#upfile")[0].files[0].name;
	cnt++;
	// 태그 생성 (문법 오류 수정 및 줄바꿈을 위한 div 래핑)
    var tag = "";
    // 관리를 위해 div로 감싸고 id를 부여합니다.
    tag += '<div id="addedFileDiv' + cnt + '">'; 
    
    // 1. 파일명 표시 (새 파일이므로 파일명 대신 '파일 선택' 문구 사용)
    tag += '<a style="text-decoration: underline;" id="fileName' + cnt + '">'+fileName+'</a> ';
    
    // 3. 삭제 버튼
    // [중요] 새로 추가된 요소는 DB에 없으므로 기존 deleteFile(이동)이 아닌 removeAddedFile(화면삭제)를 호출합니다.
    tag += '<a onclick="deleteFile(\''+ cnt+ '\')" style="color:red; cursor:pointer;">';
    // SVG 아이콘 코드를 그대로 넣거나 id 참조를 사용
    tag += '<svg class="bi" aria-hidden="true"><use xlink:href="#x-circle"></use></svg>';
    tag += '</a>';
    
    tag += '</div>';
    $("#selectFileList").append(tag);
    
    $mainInput.attr("id", "uploadFile" + cnt);      // id 변경
    $mainInput.attr("name", "uploadFile"+cnt);    // name 변경 (서버 전송용)
    $mainInput.hide();                              // 화면에서 숨김
    $mainInput.removeAttr("class");                 // 부트스트랩 스타일 제거 (필요시)
    
    // 리스트 div 안으로 이동 (append)
    $("#addedFileDiv" + cnt).append($mainInput);
    
    // 8. 원래 자리가 비었으므로, 새로운 input을 생성해서 원래 자리에 끼워넣음
    var newMainInput = '<input type="file" class="form-control" name="upfile" id="upfile"/>';
    
    // "파일추가" 버튼 앞에 새 input 삽입 (DOM 구조상 버튼 바로 앞이 input 자리라고 가정)
    // 만약 버튼 바로 앞이 아니라면 적절한 위치에 append 하세요. 
    // 작성해주신 HTML 기준으로는 input 다음에 버튼이 있으므로, 버튼.before()를 쓰면 됩니다.
    $("input[value='파일추가']").before(newMainInput);
    // div 내부에 추가
}

function deleteFile(cnt){
	$("#addedFileDiv"+cnt).remove();
}
</script>
</head>
<svg class="d-none" xmlns="http://www.w3.org/2000/svg">
<symbol id="x-circle" class="bi bi-x-circle" viewBox="0 0 16 16">
  <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
  <path d="M4.646 4.646a.5.5 0 0 1 .708 0L8 7.293l2.646-2.647a.5.5 0 0 1 .708.708L8.707 8l2.647 2.646a.5.5 0 0 1-.708.708L8 8.707l-2.646 2.647a.5.5 0 0 1-.708-.708L7.293 8 4.646 5.354a.5.5 0 0 1 0-.708"/>
</symbol>
</svg>
<body>
	<header class="navbar sticky-top bg-dark flex-md-nowrap p-0"
		data-bs-theme="dark">
		<jsp:include page="../template/admin_header.jsp" />
	</header>
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="../template/admin_sidebar.jsp" />
			<main class="col-md-9 ms-sm-auto col-lg-10 px-md-4">
				<div
					class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2"></div>
				<div>
					<div id="top" class="d-flex justify-content-start">
						<input type="button" value="목록" class="btn btn-outline-secondary"	onclick="noticeList()"/>
					</div><!-- top -->

					<form method="POST" action="notice_write_process.jsp" id="frm" enctype="multipart/form-data">
					<div id="middle">
						<div>
							<input type="text" id="title" name="title" class="form-control form-control-lg"	placeholder="제목을 작성해주세요" style="margin-bottom: 11px"/>
						</div>
						<div>
							<!-- summernote의 값이 back-end로 전송하기 위해서는 method가 반드시 POST여야함. -->
								<textarea id="contents" name="contents"></textarea>
						</div>
					</div>
					<!-- middle -->
					<div id="bottom" class="d-flex justify-content-between">
						<div class="input-group" style="width:70%">
							<input type="file" class="form-control" name="upfile" id="upfile"/>
							<input type="button" class="btn btn-outline-secondary" value="파일추가" onclick="appendFile()" />
							<div id="selectFileList" style="border: 1px solid #DDDDDD; margin-left: 5px; padding: 6px; width:600px; height:38px; overflow: auto;">
								<!-- + 누르면 생성되는 거 찾아서 넣기 -->
								<!-- html_prj jquery1113 append.html 참고! -->
							</div>
						</div>
						<div>
							<input type="button" value="취소" class="btn btn-outline-secondary" onclick="noticeList()"/>
							<input type="button" value="추가" class="btn btn-secondary" id="saveBtn"/>
						</div>
					</div>
					<!-- bottom -->
					</form>
				</div>
			</main>
		</div>
	</div>
</body>
</html>