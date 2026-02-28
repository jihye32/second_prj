package kr.co.sist.user.review;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class ReviewListDAO {
	private static ReviewListDAO rlDAO;
	
	private ReviewListDAO() {
		
	}// ReviewListDAO
	
	public static ReviewListDAO getInstance() {
		if(rlDAO == null) {
			rlDAO = new ReviewListDAO();
		}// end if
		
		return rlDAO;
	}// getInstance
	
	public List<ReviewListDTO> selectAllReview(ReviewRangeDTO rDTO) throws SQLException{
	      List<ReviewListDTO> list = new ArrayList<ReviewListDTO>();
	      
	      DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
	      Connection con = null;
	      PreparedStatement pstmt=null;
	      ResultSet rs = null;
	      
	      try {
	      // 1.JNDI 사용객체 생성
	      // 2.DataSource 얻기
	      // 3.Connection 얻기
	         con = dbCon.getConn();
	      // 4.쿼리문 생성 객체 얻기
	         StringBuilder selectREVIEW = new StringBuilder();
	         selectREVIEW
	         .append("SELECT HIDDEN_FLAG, REVIEW_NUM, REVIEW_CONTENTS, REVIEW_DATE, REST_AREA_CODE, REST_AREA_NAME ")
	         .append("FROM(select REVIEW.HIDDEN_FLAG HIDDEN_FLAG, REVIEW.REVIEW_NUM REVIEW_NUM, REVIEW.REVIEW_CONTENTS REVIEW_CONTENTS, REVIEW.REVIEW_DATE REVIEW_DATE, REVIEW.REST_AREA_CODE REST_AREA_CODE, rad.REST_AREA_NAME REST_AREA_NAME,ROW_NUMBER() OVER (ORDER BY REVIEW_DATE DESC) rnum from REVIEW REVIEW, REST_AREA_DETAIL rad where REVIEW.REST_AREA_CODE=rad.REST_AREA_CODE and USER_ID=? ");

	         // dynamic query : 검색 키워드가 있다면 검색 키워드에 해당하는 글의 개수 검색
	         if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {
	            selectREVIEW.append(" and instr(").append(rDTO.getFieldStr()).append(",?) != 0");
	         } // end if
	         selectREVIEW.append(" ) where rnum between ? and ?   ");
	         pstmt = con.prepareStatement(selectREVIEW.toString());
	         
	      // 5.바인드 반수에 값 설정
	         int pstmtIdx = 0;
	         pstmt.setString(++pstmtIdx, rDTO.getId());
	         if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {
	            pstmt.setString(++pstmtIdx, rDTO.getKeyword());
	         }// end if
	         pstmt.setInt(++pstmtIdx, rDTO.getStartNum());
	         pstmt.setInt(++pstmtIdx, rDTO.getEndNum());

	      // 6.조회 결과 얻기
	         ReviewListDTO rlDTO = null;
	         rs = pstmt.executeQuery();
	         while(rs.next()) {
	            rlDTO = new ReviewListDTO();
	            rlDTO.setReview_num(rs.getInt("REVIEW_NUM"));
	            rlDTO.setReview_contents(rs.getString("REVIEW_CONTENTS"));
	            rlDTO.setReview_date(rs.getDate("REVIEW_DATE"));
	            rlDTO.setRest_area_code(rs.getInt("REST_AREA_CODE"));
	            rlDTO.setRest_area_name(rs.getString("REST_AREA_NAME"));
	            rlDTO.setHidden_flag(rs.getNString("HIDDEN_FLAG"));
	            list.add(rlDTO);
	         }// end while
	         
	         
	      } finally {
	         // 7.연결 끊기
	         dbCon.dbClose(rs, pstmt, con);
	      }// finally
	      
	      return list;
	   }// selectAllReview
	
	public int selectReviewTotalCnt(ReviewRangeDTO rDTO) throws SQLException {
		int totalCnt = 0;

		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");

		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		try {

			// 1.JNDI 사용 객체 생성
			// 2.DataSource 얻기
			// 3.DataSource에서 Connection 얻기
			con = dbCon.getConn();
			// 4.쿼리문 생성 객체 얻기

			// 검색 키워드가 없다면 모든 글의 총 개수를 검색.
			StringBuilder selectTotal = new StringBuilder();
			selectTotal.append(" select count(*) cnt from REVIEW where user_id=? ");
			// dynamic query : 검색 키워드가 있다면 검색 키워드에 해당하는 글의 개수 검색
			if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {
				selectTotal.append(" and instr(").append(rDTO.getFieldStr()).append(",?) != 0");
			} // end if

			pstmt = con.prepareStatement(selectTotal.toString());
			// 5.바인드변수 값 설정
			pstmt.setString(1, rDTO.getId());
			if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {
				pstmt.setString(2, rDTO.getKeyword());
			} // end if

			// 6.쿼리문 수행 후 결과 얻기
			rs = pstmt.executeQuery();
			if (rs.next()) {
				totalCnt = rs.getInt("cnt");
			} // end if
		} finally {
			// 7.연결 끊기
			dbCon.dbClose(rs, pstmt, con);
		} // end finally
		return totalCnt;
	}// selectReviewTotalCnt
	
}// class
