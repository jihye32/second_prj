package kr.co.sist.user.review;

import java.sql.SQLException;
import java.util.List;

public class ReviewListService {
	private static ReviewListService rlService;
	
	private ReviewListService() {
		
	}// ReviewListDAO
	
	public static ReviewListService getInstance() {
		if(rlService == null) {
			rlService = new ReviewListService();
		}// end if
		
		return rlService;
	}// getInstance
	
	/**
	 * 시작 번호, 끝 번호, 검색필드, 검색 키워드를 사용한 게시글 검색
	 * 
	 * @param rDTO
	 * @return
	 */
	public List<ReviewListDTO> searchReviewList(ReviewRangeDTO rDTO) {
		List<ReviewListDTO> list = null;

		ReviewListDAO rlDAO = ReviewListDAO.getInstance();

		try {
			list = rlDAO.selectAllReview(rDTO);
		} catch (SQLException e) {
			e.printStackTrace();
		} // end catch

		return list;
	}// searchReviewList


	/**
	 * 페이지네이션 [<<] ... [1][2][3]...[>>]
	 * 
	 * @param rDTO
	 * @return
	 */
	public String pagination(ReviewRangeDTO rDTO) {
		StringBuilder pagination = new StringBuilder();

		// 1.한 화면에 보여줄 pagination의 수.
		int pageNumber = 3;

		// 2.화면에 보여줄 시작 페이지 번호 설정. 1,2,3 => 1로 시작, 4,5,6 => 4로 시작, 7,8,9 => 7로 시작
		int startPage = (rDTO.getCurrentPage() - 1) / pageNumber * pageNumber + 1;

		// 3.화면에 보여줄 마지막 페이지 번호 설정 1,2,3 => 3
		int endPage = ((startPage - 1) + pageNumber) / pageNumber * pageNumber;

		// 4. 총 페이지수가 연산된 마지막 페이지수보다 작다면 총페이지 수가 마지막 페이지수로 설정
		if (rDTO.getTotalPage() <= endPage) {
			endPage = rDTO.getTotalPage();
		} // end if

		// 5.첫페이지가 인덱스화면 (1페이지가 아닌 경우)
		int movePage = 0;
		StringBuilder prevMark = new StringBuilder();
		prevMark.append("[&lt;&lt;]");
		// prevMark.append("<li class='page-item'><a class='page-link'
		// href='#'>Previous</a></li>");
		if (rDTO.getCurrentPage() > pageNumber) {// 시작페이지 번호가 3보다 크면
			movePage = startPage - 1;// 4,5,6 -> 3,2,1 / 7,8,9 -> 4,5,6
			prevMark.delete(0, prevMark.length());// 이전에 링크가 없는 [<<] 삭제
			prevMark.append("[<a href='").append(rDTO.getUrl()).append("?currentPage=").append(movePage);
			// 검색 키워드가 있다면 검색 키워드를 붙인다.
			if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {// 검색 키워드가 있다면 검색 키워드를 붙인다.
				prevMark.append("&keyword=").append(rDTO.getKeyword()).append("&field=").append(rDTO.getField());
			} // end if
			prevMark.append("' class='prevMark'>&lt;&lt;</a>]");
		} // end if

		// 6.시작페이지 번호부터 끝페이지 번호까지 화면에 출력
		StringBuilder pageLink = new StringBuilder();
		movePage = startPage;

		while (movePage <= endPage) {
			if (movePage == rDTO.getCurrentPage()) {// 현재 페이지 : 링크x
				pageLink.append("[ <span class='currentPage'>").append(movePage).append("</span> ]");
			} else {// 현재페이지가 아닌 다른 페이지 : 링크 O
				pageLink.append("[ <a class='notCurrentPage' href='").append(rDTO.getUrl()).append("?currentPage=")
						.append(movePage);
				// 검색 키워드가 있다면 검색 키워드를 붙인다.
				if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {// 검색 키워드가 있다면 검색 키워드를 붙인다.
					pageLink.append("&keyword=").append(rDTO.getKeyword()).append("&field=").append(rDTO.getField());
				} // end if
				pageLink.append("'>").append(movePage).append("</a> ]");
			} // end else
			movePage++;
		} // end while

		// 7. 뒤에 페이지가 더 있는 경우
		StringBuilder nextMark = new StringBuilder();
		nextMark.append("[&gt;&gt;]");
		if (rDTO.getTotalPage() > endPage) {// 뒤에 페이지가 더 있음
			movePage = endPage + 1;
			nextMark.delete(0, nextMark.length());
			nextMark.append("[<a class='nextMark' href='").append(rDTO.getUrl()).append("?currentPage=")
					.append(movePage);
			// 검색 키워드가 있다면 검색 키워드를 붙인다.
			if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {// 검색 키워드가 있다면 검색 키워드를 붙인다.
				nextMark.append("&keyword=").append(rDTO.getKeyword()).append("&field=").append(rDTO.getField());
			} // end if
			nextMark.append("'>&gt;&gt;</a>]");
		} // end if

		pagination.append(prevMark).append(" ... ");
		pagination.append(pageLink);
		pagination.append(" ... ").append(nextMark);


		return pagination.toString();
	}// pagination
	
	/**
	 * 총 게시물의 수
	 * 
	 * @param rDTO
	 * @return
	 */
	public int totalCnt(ReviewRangeDTO rDTO) {
		int totalCnt = 0;
		ReviewListDAO rlDAO = ReviewListDAO.getInstance();

		try {
			totalCnt = rlDAO.selectReviewTotalCnt(rDTO);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return totalCnt;
	}// totalCnt
	
	/**
	 * 한 화면에 보여줄 게시글의 수
	 * 
	 * @return
	 */
	public int pageScale() {
		return 10;
	}// pageScale

	/**
	 * 총 페이지 수
	 * 
	 * @param totalCount - 전체 게시물의 수
	 * @param pageScale  - 한 화면에 보여줄 게시물의 수
	 * @return
	 */
	public int totalPage(int totalCount, int pageScale) {
		/*
		 * int totalPage = totalCount / pageScale; if(totalCount % pageScale != 0){ // 딱
		 * 떨어지지 않으면 1장이 더 필요 totalPage ++; }// end if
		 */
		return (int) Math.ceil((double) totalCount / pageScale);
	}// totalPage

	/**
	 * 페이지의 시작 번호 구하기
	 * 
	 * @param currentPage - 현재 페이지
	 * @param pageScale   - 한 화면에 보여줄 게시물의 수
	 * @return
	 */
	public int startNum(int currentPage, int pageScale) {
		// 1페이지 클릭 : 1*10-10+1, 1페이지 클릭 : 2*10-10+1
		return currentPage * pageScale - pageScale + 1;
	}// startNum

	/**
	 * 페이지의 끝 번호 구하기
	 * 
	 * @param startNum  - 페이지 시작 번호
	 * @param pageScale - 한 화면에 보여줄 게시물의 수
	 * @return
	 */
	public int endNum(int startNum, int pageScale) {
		return startNum + pageScale - 1;
	}// endNum
}// class
