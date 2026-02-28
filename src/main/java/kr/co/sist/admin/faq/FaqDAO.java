package kr.co.sist.admin.faq;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class FaqDAO {
	private static FaqDAO fDAO;
	private FaqDAO() {
	}
	
	public static FaqDAO getInstance() {
		if(fDAO == null) {
			fDAO = new FaqDAO();
		}
		
		return fDAO;
	}
	
	public List<FaqDTO> selectFaqList(String search, int pageFirstNum, int pageLastNum) throws SQLException{//String, int, int
		List<FaqDTO> faqList = new ArrayList<FaqDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder();
			sqlStr.append("	select faq_num, question, faq_date, faq_modify_date from	")
			.append("	(select faq_num, question, faq_date, faq_modify_date, row_number() over(order by faq_date desc) rnum from faq	");
			if(!"".equals(search)) {
				sqlStr.append("	where instr(question,?) != 0	");
			}
			sqlStr.append(")");
			sqlStr.append("	where rnum between ? and ?	");
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			int index=0;
			if(!"".equals(search)) {
				pstmt.setString(++index, search);
			}
			pstmt.setInt(++index, pageFirstNum);
			pstmt.setInt(++index, pageLastNum);
			
			rs = pstmt.executeQuery();
			
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			Date modifyDate = null;
			while(rs.next()) {
				FaqDTO fdto = new FaqDTO();
				fdto.setNum(rs.getInt("faq_num"));
				fdto.setQuestion(rs.getString("question"));
				fdto.setInput_date(sdf.format(rs.getDate("faq_date")));
				modifyDate = rs.getDate("faq_modify_date");
				if(modifyDate != null) {
					fdto.setModify_date(sdf.format(modifyDate));
				}
				faqList.add(fdto);
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return faqList;
	}
	
	public int selectTotalCount(String search) throws SQLException{//String
		int cnt = 0;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append(
					"select faq_num from faq	"); 
			if(!"".equals(search)) {
				sqlStr.append("	where instr(question,?) != 0	");
			}
			
			pstmt = con.prepareStatement(sqlStr.toString());

			if(!"".equals(search)) {
				pstmt.setString(1, search);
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
	
	public void insert(FaqDTO fdto) throws SQLException{
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertMember="insert into faq(faq_num,question, answer) values(seq_faq.nextval,?,?)";
			pstmt = con.prepareStatement(insertMember);
			//바인드 변수 값 설정
			pstmt.setString(1, fdto.getQuestion());
			pstmt.setString(2, fdto.getAnswer());
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
	
	public FaqDTO selectOneFaq(int num) throws SQLException{
		FaqDTO fdto = new FaqDTO();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder(); 
			sqlStr.append("select faq_num, question, answer, faq_date, faq_modify_date from faq"); 
			sqlStr.append(" where faq_num = ?");
			
			pstmt = con.prepareStatement(sqlStr.toString());

			pstmt.setInt(1, num);
			
			rs = pstmt.executeQuery();
			
			Date modifyDate = null;
			if(rs.next()) {
				SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
				fdto.setNum(rs.getInt("faq_num"));
				fdto.setQuestion(rs.getString("question"));
				fdto.setAnswer(rs.getString("answer"));
				fdto.setInput_date(sdf.format(rs.getDate("faq_date")));
				modifyDate = rs.getDate("faq_modify_date");
				if(modifyDate != null) {
					fdto.setModify_date(sdf.format(modifyDate));
				}
			}
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		return fdto;
	}
	
	public void update(FaqDTO fdto) throws SQLException{//void -> int
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertMember="update faq set question = ?, answer=?, faq_modify_date=sysdate where faq_num = ?";
			pstmt = con.prepareStatement(insertMember);
			//바인드 변수 값 설정
			pstmt.setString(1,fdto.getQuestion());
			pstmt.setString(2,fdto.getAnswer());
			pstmt.setInt(3,fdto.getNum());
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
			String insertMember="delete from faq where faq_num=?";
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
