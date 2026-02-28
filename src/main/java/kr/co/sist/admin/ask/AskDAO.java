package kr.co.sist.admin.ask;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class AskDAO {
	private static AskDAO aDAO;
	private AskDAO() {
		
	}
	public static AskDAO getInstance() {
		if(aDAO == null) {
			aDAO = new AskDAO();
		}
		return aDAO;
	}
	
	public int selectTotalCount(String search) throws SQLException {
		int cnt = 0;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append(
					"select ask_num from ask"); 
			if(!search.isEmpty()) {
				if("Y".equals(search)) {
					sqlStr.append("	where answer_contents is not null	");
				}else {
					sqlStr.append("	where answer_contents is null	");
				}
			}
			
			pstmt = con.prepareStatement(sqlStr.toString());

			rs = pstmt.executeQuery();
			
			while(rs.next()) {
				cnt++;
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		
		return cnt;
	}
	
	public List<AskDTO> selectAskList(String search, int fpage, int lpage) throws SQLException {
		List<AskDTO> list = new ArrayList<AskDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder();
			sqlStr.append("	select ask_num,	ask_title,	ask_date,	answer_contents,	user_id,	rest_area_name	")
				  .append("	from	")
				  .append("	(select a.ask_num,	a.ask_title,	a.ask_date,	a.answer_contents,	a.user_id, ra.rest_area_name, row_number() over(order by a.ask_date desc) rnum")
				  .append("	from ask a, rest_area_detail ra	")
				  .append("	where a.rest_area_code = ra.rest_area_code	");
			if(!search.isEmpty()) {
				if("Y".equals(search)) {
					sqlStr.append("	and a.answer_contents is not null	");
				}else {
					sqlStr.append("	and a.answer_contents is null	");
				}
			}
				  
			sqlStr.append("	)	");
			sqlStr.append("	where rnum between ? and ?	");
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			pstmt.setInt(1, fpage);
			pstmt.setInt(2, lpage);
			
			rs = pstmt.executeQuery();
			Date modifyDate = null;
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			AskDTO adto = null;
			while(rs.next()) {
				adto=new AskDTO();
				adto.setNum(rs.getInt("ask_num"));
				modifyDate = rs.getDate("ask_date");
				if(modifyDate != null) {
					adto.setAsk_date(sdf.format(modifyDate));
				}
				
				adto.setTitle(rs.getString("ask_title"));
				adto.setAnswer(rs.getString("answer_contents"));
				adto.setUser_id(rs.getString("user_id"));
				adto.setRest_area_name(rs.getString("rest_area_name"));
				list.add(adto);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return list;
	}
	
	public AskDTO selectAsk(int num) throws SQLException {
		AskDTO adto = null;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder select = new StringBuilder();
			select.append("select a.ask_num,	a.ask_title,	a.ask_contents,	a.ask_date,	a.answer_contents,	a.user_id, ra.rest_area_name")
			.append("	from ask a, rest_area_detail ra	")
			.append("	where a.rest_area_code = ra.rest_area_code and a.ask_num = ?");
			
			pstmt = con.prepareStatement(select.toString());
			
			pstmt.setInt(1, num);
			
			rs = pstmt.executeQuery();
			Date modifyDate = null;
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			if(rs.next()) {
				adto=new AskDTO();
				adto.setNum(rs.getInt("ask_num"));
				modifyDate = rs.getDate("ask_date");
				if(modifyDate != null) {
					adto.setAsk_date(sdf.format(modifyDate));
				}
				adto.setTitle(rs.getString("ask_title"));
				adto.setAsk(rs.getString("ask_contents"));
				adto.setAnswer(rs.getString("answer_contents"));
				adto.setUser_id(rs.getString("user_id"));
				adto.setRest_area_name(rs.getString("rest_area_name"));
			}
			
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		return adto;
	}
	
	public void update(AskDTO adto) throws SQLException{//void -> int
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertMember="update ask set answer_date = sysdate, answer_contents=? where ask_num = ?";
			pstmt = con.prepareStatement(insertMember);
			//바인드 변수 값 설정
			pstmt.setString(1,adto.getAnswer());
			pstmt.setInt(2,adto.getNum());
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
	
	public void delete(int num) throws SQLException{//void -> int
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertMember="delete from ask where ask_num=?";
			pstmt = con.prepareStatement(insertMember);
			//바인드 변수 값 설정
			pstmt.setInt(1, num);
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
}
