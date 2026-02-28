package kr.co.sist.admin.login;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import kr.co.sist.DBConnection.DbConn;

public class LoginDAO {
	private static LoginDAO lDAO;
	private LoginDAO() {
	}
	public static LoginDAO getInstance() {
		if(lDAO == null) {
			lDAO = new LoginDAO();
		}
		return lDAO;
	}
	
	public boolean selectLoginInfo1122(String id, String pass) throws SQLException {
		boolean chk = false;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			String selectInfo = "select admin_id, admin_pass from admin_info where admin_id = ? and admin_pass=?";
			pstmt = con.prepareStatement(selectInfo);
			pstmt.setString(1, id);
			pstmt.setString(2, pass);
			
			rs = pstmt.executeQuery();
			
			chk = rs.next();
			
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return chk;
	}
	public boolean selectLoginInfo(String id, String pass) throws SQLException{//String
		boolean chk = false;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append(
					"select admin_id, admin_pass from admin_info where admin_id = ? and admin_pass=?"); 
			
			pstmt = con.prepareStatement(sqlStr.toString());

			pstmt.setString(1, id);
			pstmt.setString(2, pass);
			
			rs = pstmt.executeQuery();
			
			chk = rs.next();
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		
		return chk;
	}
}
