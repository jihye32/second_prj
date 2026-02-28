package kr.co.sist.admin.review;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ReviewService {

	public int totalCount(int optionCode,String searchStr) {
		int cnt = 0;
		
		ReviewDAO rdao = ReviewDAO.getInstance();
		if(searchStr == null) searchStr = "";//검색한 기록이 없는 경우.
		try {
			cnt = rdao.selectTotalCount(optionCode,searchStr);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cnt;
	}
	
	public List<ReviewDTO> searchReview(int optionCode, String searchStr, int fpage, int lpage){//String, int, int
		ReviewDAO fdao = ReviewDAO.getInstance();
		if(searchStr == null) searchStr = "";
		List<ReviewDTO> list = new ArrayList<ReviewDTO>();
		try {
			list = fdao.selectReviewList(optionCode, searchStr, fpage, lpage);
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	public List<RestareaDTO> searchRestarea(){
		ReviewDAO fdao = ReviewDAO.getInstance();
		List<RestareaDTO> list = new ArrayList<RestareaDTO>();
		try {
			list = fdao.selectRestarea();
			
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	public ReviewDTO searchDetailReview(int num){
		ReviewDTO rdto = new ReviewDTO();
		ReviewDAO rdao = ReviewDAO.getInstance();
		try {
			rdto = rdao.selectOneReview(num);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return rdto;
	}
	
	public boolean modify(ReviewDTO rdto){
		boolean flag = false;
		ReviewDAO rdao = ReviewDAO.getInstance();
		String hidden = rdto.getHidden_flag();
		if("Y".equals(hidden) || "y".equals(hidden)) {
			rdto.setHidden_flag("N");
		}else {
			rdto.setHidden_flag("Y");
		}
		try {
			 rdao.updateHidden(rdto);
			 flag =true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	

	
}
