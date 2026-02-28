package kr.co.sist.user.mypage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;

import kr.co.sist.DBConnection.DbConn;

public class AskDAO {

    private static AskDAO ad;

    private AskDAO() {
    }

    public static AskDAO getInstance() {
        if (ad == null) {
            ad = new AskDAO();
        }
        return ad;
    }

    private Connection getConn() throws Exception {
        Context ctx = new InitialContext();
        DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/dbcp");
        return ds.getConnection();
    }

    private void closeResources(ResultSet rs, PreparedStatement pstmt, Connection con) {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /**
     * 상세 조회 (userAskDetail.jsp용)
     */
    public AskDetailDTO selectAskDetail(int askNum) {
        AskDetailDTO dto = null;
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            con = getConn();

            StringBuilder selectQuery = new StringBuilder();
            selectQuery.append(" SELECT a.ask_title, a.ask_contents, ")
                       .append("        r.line, r.rest_area_name, ")
                       .append("        a.user_id, a.answer_contents, ")
                       .append("        a.rest_area_code, a.ask_num, a.ask_date ")
                       .append(" FROM   ask a ")
                       .append(" JOIN   rest_area_detail r ON a.rest_area_code = r.rest_area_code ")
                       .append(" WHERE  a.ask_num = ? ");

            pstmt = con.prepareStatement(selectQuery.toString());
            pstmt.setInt(1, askNum);

            rs = pstmt.executeQuery();

            if (rs.next()) {
                dto = new AskDetailDTO(
                        rs.getString("ask_title"), 
                        rs.getString("ask_contents"), 
                        rs.getString("line"),           
                        rs.getString("rest_area_name"), 
                        rs.getString("user_id"), 
                        rs.getString("answer_contents"),
                        rs.getInt("rest_area_code"), 
                        rs.getInt("ask_num"), 
                        rs.getDate("ask_date"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(rs, pstmt, con);
        }
        return dto;
    }

    /**
     * 목록 조회 (userAskList.jsp용)
     */
    public List<AskDetailDTO> selectAllAsk(String userId) {
        List<AskDetailDTO> list = new ArrayList<AskDetailDTO>();
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            con = getConn();

            StringBuilder selectQuery = new StringBuilder();
            selectQuery.append(" SELECT a.ask_num, a.ask_title, a.ask_contents, ")
                       .append("        r.rest_area_name, a.ask_date, a.answer_contents ")
                       .append(" FROM   ask a ")
                       .append(" JOIN   rest_area_detail r ON a.rest_area_code = r.rest_area_code ")
                       .append(" WHERE  a.user_id = ? ")
                       .append(" ORDER BY a.ask_date DESC ");

            pstmt = con.prepareStatement(selectQuery.toString());
            pstmt.setString(1, userId);

            rs = pstmt.executeQuery();

            while (rs.next()) {
                AskDetailDTO dto = new AskDetailDTO();
                dto.setAskNum(rs.getInt("ask_num"));
                dto.setAskTitle(rs.getString("ask_title"));
                dto.setRestAreaName(rs.getString("rest_area_name")); // ra_name -> rest_area_name
                dto.setInputDate(rs.getDate("ask_date"));
                dto.setAnswerContents(rs.getString("answer_contents"));
                
                list.add(dto);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(rs, pstmt, con);
        }
        return list;
    }
    
    /**
     * 문의 내용 수정
     * @param dto (수정할 내용과 글 번호)
     * @return 성공 시 1, 실패 시 0
     */
    public int updateAsk(AskDetailDTO dto) {
        int cnt = 0;
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = getConn();
            String updateQuery = "UPDATE ask SET ask_contents = ? WHERE ask_num = ?";
            
            pstmt = con.prepareStatement(updateQuery);
            pstmt.setString(1, dto.getAskDetail()); 
            pstmt.setInt(2, dto.getAskNum());       

            cnt = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(null, pstmt, con);
        }
        return cnt;
    }
    
    /**
     * 문의사항 삭제
     * @param askNum 삭제할 글 번호
     * @return 성공 시 1, 실패 시 0
     */
    public int deleteAsk(int askNum) {
        int cnt = 0;
        Connection con = null;
        PreparedStatement pstmt = null;

        try {
            con = getConn();
            String deleteQuery = "DELETE FROM ask WHERE ask_num = ?";
            
            pstmt = con.prepareStatement(deleteQuery);
            pstmt.setInt(1, askNum);

            cnt = pstmt.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(null, pstmt, con);
        }
        return cnt;
    }
    
    /**
	 * 휴게소 이름 드롭다운에 넣을거
	 * @throws SQLException 
	 */
	public List<AskDetailDTO> selectRestAreaName(String line) throws SQLException {
			
		AskDetailDTO askDTO=null;
			List<AskDetailDTO> list=new ArrayList<AskDetailDTO>();
			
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
				StringBuilder selectLine=new StringBuilder();
				selectLine
				.append("	select rest_area_name	")
				.append("	from rest_area_detail		")
				.append("	where line=? and delete_flag='N'		");
				pstmt=con.prepareStatement(selectLine.toString());
				//5.바인드 변수 값 설정
				pstmt.setString(1, line);
				//공지번호에 해당하는 글의 파일이름 가져와야함
				//6.조회결과 얻기
				rs=pstmt.executeQuery();
				//fileDTO=null;
				
				
				 while(rs.next()) { 
					 askDTO=new AskDetailDTO();
					 askDTO.setRestAreaName(rs.getString("rest_area_name"));
					list.add(askDTO);
				 }   
				
			}finally {
				dbCon.dbClose(rs, pstmt, con);
				
			}//end finally
				return list;
				
			}//해당하는 노선의 휴게소 목록 드롭다운
	
	
	/**
	 * 휴게소 전체 노선 드롭다운에 넣을거
	 * @throws SQLException 
	 */
	public List<AskDetailDTO> selectLine() throws SQLException {
		
		AskDetailDTO askDTO=null;
		List<AskDetailDTO> list=new ArrayList<AskDetailDTO>();
		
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
			StringBuilder selectLine=new StringBuilder();
			selectLine
			.append("	select  distinct(line)	")
			.append("	from rest_area_detail		");
			pstmt=con.prepareStatement(selectLine.toString());
			//5.바인드 변수 값 설정
			//공지번호에 해당하는 글의 파일이름 가져와야함
			//6.조회결과 얻기
			rs=pstmt.executeQuery();
			//fileDTO=null;
			
			
			while(rs.next()) {  //첨부파일이 존재하면
				askDTO=new AskDetailDTO();
				askDTO.setLine(rs.getString("line"));
				list.add(askDTO);
			}   
			
		}finally {
			dbCon.dbClose(rs, pstmt, con);
			
		}//end finally
		return list;
		
	}//전체 노선 목록 드롭다운
	
