package kr.co.sist.admin.notice;

import java.io.BufferedReader;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class NoticeDAO {
	private static NoticeDAO nDAO;
	private NoticeDAO() {
		
	}
	
	public static NoticeDAO getInstance() {
		if(nDAO == null) {
			nDAO = new NoticeDAO();
		}
		return nDAO;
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
					"select notice_num from notice	"); 
			if(!"".equals(search)) {
				sqlStr.append("	where instr(notice_title,?) != 0	");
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
	
	public List<NoticeDTO> selectNoticeList(String search, int fpage, int lpage) throws SQLException {
		List<NoticeDTO> list = new ArrayList<NoticeDTO>();
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		
		try {
			con = db.getConn();
			
			StringBuilder sqlStr = new StringBuilder();
			sqlStr.append("	select notice_num,	notice_title,	notice_date, notice_modify_date")
				  .append("	from	")
				  .append("	(select n.notice_num,	n.notice_title,	n.notice_date, n.notice_modify_date, row_number() over(order by n.notice_date desc) rnum")
				  .append("	from notice n	");
			if(!search.isEmpty()) {
				sqlStr.append("	where instr(notice_title,?) != 0	");
			}
				  
			sqlStr.append("	)	");
			sqlStr.append("	where rnum between ? and ?	");
			
			pstmt = con.prepareStatement(sqlStr.toString());
			
			int index = 0;
			if(!search.isEmpty()) {
				pstmt.setString(++index, search);
			}
			
			pstmt.setInt(++index, fpage);
			pstmt.setInt(++index, lpage);
			
			rs = pstmt.executeQuery();
			
			NoticeDTO ndto = null;
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
			Date modifyDate = null; 
			while(rs.next()) {
				ndto=new NoticeDTO();
				ndto.setNum(rs.getInt("notice_num"));
				ndto.setTitle(rs.getString("notice_title"));
				ndto.setDate(sdf.format(rs.getDate("notice_date")));
				modifyDate = rs.getDate("notice_modify_date");
				if(modifyDate != null) {
					ndto.setModify_date(sdf.format(modifyDate));
				}
				list.add(ndto);
			}
			
		}finally {
			db.dbClose(rs, pstmt, con);
		}
		
		return list;
	}
	
	public NoticeDTO selectNotice(int num) throws SQLException {
		NoticeDTO ndto = null;
		
		DbConn db = DbConn.getInstance("jdbc/dbcp");
		
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		PreparedStatement pstmt2 = null;
		ResultSet rs2 = null;
		
		try {
			con = db.getConn();
			
			StringBuilder select = new StringBuilder();
			select.append("	select notice_num,	notice_title,	notice_date, notice_modify_date, notice_contents	")
				  .append("	from notice	")
			      .append("	where notice_num = ?	");
			
			pstmt = con.prepareStatement(select.toString());
			
			pstmt.setInt(1, num);
			rs = pstmt.executeQuery();
			if(rs.next()) {
				SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
				ndto=new NoticeDTO();
				ndto.setNum(rs.getInt("notice_num"));
				String date = sdf.format(rs.getDate("notice_date"));
				ndto.setDate(date);
				Date modifyDate = rs.getDate("notice_modify_date");
				if(modifyDate != null) {
					ndto.setModify_date(sdf.format(modifyDate));
				}
				ndto.setTitle(rs.getString("notice_title"));
				
				//clob 가져오기
//				BufferedReader br = null;
//				StringBuilder content = new StringBuilder();
//				try {
//					br = new BufferedReader(rs.getClob("notice_contents").getCharacterStream());
//					String readLine = "";
//					while ((readLine = br.readLine()) != null) {
//						content.append(readLine).append("\n");
//						
//					}
//					if(br != null) br.close();
//				} catch (IOException ie) {
//					ie.printStackTrace();
//				} catch(NullPointerException npe) {
//					npe.printStackTrace();
//				}
//				ndto.setContents(content.toString());
				ndto.setContents(rs.getString("notice_contents"));
				
				StringBuilder select2 = new StringBuilder();
				select2.append("select file_name	")
				.append("	from attachment_file	")
				.append("	where file_num = ?	");
				
				pstmt2 = con.prepareStatement(select2.toString());
				
				pstmt2.setInt(1, num);
				
				rs2 = pstmt2.executeQuery();
				while(rs2.next()) {
					String fileName = rs2.getString("file_name");
					if(fileName!=null && !fileName.isEmpty()) {
						ndto.getFileName().add(fileName);
					}
				}
			}
			
		}finally {
			db.dbClose(rs, pstmt, con);
			db.dbClose(rs2, pstmt2, null);
		}
		
		return ndto;
	}
	
	public void insertNotice(NoticeDTO nDTO) throws SQLException {
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		ResultSet rs = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String seq="SELECT seq_notice.nextval FROM dual";
			pstmt = con.prepareStatement(seq);
			rs = pstmt.executeQuery();
			int num = 0;
	        if(rs.next()) {
	            num = rs.getInt(1); // 뽑아낸 번호표 (예: 50)
	        }
	        rs.close();
	        pstmt.close();
	        
	        StringBuilder insertNotice = new StringBuilder();
	        insertNotice
	            .append(" INSERT INTO notice(notice_num, notice_title, notice_contents) ")
	            .append(" VALUES(?, ?, ?) ");
	        
	        pstmt = con.prepareStatement(insertNotice.toString());
			//바인드 변수 값 설정
	        pstmt.setInt(1, num);
			pstmt.setString(2, nDTO.getTitle());
			pstmt.setString(3, nDTO.getContents());
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
	        pstmt.close(); // 사용한 pstmt 닫기
	        
	        if(nDTO.getFileName() != null && !nDTO.getFileName().isEmpty()){
	            String insertFile = "INSERT INTO attachment_file(file_num, file_name) VALUES(?, ?)";
	            pstmt = con.prepareStatement(insertFile);
	            
	            for(String fName : nDTO.getFileName()) {
	                pstmt.setInt(1, num); // ★ 여기서도 아까 뽑은 번호(50)를 사용!
	                pstmt.setString(2, fName);
	                pstmt.executeUpdate(); // 파일 개수만큼 반복 실행
	            }
	        }
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
	
	public void insertFile(String fileName, int num) throws SQLException {
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertMember="insert into attachment_file(file_num, file_name) values(?,?)";
			pstmt = con.prepareStatement(insertMember);
			//바인드 변수 값 설정
			pstmt.setInt(1, num);
			pstmt.setString(2, fileName);
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
	
	public void updateNotice(NoticeDTO nDTO) throws SQLException {
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertNotice="update notice set notice_title = ?, notice_contents = ?, notice_modify_date = sysdate where notice_num = ?";
			pstmt = con.prepareStatement(insertNotice);
			//바인드 변수 값 설정
			pstmt.setString(1,nDTO.getTitle());
			pstmt.setString(2,nDTO.getContents());
			pstmt.setInt(3,nDTO.getNum());
			
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
			
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
	
	public void udpateFile(String preFileName, String modifyFileName) throws SQLException {
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			//쿼리문 생성객체 얻기
			String insertNotice="update attachment_file set file_name = ? where file_name = ?";
			pstmt = con.prepareStatement(insertNotice);
			//바인드 변수 값 설정
			pstmt.setString(1,modifyFileName);
			pstmt.setString(2,preFileName);
			
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
			
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}

	public void deleteNotice(int num) throws SQLException{//void -> int
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		PreparedStatement pstmt2 = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			
			//자식 먼저 지우기
			String deleteFile = "delete from attachment_file where file_num=?";
			pstmt2 = con.prepareStatement(deleteFile);
			pstmt2.setInt(1, num);
			
			pstmt2.executeUpdate();
			
			//쿼리문 생성객체 얻기
			String deleteNotice="delete from notice where notice_num=?";
			pstmt = con.prepareStatement(deleteNotice);
			//바인드 변수 값 설정
			pstmt.setInt(1, num);
			//쿼리문 수행 후 결과 얻기
			pstmt.executeUpdate();
			
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
			dbCon.dbClose(null, pstmt2, null);
		}
	}
	
	public void deleteFile(String fileName) throws SQLException{//void -> int
		DbConn dbCon = DbConn.getInstance("jdbc/dbcp");
		Connection con = null;
		PreparedStatement pstmt = null;
		try {
			//JNDI 사용 객체 생성
			//DBCP에서 DataSource 얻기
			//DataSource에서 connection 얻기
			con = dbCon.getConn();
			
			String deleteFile = "delete from attachment_file where file_name=?";
			pstmt = con.prepareStatement(deleteFile);
			pstmt.setString(1, fileName);
			
			pstmt.executeUpdate();
		} finally {
			//연결 끊기
			dbCon.dbClose(null, pstmt, con);
		}
	}
}
