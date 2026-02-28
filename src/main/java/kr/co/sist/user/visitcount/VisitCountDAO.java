package kr.co.sist.user.visitcount;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import kr.co.sist.DBConnection.DbConn;


public class VisitCountDAO {
	private static VisitCountDAO vcDAO;

	private VisitCountDAO() {

	}// VisitCountDAO

	public static VisitCountDAO getInstance() {
		if (vcDAO == null) {
			vcDAO = new VisitCountDAO();
		} // end if
		return vcDAO;
	}// getInstance
	
	public void insertVisitCount(String ip) throws SQLException {
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;

		try {
			// 1.JNDI 사용객체 생성
			// 2.DataSource 얻기
			// 3.Connection 얻기
			con = dbCon.getConn();

			// 4.쿼리문 생성 객체 얻기
			String insertVisitCount = "INSERT INTO VISITOR_HISTORY (VISITOR_NUM, VISITOR_IP, VISITOR_DATE) SELECT NVL(MAX(VISITOR_NUM), 0) + 1, ?, SYSDATE FROM VISITOR_HISTORY  ";
			pstmt = con.prepareStatement(insertVisitCount);

			// 5.바인드 반수에 값 설정
			pstmt.setString(1, ip);
			// 6.조회 결과 얻기
			
			pstmt.executeUpdate();
			
		} finally {
			// 7.연결 끊기
			dbCon.dbClose(rs, pstmt, con);
		} // finally
	}// insertVisitCount
	
}// class