	public void insertNewAsk(AskDetailDTO askDTO)throws SQLException{
		
DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
		
		Connection con=null;
		PreparedStatement pstmt=null;
		try {
		//1.JNDI사용객체 생성
		
		//2.DataSource 얻기
		
		//3.DataSource에서 Connection 얻기
		
			con=dbCon.getConn();
		//4.쿼리문 생성 객체 얻기
			StringBuilder insertAsk=new StringBuilder();
			insertAsk
.append("	insert into ask(ask_num, ask_title, ask_contents, ask_date, user_id, rest_area_code)	")
.append("	values( seq_ask.nextval,  ?,?, sysdate, ?,(select rest_area_code		") 
.append("		from rest_area_detail		") 
.append("		where rest_area_name=?)	)	");
			pstmt=con.prepareStatement(insertAsk.toString());
		//5.바인드변수 값 설정
			pstmt.setString(1, askDTO.getAskTitle());//문의 제목
			pstmt.setString(2, askDTO.getAskDetail());//문의내용
			pstmt.setString(3, askDTO.getId());//사용자 아이디
			pstmt.setString(4, askDTO.getRestAreaName());//휴게소 이름
			
		//6.쿼리문 수행 결과 얻기
			int cnt=pstmt.executeUpdate();
		}finally {
		//7.연결 끊기
		dbCon.dbClose(null, pstmt, con);
		}//end finally
		

		
	}//insertBoard

    

}