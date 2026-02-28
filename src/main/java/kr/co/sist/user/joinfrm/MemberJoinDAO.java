package kr.co.sist.user.joinfrm;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import kr.co.sist.DBConnection.DbConn;

public class MemberJoinDAO {

private static MemberJoinDAO mjDAO;
	
	private MemberJoinDAO() {
		
	}
	
	public static MemberJoinDAO getInstance() {
		if(mjDAO==null) {
			mjDAO=new MemberJoinDAO();
		}//end if
		
		return mjDAO;
	}//getInstance
	
	//회원을 새로 추가하는 메소드
	public void insertMember(MemberJoinDTO mjDTO) throws SQLException{
		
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
		StringBuilder insertMember=new StringBuilder();
		insertMember
		.append("	insert into user_info	")
		.append("	(user_id,user_pass,name,birth,tel,phone,email,gender,postcode,address,address_detail,join_date,delete_flag)		")
		.append("	values(?,?,?,?,?,?,?,?,?,?,?,?,?)	");
		pstmt=con.prepareStatement(insertMember.toString());
		//5.바인드 변수 값 설정
		
		
		pstmt.setString(1,mjDTO.getId());
		pstmt.setString(2,mjDTO.getUserPass());
		pstmt.setString(3,mjDTO.getName());
		pstmt.setDate(4,mjDTO.getBirth());
		pstmt.setString(5,mjDTO.getTel());
		pstmt.setString(6,mjDTO.getPhone());
		pstmt.setString(7,mjDTO.getEmail());
		pstmt.setString(8,mjDTO.getGender());
		pstmt.setString(9,mjDTO.getPostcode());
		pstmt.setString(10,mjDTO.getAddress());
		pstmt.setString(11,mjDTO.getAddressDetail());
		pstmt.setDate(12,mjDTO.getJoinDate());
		pstmt.setString(13,mjDTO.getDeleteFlag());
		
		//6.조회결과 얻기
		pstmt.executeUpdate();
		
		
	}finally {
		dbCon.dbClose(rs, pstmt, con);
		
	}//end finally
		
	}//insertMember
	
	
	//아이디 중복확인 메소드
	public boolean selectIdDup(String id) throws SQLException {
	DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
		
		Connection con=null;
		PreparedStatement pstmt=null;
		ResultSet rs=null;
		
		 boolean isDup = false; // 기본값: 중복되는 값 존재하지 않음, 가입 가능
		
		try {
		//1.JNDI사용객체 생성
		
		//2.DataSource 얻기
		
		//3.Connection 얻기
		con=dbCon.getConn();
		//4.쿼리문 생성객체 얻기
		StringBuilder selectIdDup=new StringBuilder();
		selectIdDup
		.append("	select user_id	")
		.append("	from user_info		")
		.append("	where user_id=?	");
		pstmt=con.prepareStatement(selectIdDup.toString());
		//5.바인드 변수 값 설정
		pstmt.setString(1, id);
	
		//6.조회결과 얻기
		rs=pstmt.executeQuery();
		
		 if (rs.next()) {  
	            // 값이 있으면 중복
	            isDup = true;
	        }
		
	}finally {
		dbCon.dbClose(rs, pstmt, con);
		
	}//end finally
		
		return isDup;//값이 있으면 true반환(가입불가)/값 없으면 false반환(가입가능)
		
	}//select
	
	
	
	
}
