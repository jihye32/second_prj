package kr.co.sist.admin.common;

public class Common {
	
	public int totalPage(int cnt, int pageScale) {
		int page = (int)Math.ceil((double)cnt/pageScale);
		return page;
	}
	
	//선택한 페이지의 시작 게시글 번호
	public int startNum(int pagination, int pageScale) { 
		int num = (pagination-1) * pageScale+1;
		return num;
	}
	
	//선택한 페이지의 끝 게시글 번호
	public int endNum(int startNum, int pageScale) { 
		return startNum + pageScale-1;
	}

	public String pagination(String url, int selectPage, int totalPage) {
		if(totalPage < 2) return ""; //총 페이지의 개수가 1개 일 경우 생성하지 않음
		
		StringBuilder pagination = new StringBuilder();

		int pageNumber = 3;

		int startPage = ((selectPage - 1) / pageNumber) * pageNumber + 1;

		int endPage = (((startPage - 1) + pageNumber) / pageNumber) * pageNumber;

		if (totalPage <= endPage) {
			endPage = totalPage;
		} // end if

		int movePage = 0;
		StringBuilder prevMark = new StringBuilder();

		prevMark.append("<li class='page-item disabled'><a class='page-link' href='#' aria-label='Previous'>"
				+ "<span aria-hidden='true'>&laquo;</span>"
				+ "</a></li>");

		if (selectPage > pageNumber) {
			movePage = startPage - 1;
			prevMark.delete(0, prevMark.length());//notice_list.jsp?search="+searchStr+"&pagination=
			prevMark.append("<li class='page-item'><a class='page-link' href='").append(url).append(movePage);
			
			prevMark.append("' aria-label='Previous'><span aria-hidden='true'>&laquo;</span></a></li>");
		} // end if

		StringBuilder pageLink = new StringBuilder();
		movePage = startPage;

		while (movePage <= endPage) {
			if (movePage == selectPage) {
				pageLink.append("<li class='page-item'><a class='page-link' href='#'>").append(movePage).append("</a></li>");
			} else {
				pageLink.append("<li class='page-item'><a class='page-link' href='").append(url).append(movePage);
				
				pageLink.append("'>").append(movePage).append("</a></li>");
			} // end else

			movePage++;
		} // end while

		StringBuilder nextMark = new StringBuilder("<li class='page-item disabled'><a class='page-link' aria-label='Next'><span aria-hidden='true'>&raquo;</span></a></li>");
		if (totalPage > endPage) {
			movePage = endPage + 1;
			nextMark.delete(0, nextMark.length());
			nextMark.append("<li class='page-item'><a class='page-link' href='").append(url).append(movePage);
		
			nextMark.append("'><span aria-hidden='true'>&raquo;</span></a></li>");
		} // end if

		pagination.append(prevMark).append(pageLink).append(nextMark);

		return pagination.toString();
	}// pagination
}
