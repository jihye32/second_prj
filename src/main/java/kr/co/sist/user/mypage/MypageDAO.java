package kr.co.sist.user.mypage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import kr.co.sist.DBConnection.DbConn;

public class MypageDAO {
	
	
private static MypageDAO myPageDAO;
	
	
	private MypageDAO() {
			
		}
		
		public static MypageDAO getInstance() {
			if(myPageDAO==null) {
				myPageDAO=new MypageDAO();
			}//end if
			
			return myPageDAO;
		}//getInstance
		
		
		public MypageDTO selectMypage(String id) throws SQLException {
			MypageDTO myPageDTO=null;
			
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
			StringBuilder selectIdDup=new StringBuilder();
			selectIdDup
			.append("	select user_id,name,birth,tel,phone,email,gender,postcode,address,address_detail	")
			.append("	from user_info		")
			.append("	where user_id=?	");
			pstmt=con.prepareStatement(selectIdDup.toString());
			//5.바인드 변수 값 설정
			pstmt.setString(1, id);
		
			//6.조회결과 얻기
			rs=pstmt.executeQuery();
			
			 if (rs.next()) {  
		         myPageDTO=new MypageDTO();
				 
		myPageDTO.setId(rs.getString("user_id"));
		myPageDTO.setName(rs.getString("name"));
		myPageDTO.setBirth(rs.getDate("birth"));
		myPageDTO.setTel(rs.getString("tel"));
		myPageDTO.setPhone(rs.getString("phone"));
		myPageDTO.setEmail(rs.getString("email"));
		myPageDTO.setGender(rs.getString("gender"));
		myPageDTO.setZipcode(rs.getString("postcode"));
		myPageDTO.setAddr(rs.getString("address"));
		myPageDTO.setAddrDetail(rs.getString("address_detail"));
		         
		        }//end if
			
		}finally {
			dbCon.dbClose(rs, pstmt, con);
			
		}//end finally
			
			return myPageDTO;//값이 있으면 true반환(가입불가)/값 없으면 false반환(가입가능)
			
			
		}//selectMypage
		
		
		public void updateMypage(MypageDTO myPageDTO,String id)throws SQLException{
			DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
					
					Connection con=null;
					PreparedStatement pstmt=null;
					try {
					//1.JNDI사용객체 생성
					
					//2.DataSource 얻기
					
					//3.DataSource에서 Connection 얻기
					
						con=dbCon.getConn();
					//4.쿼리문 생성 객체 얻기
						//아이디랑 생일은 변경 불가
						StringBuilder updateMypage=new StringBuilder();
						updateMypage
						.append(" update user_info ")
						.append(" set user_pass=?, name=?, tel=?,phone=?,email=?,gender=?,postcode=?,address=?,address_detail=?  ")
						.append(" where user_id=?  ");
						
						
						pstmt=con.prepareStatement(updateMypage.toString());
					//5.바인드변수 값 설정
						pstmt.setString(1, myPageDTO.getPass());//비번은 받아오진 않지만 업데이트할 때dto에 담음
						pstmt.setString(2,myPageDTO.getName());//이름
						pstmt.setString(3,myPageDTO.getTel());//이름
						pstmt.setString(4,myPageDTO.getPhone());//이름
						pstmt.setString(5,myPageDTO.getEmail());//이름
						pstmt.setString(6,myPageDTO.getGender());//이름
						pstmt.setString(7,myPageDTO.getZipcode());//이름
						pstmt.setString(8,myPageDTO.getAddr());//이름
						pstmt.setString(9,myPageDTO.getAddrDetail());//이름
						pstmt.setString(10, id);
						
						
					//6.쿼리문 수행 결과 얻기
						pstmt.executeUpdate();
						
					}finally {
					//7.연결 끊기
					dbCon.dbClose(null, pstmt, con);
					}//end finally
					
					
				}//updateMypage
		
		
		public String selectPass(String id) throws SQLException {
			String pass="";
			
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
			StringBuilder selectpass=new StringBuilder();
			selectpass
			.append("	select user_pass	")
			.append("	from user_info		")
			.append("	where user_id=?	");
			pstmt=con.prepareStatement(selectpass.toString());
			//5.바인드 변수 값 설정
			pstmt.setString(1, id);
		
			//6.조회결과 얻기
			rs=pstmt.executeQuery();
			
			 if (rs.next()) {  
				 pass=rs.getString("user_pass");
		         
		        }
			
		}finally {
			dbCon.dbClose(rs, pstmt, con);
			
		}//end finally
			
			return pass;
			
			
		}
				
		
		
		
		

}//class
