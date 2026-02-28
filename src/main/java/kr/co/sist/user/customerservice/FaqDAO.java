package kr.co.sist.user.customerservice;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class FaqDAO {
	
private static FaqDAO faqDAO;
	
	
private FaqDAO() {
		
	}
	
	public static FaqDAO getInstance() {
		if(faqDAO==null) {
			faqDAO=new FaqDAO();
		}//end if
		
		return faqDAO;
	}//getInstance
	

	/**
	 * 자주 묻는 질문 전체 리스트
	 * @return
	 * @throws SQLException
	 */
	public List<FaqDTO> selectAllFaq() throws SQLException {
		DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
		FaqDTO faqDTO=null;
			List<FaqDTO> list=new ArrayList<FaqDTO>();
			Connection con=null;
			PreparedStatement pstmt=null;
			ResultSet rs=null;
			
			try {
			//1.JNDI사용객체 생성
			
			//2.DataSource 얻기
			
			//3.Connection 얻기
			con=dbCon.getConn();
			//4.쿼리문 생성객체 얻기
			StringBuilder selectAllFaq=new StringBuilder();
			selectAllFaq
			.append("	select faq_num,question,answer	")
			.append("	from faq		")
			.append("	order by faq_date desc	");
			pstmt=con.prepareStatement(selectAllFaq.toString());
			//5.바인드 변수 값 설정
		
			//6.조회결과 얻기
			rs=pstmt.executeQuery();
			
			
			
			 while(rs.next()) {  
faqDTO=new FaqDTO();
faqDTO.setNum(rs.getInt("faq_num"));
faqDTO.setQuestion(rs.getString("question"));
faqDTO.setAnswer(rs.getString("answer"));
list.add(faqDTO);
				 
		        }
			
		}finally {
			dbCon.dbClose(rs, pstmt, con);
			
		}//end finally
			return list;
			
		}//selectAllFaq
	
	/**
	 * 해당하는 게시물 수 카운트
	 * @param rDTO
	 * @return
	 * @throws SQLException
	 */
	public int selectTotalCnt(FaqRangeDTO frDTO)throws SQLException{
		int totalCnt=0;
		
		DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
		
		Connection con=null;
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		
		try {
		//1.JNDI사용객체 생성
		
		//2.DataSource 얻기
		
		//3.DataSource에서 Connection 얻기
		
			con=dbCon.getConn();
		//4.쿼리문 생성 객체 얻기
			//검색키워드가 없다면 모든 글을 총 개수 검색
			StringBuilder selectTotal=new StringBuilder();
			selectTotal.append("select count(*) faq_num from faq ")	;
			//다이나믹 쿼리:검색 키워드가 있다면 검색 키워드에 해당하는 글의 개수 검색
			if(frDTO.getKeyword()!=null && !frDTO.getKeyword().isEmpty()) {
				selectTotal
				.append("	where instr( 	")
				.append(	frDTO.getFieldStr()	)
				.append("	,?) !=0	");
			}//end if
			
			pstmt=con.prepareStatement(selectTotal.toString());
		//5.바인드변수 값 설정
			if(frDTO.getKeyword()!=null && !frDTO.getKeyword().isEmpty()) {
				pstmt.setString(1, frDTO.getKeyword());
			}//end if
			
		//6.쿼리문 수행 결과 얻기
			
			rs=pstmt.executeQuery();
			
			if(rs.next()) {
				totalCnt=rs.getInt("faq_num");
				
			}//end if
			
			
		}finally {
		//7.연결 끊기
		dbCon.dbClose(rs, pstmt, con);
		}//end finally
		
		return totalCnt;
		
	}//selectId
	
	
	/**
	 * 자주 묻는 질문 검색
	 * @param rDTO
	 * @return
	 * @throws SQLException
	 */
	public List<FaqDTO>selectRangeBoard(FaqRangeDTO frDTO) throws SQLException{
		List<FaqDTO>list=new ArrayList<FaqDTO>();
		
		DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
		
		Connection con=null;
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		
		try {
			//1.JNDI사용객체 생성
			
			//2.DataSource 얻기
			
			//3.Connection 얻기
			con=dbCon.getConn();
			//4.쿼리문 생성객체 얻기
			
			//날짜 내림차순으로 정렬은 하지만 날짜를 셀렉하진않음
			StringBuilder selectFaq=new StringBuilder();
			selectFaq
			.append("	select faq_num,question,answer	")
			.append("	from		(select faq_num,question,answer,		")
			.append("	row_number()over(order by faq_date desc) rnum		")
			.append("		from faq		");
			//dynamic query
			if(frDTO.getKeyword()!=null && !frDTO.getKeyword().isEmpty()) {
				selectFaq
				.append("	where instr( 	")
				.append(	frDTO.getFieldStr()	)
				.append("	,?) !=0	");//검색어가 존재할 때
			}//end if
			selectFaq
			.append(")	where rnum between ? and ?		");
			
			pstmt=con.prepareStatement(selectFaq.toString());
			//5.바인드 변수 값 설정
			if(frDTO.getKeyword()!=null && !frDTO.getKeyword().isEmpty()) {
				pstmt.setString(1, frDTO.getKeyword());
				pstmt.setInt(2, frDTO.getStartNum());
				pstmt.setInt(3, frDTO.getEndNum());
				
			}else {
				pstmt.setInt(1, frDTO.getStartNum());
				pstmt.setInt(2, frDTO.getEndNum());
			}
			//6.조회결과 얻기
			FaqDTO faqDTO=null;
			rs=pstmt.executeQuery();
			
			while(rs.next()) {
				faqDTO=new FaqDTO();
				faqDTO.setNum(rs.getInt("faq_num"));
				faqDTO.setQuestion(rs.getString("question"));
				faqDTO.setAnswer(rs.getString("answer"));
				
				
				
				list.add(faqDTO);
			}//end while
			
			//num,title,input_date,cnt,id
			
		}finally {
			dbCon.dbClose(rs, pstmt, con);
			
		}//end finally
		return list;
	}//selectRangeBoard
	
	
	
	
	
	
	
}//class
