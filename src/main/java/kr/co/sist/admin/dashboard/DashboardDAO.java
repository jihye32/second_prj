package kr.co.sist.admin.dashboard;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.format.TextStyle;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

import kr.co.sist.DBConnection.DbConn;

public class DashboardDAO {
	private static DashboardDAO dDAO;
	private DashboardDAO() {
	}
	public static DashboardDAO getInstance() {
		if(dDAO == null) {
			dDAO = new DashboardDAO(); 
		}
		return dDAO;
	}
	
	public int selectTodayVisitor() throws SQLException {
		int cnt = 0;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append("	select count(visitor_num) cnt from visitor_history	")
			.append("	where visitor_date between ? and ?	"); 
			
			pstmt = con.prepareStatement(sqlStr.toString());
			LocalDate localToday = LocalDate.now();
			Date today = Date.valueOf(localToday);
			LocalDate localTomorrow = localToday.plusDays(1);
			Date tomorrow = Date.valueOf(localTomorrow);
			pstmt.setDate(1, today);
			pstmt.setDate(2, tomorrow);
			
			rs = pstmt.executeQuery();
			if(rs.next()) {
				cnt=rs.getInt("cnt");
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return cnt;
	}
	public int selectYesterDayVisitor() throws SQLException {
		int cnt = 0;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append("	select count(visitor_num) cnt from visitor_history	")
			.append("	where visitor_date between ? and ?	"); 
			
			pstmt = con.prepareStatement(sqlStr.toString());

			LocalDate localToday = LocalDate.now();
			LocalDate localYesterDay = localToday.minusDays(1);
			Date today = Date.valueOf(localToday);
			Date yesterday = Date.valueOf(localYesterDay);
			pstmt.setDate(1, yesterday);
			pstmt.setDate(2, today);
			
			rs = pstmt.executeQuery();
			
			if(rs.next()) {
				cnt=rs.getInt("cnt");
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return cnt;
	}
	public List<VisitorDTO> selectWeekVisitor() throws SQLException{
		List<VisitorDTO> list = new ArrayList<VisitorDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr=new StringBuilder();
			sqlStr.append("	select to_date(visitor_date,'yy-mm-dd') vdate, count(visitor_num) cnt")
			.append("	from visitor_history	")
			.append("	where visitor_date >= ? AND visitor_date < ?	")
			.append("	group by to_date(visitor_date,'yy-mm-dd')	")
			.append("	order by to_date(visitor_date,'yy-mm-dd') asc	");
			
			pstmt = con.prepareStatement(sqlStr.toString());
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
			LocalDate today = LocalDate.now();

			// 2. 지난주 날짜 계산 로직
			// 오늘 날짜에서 1주를 뺀 뒤, 그 주의 '월요일'로 맞춥니다.
			LocalDate lastWeekMonday = today.minusWeeks(1).with(DayOfWeek.MONDAY);

			// 지난주 월요일에서 6일을 더해 '일요일'을 구합니다.
			LocalDate thisWeekMonday = lastWeekMonday.plusWeeks(1);

			// 3. DB 쿼리에 넣기 위해 java.sql.Date로 변환 (PreparedStatement 사용 시)
			Date sqlStartDate = Date.valueOf(lastWeekMonday);
			Date sqlEndDate = Date.valueOf(thisWeekMonday);
			
			pstmt.setString(1, sdf.format(sqlStartDate));
			pstmt.setString(2, sdf.format(sqlEndDate));
			
			rs = pstmt.executeQuery();
			
			
			VisitorDTO vDTO=null;
			while(rs.next()) {
				vDTO = new VisitorDTO();
				vDTO.setDayVisitor(rs.getInt("cnt"));
				Date sqlDate = rs.getDate("vdate");
				LocalDate date = sqlDate.toLocalDate();
				int weeked=date.getDayOfWeek().getValue();
				vDTO.setWeekNum(weeked-1);
				list.add(vDTO);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		return list;
	}
	
	public List<JoinUserDTO> selectJoinUser() throws SQLException{
		List<JoinUserDTO> list = new ArrayList<JoinUserDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr=new StringBuilder();
			sqlStr.append("	select	")
			.append("    to_char(join_date, 'yyyy') || '-' || to_char(join_date, 'q') as quarter,	")
			.append("    to_char(join_date, 'yyyyq') as sort_key,	")
			.append("    count(*) as cnt	")
			.append("	from user_info	")
			.append("	where join_date >= add_months(trunc(sysdate, 'q'), -12)	")
			.append("	and join_date <  add_months(trunc(sysdate, 'q'), 0)	")
			.append("	group by to_char(join_date, 'yyyy') || '-' || to_char(join_date, 'q'),	")
			.append("	to_char(join_date, 'yyyyq')	")
			.append("	order by sort_key asc	");

			pstmt = con.prepareStatement(sqlStr.toString());
			
			rs = pstmt.executeQuery();
			
			JoinUserDTO jDTO=null;
			while(rs.next()) {
				jDTO = new JoinUserDTO();
				jDTO.setQuarter(rs.getString("quarter"));
				jDTO.setJoinCnt(rs.getInt("cnt"));
				
				list.add(jDTO);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return list;
	}
	public JoinUserDTO selectThisQuarterJoinUser() throws SQLException{
		JoinUserDTO jDTO = new JoinUserDTO();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr=new StringBuilder();
			sqlStr.append("	select	")
			.append("    to_char(join_date, 'yyyy') || '-' || to_char(join_date, 'q') as quarter,	")
			.append("    to_char(join_date, 'yyyyq') as sort_key,	")
			.append("    count(*) as cnt	")
			.append("	from user_info	")
			.append("	where join_date >= add_months(trunc(sysdate, 'q'), 0)	")
			.append("	and join_date <  add_months(trunc(sysdate, 'q'), 3)	")
			.append("	group by to_char(join_date, 'yyyy') || '-' || to_char(join_date, 'q'),	")
			.append("	to_char(join_date, 'yyyyq')	")
			.append("	order by sort_key asc	");

			pstmt = con.prepareStatement(sqlStr.toString());
			
			rs = pstmt.executeQuery();
			
			if(rs.next()) {
				
				jDTO.setQuarter(rs.getString("quarter"));
				jDTO.setJoinCnt(rs.getInt("cnt"));
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return jDTO;
	}
	
	public List<ReviewDTO> selectReviewAvg() throws SQLException{
		List<ReviewDTO> list = new ArrayList<ReviewDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr=new StringBuilder();
			sqlStr.append("select ra.line, avg(r.review_rate) rate	")
			.append("	from rest_area_detail ra, review r	")
			.append("	where ra.rest_area_code = r.rest_area_code	")
			.append("	group by line	");

			pstmt = con.prepareStatement(sqlStr.toString());
			
			rs = pstmt.executeQuery();
			ReviewDTO rDTO = null;
			while(rs.next()) {
				rDTO = new ReviewDTO();
				rDTO.setLine(rs.getString("line"));
				rDTO.setRate(rs.getDouble("rate"));
				
				list.add(rDTO);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return list;
	}
	
	public ReviewDTO selectMaxReview() throws SQLException{
		ReviewDTO rDTO = new ReviewDTO();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr=new StringBuilder();
			sqlStr.append("	select ra.rest_area_name, avg(r.review_rate) rate	")
					.append("	from review r, rest_area_detail ra	")
					.append("	where ra.rest_area_code = r.rest_area_code	")
					.append("	group by ra.rest_area_name	");

			pstmt = con.prepareStatement(sqlStr.toString());
			
			rs = pstmt.executeQuery();
			double rate = 0.0;
			String restArea = "";
			while(rs.next()) {
				if(rs.getDouble("rate") > rate) {
					rate = rs.getDouble("rate");
					restArea = rs.getString("rest_area_name");
				}
			}
			rDTO.setLine(restArea);
			rDTO.setRate(rate);
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return rDTO;
	}
}
