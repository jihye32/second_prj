package kr.co.sist.user.customerservice;

import java.sql.SQLException;
import java.util.List;



public class FaqService {
	
	private static FaqService faqService;
	
	
	private FaqService() {
			
		}
		
		public static FaqService getInstance() {
			if(faqService==null) {
				faqService=new FaqService();
			}//end if
			
			return faqService;
		}//getInstance
	
public List<FaqDTO> showAllFaq() {
	FaqDAO faqDAO=FaqDAO.getInstance();
	List<FaqDTO> list=null;;
	try {
		list = faqDAO.selectAllFaq();
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	
	
	return list;
}//showAllFaq

/**
 * 해당하는 게시물의 수
 * @param rDTO
 * @return
 */
public int totalCnt(FaqRangeDTO frDTO) {
	int totalCnt=0;
	FaqDAO faqDAO=FaqDAO.getInstance();
	
	try {
		totalCnt=faqDAO.selectTotalCnt(frDTO);
	} catch (SQLException e) {
		e.printStackTrace();
	}//end catch
	
	return totalCnt;
}//totalCnt

/**
 * 한 화면에 보여줄 페이지의 수
 * @return
 */
public int pageScale() {
	return 10;
}//pageScale

/**
 *  총페이지수
 * @param totalCount -전체 게시물의 수 
 * @param pageScale -한 화면에 보여줄 게시물의 수
 * @return
 */
public int totalPage(int totalCount, int pageScale) { 
	return (int)Math.ceil((double)totalCount/pageScale);
}//totalPage

/**
 * 페이지의 시작번호 구하기
 * @param currentPage - 현재 페이지
 * @param pageScale - 한 화면에 보여줄 게시물의 수
 * @return
 */
public int startNum(int currentPage , int pageScale) {
	return currentPage * pageScale-pageScale+1;
}//startNum

/**
 * 페이지의 끝번호 구하기
 * @param startNum - 시작번호
 * @param pageScale - 한 화면에 보여줄 게시물의 수
 * @return
 */
public int endNum(int startNum, int pageScale) {
	return startNum+pageScale-1;
}//endNum



/**
 * 시작번호, 끝번호, 검색필드, 검색 키워드를 사용한 게시글 검색
 * @param rDTO
 * @return
 */
public List<FaqDTO> searchFaqList( FaqRangeDTO frDTO){
	List<FaqDTO> list=null;
	
	FaqDAO faqDAO=FaqDAO.getInstance();
	try {
		list=faqDAO.selectRangeBoard(frDTO);
	} catch (SQLException e) {
		e.printStackTrace();
	}//end catch
	
	return list;
}//searchBoardList



/**
 * 페이지네이션 [<<] ... [1][2][3] ... [>>]
 * @param rDTO
 * @return
 */
public String pagination( FaqRangeDTO frDTO ) {
	StringBuilder pagination=new StringBuilder();
	//1. 한 화면에 보여줄 pagination의 수.
	int pageNumber=3;
	//2. 화면에 보여줄 시작페이지 번호. 1,2,3 => 1로 시작 , 4,5,6=> 4, 7,8,9=>7
	int startPage= ((frDTO.getCurrentPage()-1)/pageNumber)*pageNumber+1;
	//3. 화면에 보여줄 마지막 페이지 번호 1,2,3 =>3
	int endPage= (((startPage-1)+pageNumber)/pageNumber)*pageNumber;
	//4. 총페이지수가 연산된 마지막 페이지수보다 작다면 총페이지 수가 마지막 페이지수로 설정
	//456 인경우 > 4로 설정
	if( frDTO.getTotalPage() <= endPage) {
		endPage=frDTO.getTotalPage();
	}//end if
	//5.첫페이지가 인덱스 화면 (1페이지) 가 아닌 경우
	int movePage=0;
	StringBuilder prevMark=new StringBuilder();
	prevMark.append("[&lt;&lt;]");
	//prevMark.append("<li class='page-item'><a class='page-link' href='#'>Previous</a></li>");
	if(frDTO.getCurrentPage() > pageNumber) {// 시작페이지 번호가 3보다 크면 
		movePage=startPage-1;// 4,5,6->3 ->1 , 7 ,8 ,9 -> 6 -> 4
		prevMark.delete(0, prevMark.length());// 이전에 링크가 없는 [<<] 삭제
		prevMark.append("[ <a href='").append(frDTO.getUrl())
		.append("?currentPage=").append(movePage);
		//검색 키워드가 있다면 검색 키워드를 붙인다.
		if( frDTO.getKeyword() != null && !frDTO.getKeyword().isEmpty() ) {
			prevMark.append("&field=").append(frDTO.getField())
			.append("&keyword=").append(frDTO.getKeyword());
		}//end if
		prevMark.append("' class='prevMark'>&lt;&lt;</a> ]");
	}//end if
	
	//6.시작페이지 번호부터 끝 번호까지 화면에 출력
	StringBuilder pageLink=new StringBuilder();
	movePage=startPage;
	
	while( movePage <= endPage ) {
		if( movePage == frDTO.getCurrentPage()) { //현재 페이지 : 링크 x
			pageLink.append("[ <span class='currentPage'>")
			.append(movePage).append("</span> ]");
		}else {//현재페이지가 아닌 다른 페이지 : 링크 O
			pageLink.append("[ <a class='notCurrentPage' href='")
			.append(frDTO.getUrl()).append("?currentPage=").append(movePage);
			//검색 키워드가 있다면 검색 키워드를 붙인다.
			if( frDTO.getKeyword() != null && !frDTO.getKeyword().isEmpty() ) {
				pageLink.append("&field=").append(frDTO.getField())
				.append("&keyword=").append(frDTO.getKeyword());
			}//end if
			pageLink.append("'>").append(movePage).append("</a> ]");
			
		}//else
		
		movePage++;
	}//end while
	//7.뒤에 페이지가 더 있는
	StringBuilder nextMark=new StringBuilder("[ &gt;&gt;]");
	if(frDTO.getTotalPage() > endPage) {//뒤에 페이지가 더 있음
		movePage=endPage+1;
		nextMark.delete(0, nextMark.length());
		nextMark.append("[<a class='nextmark' href='")
		.append(frDTO.getUrl()).append("?currentPage=").append(movePage);
		
		if(frDTO.getKeyword() !=null && !frDTO.getKeyword().isEmpty()){
			nextMark.append("&field=").append(frDTO.getField())
			.append("&keyword=").append(frDTO.getKeyword());
		}//end if
		nextMark.append("'>&gt;&gt;").append("</a> ]");
	}//end if
	
	pagination.append(prevMark).append(" ... ").append(pageLink)
	.append(" ... ").append(nextMark);
	
	
	return pagination.toString();
}//pagination



		
		
}//class
