package kr.co.sist.user.review;

import java.sql.SQLException;
import java.util.List;



public class ReviewManageService {

    private static ReviewManageService instance;
    private ReviewManageDAO dao;

    private ReviewManageService(){
        dao = ReviewManageDAO.getInstance();
    }

    public static ReviewManageService getInstance(){
        if(instance == null){
            instance = new ReviewManageService();
        }
        return instance;
    }
    public int getSatisfiedReviewCount(int restAreaCode) {
	    try {
	        return dao.selectSatisfiedReviewCount(restAreaCode);
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return 0;
	}

    /* -----------------------------
       1. 페이징용 총 리뷰 개수
       ----------------------------- */
    public int selectReviewCount(int rest_area_code){
        return dao.selectReviewCount(rest_area_code);
    }

    /* -----------------------------
       2. 페이징된 리뷰 리스트
       ----------------------------- */
    
    public List<ReviewDTO> selectPagedReviewList(
            int restAreaCode, int start, int end, String sort){
        return dao.selectPagedReviewList(restAreaCode, start, end, sort);
    }

    /* -----------------------------
       기존 메서드들
       ----------------------------- */

    public ReviewDTO selectReview(int reviewNum){
        return dao.selectReview(reviewNum);
    }

    public int updateReview(ReviewDTO dto){
        return dao.updateReview(dto);
    }

    public int deleteReview(int reviewNum){
        return dao.deleteReview(reviewNum);
    }

    public String checkAuth(int reviewNum, String loginId){
        ReviewDTO dto = dao.selectReview(reviewNum);
        if(dto == null) return "NO";
        if(!dto.getUser_id().equals(loginId)) return "NO";
        return "OK";
    }
    /* -----------------------------
    리뷰 등록
    ----------------------------- */
    public int insertReview(ReviewDTO dto){

        if(dto == null){
            throw new IllegalArgumentException("리뷰 정보가 올바르지 않습니다.");
        }

        String content = dto.getReview_contents();

        // null 또는 공백
        if(content == null || content.trim().length() == 0){
            throw new IllegalArgumentException("리뷰는 공백으로 작성할 수 없습니다.");
        }

        // 길이 제한 (UTF-8 기준 한글 600자까지)
        if(content.trim().length() > 600){
            throw new IllegalArgumentException("리뷰는 최대 600자까지 입력 가능합니다.");
        }

        return dao.insertReview(dto);
    }

 
    /* -----------------------------
    리뷰 수정후 휴게소 코드 넘기기
    ----------------------------- */
    public String getRestAreaName(int restAreaCode) {
	    return ReviewManageDAO.getInstance().selectRestAreaName(restAreaCode);
	}

    /* -----------------------------
       휴게소 전체 리뷰 평균 별점
       ----------------------------- */
    public double selectAverageRating(int restAreaCode){
        return dao.selectAverageRating(restAreaCode);
    }

}
