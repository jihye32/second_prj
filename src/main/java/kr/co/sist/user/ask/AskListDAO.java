package kr.co.sist.user.ask;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class AskListDAO {
	
	private static AskListDAO alDAO;
	
	private AskListDAO() {
		
	}// AskListDAO
	
	public static AskListDAO getInstance() {
		if(alDAO == null) {
			alDAO = new AskListDAO();
		}// end if
			
		return alDAO;
	}// getInstance
	
	public List<AskListDTO> selectAllAsk(AskRangeDTO rDTO) throws SQLException{
		List<AskListDTO> list = new ArrayList<AskListDTO>();
		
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
			StringBuilder selectAsk = new StringBuilder();
			selectAsk
			.append("SELECT ASK_NUM, ASK_TITLE, ASK_CONTENTS, ASK_DATE, ANSWER_CONTENTS, REST_AREA_CODE, REST_AREA_NAME ")
			.append("FROM(select ask.ASK_NUM ASK_NUM, ask.ASK_TITLE ASK_TITLE, ask.ASK_CONTENTS ASK_CONTENTS, ask.ASK_DATE ASK_DATE, ask.ANSWER_CONTENTS ANSWER_CONTENTS, ask.REST_AREA_CODE REST_AREA_CODE, rad.REST_AREA_NAME REST_AREA_NAME,ROW_NUMBER() OVER (ORDER BY ASK_DATE DESC) rnum from ASK ask, REST_AREA_DETAIL rad where ask.REST_AREA_CODE=rad.REST_AREA_CODE and USER_ID=? ");

			// dynamic query : 검색 키워드가 있다면 검색 키워드에 해당하는 글의 개수 검색
			if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {
				selectAsk.append(" and instr(").append(rDTO.getFieldStr()).append(",?) != 0");
			} // end if
			selectAsk.append(" ) where rnum between ? and ?	");
			pstmt = con.prepareStatement(selectAsk.toString());
			
		// 5.바인드 반수에 값 설정
			int pstmtIdx = 0;
			pstmt.setString(++pstmtIdx, rDTO.getId());
			if (rDTO.getKeyword() != null && !rDTO.getKeyword().isEmpty()) {
				pstmt.setString(++pstmtIdx, rDTO.getKeyword());
			}// end if
			pstmt.setInt(++pstmtIdx, rDTO.getStartNum());
			pstmt.setInt(++pstmtIdx, rDTO.getEndNum());

		// 6.조회 결과 얻기
			AskListDTO adDTO = null;
			rs = pstmt.executeQuery();
			while(rs.next()) {
				adDTO = new AskListDTO();
				adDTO.setAskNum(rs.getInt("ASK_NUM"));
				adDTO.setAskTitle(rs.getString("ASK_TITLE"));
				adDTO.setAskDetail(rs.getString("ASK_CONTENTS"));
				adDTO.setInputDate(rs.getDate("ASK_DATE"));
				adDTO.setAnswerContents(rs.getString("ANSWER_CONTENTS"));
				adDTO.setRestAreaCode(rs.getInt("REST_AREA_CODE"));
				adDTO.setRestAreaName(rs.getString("REST_AREA_NAME"));
				list.add(adDTO);
			}// end while
			
			
		} finally {
			// 7.연결 끊기
			dbCon.dbClose(rs, pstmt, con);
		}// finally
		
		return list;
	}// selectAllAsk
	
	public int selectAskTotalCnt(AskRangeDTO rDTO) throws SQLException {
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
			selectTotal.append(" select count(*) cnt from ask where user_id=? ");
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
	}// selectBoardTotalCnt
}// class
