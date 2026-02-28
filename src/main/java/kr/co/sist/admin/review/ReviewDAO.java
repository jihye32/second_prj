package kr.co.sist.admin.review;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class ReviewDAO {
	private static ReviewDAO rDAO;
	private ReviewDAO() {
	}
	
	public static ReviewDAO getInstance() {
		if(rDAO == null) {
			rDAO = new ReviewDAO();
		}
		
		return rDAO;
	}
	
	public List<ReviewDTO> selectReviewList(int optionCode, String search, int pageFirstNum, int pageLastNum) throws SQLException{//String, int, int
		List<ReviewDTO> reviewList = new ArrayList<ReviewDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		PreparedStatement pstmt2 = null;
		ResultSet rs2 = null;
		
		try {
			con = db.getConn();
			//리뷰 이미지 review_pic 테이블에 들거가 있음 6	/resource/images/review/스크린샷 2025-12-02 153821.png
			StringBuilder sqlStr = new StringBuilder();
			sqlStr.append("	select review_num, review_rate, review_contents, review_date, hidden_flag, user_id, rest_area_name, name	")
				  .append("	from	")
				  .append("	(select r.review_num, r.review_rate, r.review_contents, r.review_date, r.hidden_flag, r.user_id, ra.rest_area_name, row_number() over(order by r.review_date desc) rnum, ui.name")
				  .append("	from review r, rest_area_detail ra, user_info ui	")
				  .append("	where r.rest_area_code = ra.rest_area_code	and ui.user_id = r.user_id	");
			if(optionCode != 0) {
				sqlStr.append("	and ra.rest_area_code = ?	");
			}
			if(!search.isEmpty()) {
				 sqlStr.append("	and instr(r.review_contents,?) != 0	");
			}
				  
			sqlStr.append("	)	");
			sqlStr.append("	where rnum between ? and ?	");
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			int index = 0;
			if(optionCode != 0) {
				pstmt.setInt(++index, optionCode);
			}
			if(!"".equals(search)) {
				pstmt.setString(++index, search);
			}
			pstmt.setInt(++index, pageFirstNum);
			pstmt.setInt(++index, pageLastNum);
			
			rs = pstmt.executeQuery();
			
			String img_pic = "select review_img from review_pic where review_num =?";
			pstmt2 = con.prepareStatement(img_pic);
			
			
			ReviewDTO rDTO = null;
			Date modifyDate = null;
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			while(rs.next()) {
				rDTO = new ReviewDTO();
				rDTO.setNum(rs.getInt("review_num"));
				rDTO.setContents(rs.getString("review_contents"));
				rDTO.setRest_area_name(rs.getString("rest_area_name"));
				modifyDate = rs.getDate("review_date");
				if(modifyDate != null) {
					rDTO.setDate(sdf.format(modifyDate));
				}
				rDTO.setHidden_flag(rs.getString("hidden_flag"));
				rDTO.setRate(rs.getDouble("review_rate"));
				rDTO.setUser_id(rs.getString("user_id"));
				rDTO.setUser_name(rs.getString("name"));
				
				
				pstmt2.setInt(1, rDTO.getNum());
				rs2 = pstmt2.executeQuery();
				if(rs2.next()) {
					rDTO.setImg(rs2.getString("review_img"));
				}
				
				reviewList.add(rDTO);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
			db.dbClose(rs2, pstmt2, null);
		}
		
		return reviewList;
	}
	
	public List<RestareaDTO> selectRestarea() throws SQLException{
		List<RestareaDTO> restareaList = new ArrayList<RestareaDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder();
			sqlStr.append("	select rest_area_code, rest_area_name	")
			.append("	from rest_area_detail	");
				 
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			rs = pstmt.executeQuery();
			
			RestareaDTO rDTO = null;
			
			while(rs.next()) {
				rDTO = new RestareaDTO();
				rDTO.setRest_area_code(rs.getInt("rest_area_code"));
				rDTO.setRest_area_name(rs.getString("rest_area_name"));
				restareaList.add(rDTO);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return restareaList;
	}
	
	public int selectTotalCount(int optionCode, String search) throws SQLException{//String
		int cnt = 0;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder();
			sqlStr.append("	select review_num	")
				  .append("	from review	");
			if(optionCode != 0) {
				sqlStr.append("	where rest_area_code = ?	");
			}
			if(!search.isEmpty()) {
				if(optionCode == 0) {
					sqlStr.append("	where	");
				}else {
					sqlStr.append("	and	");
				}
				 sqlStr.append("	instr(review_contents,?) != 0	");
			}
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			int index = 0;
			if(optionCode != 0) {
				pstmt.setInt(++index, optionCode);
			}
			if(!"".equals(search)) {
				pstmt.setString(++index, search);
			}
			
			rs = pstmt.executeQuery();
			
			while(rs.next()) {
				cnt++;
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		
		return cnt;
	}
	
	public ReviewDTO selectOneReview(int num) throws SQLException{
		ReviewDTO rdto = null;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		PreparedStatement pstmt2 = null;
		ResultSet rs2 = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append("	select review_num, review_rate, review_contents, review_date, hidden_flag, user_id, rest_area_name, name	")
			  .append("	from	")
			  .append("	(select r.review_num, r.review_rate, r.review_contents, r.review_date, r.hidden_flag, r.user_id, ra.rest_area_name, ui.name")
			  .append("	from review r, rest_area_detail ra, user_info ui	")
			  .append("	where r.rest_area_code = ra.rest_area_code and ui.user_id = r.user_id and review_num = ?)	");
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			pstmt.setInt(1, num);
			
			rs = pstmt.executeQuery();
			
			String img_pic = "select review_img from review_pic where review_num =?";
			pstmt2 = con.prepareStatement(img_pic);
			Date modifyDate = null;
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			if(rs.next()) {
				rdto=new ReviewDTO();
				rdto.setNum(rs.getInt("review_num"));
				rdto.setContents(rs.getString("review_contents"));
				rdto.setRate(rs.getDouble("review_rate"));
				modifyDate = rs.getDate("review_date");
				if(modifyDate != null) {
					rdto.setDate(sdf.format(modifyDate));
				}
				rdto.setHidden_flag(rs.getString("hidden_flag"));
				rdto.setRest_area_name(rs.getString("rest_area_name"));
				rdto.setUser_id(rs.getString("user_id"));
				rdto.setUser_name(rs.getString("name"));

				
				pstmt2.setInt(1, rdto.getNum());
				rs2 = pstmt2.executeQuery();
				if(rs2.next()) {
					rdto.setImg(rs2.getString("review_img"));
				}
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		return rdto;
	}
	
	public void updateHidden(ReviewDTO rdto) throws SQLException{//void -> int
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertMember="update review set hidden_flag = ? where review_num = ?";
			pstmt = con.prepareStatement(insertMember);
			
			pstmt.setString(1, rdto.getHidden_flag());
			pstmt.setInt(2, rdto.getNum());
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}

}
