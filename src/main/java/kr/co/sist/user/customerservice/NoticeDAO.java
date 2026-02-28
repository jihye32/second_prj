package kr.co.sist.user.customerservice;

import java.io.BufferedReader;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;

public class NoticeDAO {
	
	private static NoticeDAO noticeDAO;
	
	
	private NoticeDAO() {
			
		}
		
		public static NoticeDAO getInstance() {
			if(noticeDAO==null) {
				noticeDAO=new NoticeDAO();
			}//end if
			
			return noticeDAO;
		}//getInstance
		
		
		//공지목록(공지번호는 실제로는 연산해서 넣지만 쿼리스트링에 필요함),제목,작성일)
		public List<NoticeDTO>selectNoticeList() throws SQLException{
			
			DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
			NoticeDTO noticeDTO=null;
				List<NoticeDTO> list=new ArrayList<NoticeDTO>();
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
				.append("	select notice_num,notice_title,notice_date	")
				.append("	from notice		")
				.append("	order by notice_date desc	");
				pstmt=con.prepareStatement(selectAllFaq.toString());
				//5.바인드 변수 값 설정
			
				//6.조회결과 얻기
				rs=pstmt.executeQuery();
				
				
				
				 while(rs.next()) {  
					 noticeDTO=new NoticeDTO();
	noticeDTO.setNum(rs.getInt("notice_num"));
	noticeDTO.setTitle(rs.getString("notice_title"));
	noticeDTO.setInput_date(rs.getDate("notice_date"));
	list.add(noticeDTO);
					 
			        }
				
			}finally {
				dbCon.dbClose(rs, pstmt, con);
				
			}//end finally
				return list;
				
			}//selectAllFaq
		
		
		/**
		 * 해당하는 공지사항 게시글 개수 검색
		 * @param nrDTO
		 * @return
		 * @throws SQLException
		 */
		public int selectNoticeList(NoticeRangeDTO nrDTO)throws SQLException{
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
				selectTotal.append("select count(*) notice_num from notice ")	;
				//다이나믹 쿼리:검색 키워드가 있다면 검색 키워드에 해당하는 글의 개수 검색
				if(nrDTO.getKeyword()!=null && !nrDTO.getKeyword().isEmpty()) {
					selectTotal
					.append("	where instr( 	")
					.append(	nrDTO.getFieldStr()	)
					.append("	,?) !=0	");
				}//end if
				
				pstmt=con.prepareStatement(selectTotal.toString());
			//5.바인드변수 값 설정
				if(nrDTO.getKeyword()!=null && !nrDTO.getKeyword().isEmpty()) {
					pstmt.setString(1, nrDTO.getKeyword());
				}//end if
				
			//6.쿼리문 수행 결과 얻기
				
				rs=pstmt.executeQuery();
				
				if(rs.next()) {
					totalCnt=rs.getInt("notice_num");
					
				}//end if
				
				
			}finally {
			//7.연결 끊기
			dbCon.dbClose(rs, pstmt, con);
			}//end finally
			
			return totalCnt;
			
		}//selectId
		

		/**
		 * 공지사항 검색
		 * @param rDTO
		 * @return
		 * @throws SQLException
		 */
		public List<NoticeDTO>selectRangeBoard(NoticeRangeDTO nrDTO) throws SQLException{
			List<NoticeDTO>list=new ArrayList<NoticeDTO>();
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
				StringBuilder selectNotice=new StringBuilder();
				selectNotice
				.append("	select notice_num,notice_title,notice_contents,notice_date	")
				.append("	from		(select notice_num,notice_title,notice_contents,notice_date,		")
				.append("	row_number()over(order by notice_date desc) rnum		")
				.append("		from notice		");
				//dynamic query
				if(nrDTO.getKeyword()!=null && !nrDTO.getKeyword().isEmpty()) {
					selectNotice
					.append("	where instr( 	")
					.append(	nrDTO.getFieldStr()	)
					.append("	,?) !=0	");//검색어가 존재할 때
				}//end if
				selectNotice
				.append(")	where rnum between ? and ?		");
				
				pstmt=con.prepareStatement(selectNotice.toString());
				//5.바인드 변수 값 설정
				if(nrDTO.getKeyword()!=null && !nrDTO.getKeyword().isEmpty()) {
					pstmt.setString(1, nrDTO.getKeyword());
					pstmt.setInt(2, nrDTO.getStartNum());
					pstmt.setInt(3, nrDTO.getEndNum());
					
				}else {
					pstmt.setInt(1, nrDTO.getStartNum());
					pstmt.setInt(2, nrDTO.getEndNum());
				}
				//6.조회결과 얻기
				NoticeDTO noticeDTO=null;
				rs=pstmt.executeQuery();
				
				while(rs.next()) {
					noticeDTO=new NoticeDTO();
					noticeDTO.setNum(rs.getInt("notice_num"));
					noticeDTO.setTitle(rs.getString("notice_title"));
					
					BufferedReader br=null;
					StringBuilder content=new StringBuilder();
					try {
					br=new BufferedReader(rs.getClob("notice_contents").getCharacterStream());
					String readLine="";
					while( (readLine=br.readLine()) != null ) {
						content.append(readLine);
					}//end while
					if(br !=null) {br.close();}//end if
					
					}catch(IOException ie) {
						ie.printStackTrace();
					}catch(NullPointerException nfe) {
						nfe.printStackTrace();
					}//end catch
					
					noticeDTO.setContents(content.toString());
					noticeDTO.setInput_date(rs.getDate("notice_date"));
					
					
					
					list.add(noticeDTO);
				}//end while
				
				//num,title,input_date,cnt,id
				
			}finally {
				dbCon.dbClose(rs, pstmt, con);
				
			}//end finally
			return list;
		}//selectRangeBoard
		
		
		/**
		 * 공지사항 상세
		 * @param num
		 * @return
		 * @throws SQLException
		 */
		public NoticeDTO selectBoardDetail(int num)throws SQLException{
			NoticeDTO noticeDTO=null;
			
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
				StringBuilder  selectDetail=new StringBuilder();
				selectDetail
				.append("	select notice_num,notice_title,notice_contents,notice_date ")
				.append("	from notice 	")
				.append("	where notice_num=?	");
				
				pstmt=con.prepareStatement(selectDetail.toString());
			//5.바인드변수 값 설정
				pstmt.setInt(1, num);
				
				rs=pstmt.executeQuery();
				
				if(rs.next()) {
					noticeDTO=new NoticeDTO();
					noticeDTO.setNum(rs.getInt("notice_num"));
					noticeDTO.setTitle(rs.getString("notice_title"));

					BufferedReader br=null;
					StringBuilder content=new StringBuilder();
					try {
					br=new BufferedReader(rs.getClob("notice_contents").getCharacterStream());
					String readLine="";
					while( (readLine=br.readLine()) != null ) {
						content.append(readLine);
					}//end while
					if(br !=null) {br.close();}//end if
					
					}catch(IOException ie) {
						ie.printStackTrace();
					}catch(NullPointerException nfe) {
						nfe.printStackTrace();
					}//end catch
					
					noticeDTO.setContents(content.toString());
					noticeDTO.setInput_date(rs.getDate("notice_date"));
				
				}//end if
				
			//6.쿼리문 수행 결과 얻기
				
			}finally {
			//7.연결 끊기
			dbCon.dbClose(rs, pstmt, con);
			}//end finally
			
			return noticeDTO;
			
		}//selectBoardDetail
		
		
		//첨부파일 있는지 확인
		
		public boolean selectAttachFile(int num) throws SQLException{
			
			boolean fileFlag=false;
			
			
			DbConn dbCon=DbConn.getInstance("jdbc/dbcp");
			
				List<NoticeDTO> list=new ArrayList<NoticeDTO>();
				Connection con=null;
				PreparedStatement pstmt=null;
				ResultSet rs=null;
				
				try {
				//1.JNDI사용객체 생성
				
				//2.DataSource 얻기
				
				//3.Connection 얻기
				con=dbCon.getConn();
				//4.쿼리문 생성객체 얻기
				StringBuilder selectFile=new StringBuilder();
				selectFile
				.append("	select file_num	")
				.append("	from attachment_file		")
				.append("	where file_num=?	");
				pstmt=con.prepareStatement(selectFile.toString());
				//5.바인드 변수 값 설정
				
				//공지번호에 해당하는 글의 파일번호가져와야함
			pstmt.setInt(1, num);
				//6.조회결과 얻기
				rs=pstmt.executeQuery();
				
				 if(rs.next()) {  //첨부파일이 존재하면
	
					 fileFlag=true;
					 
			        }else {
			        	fileFlag=false;
			        }
				
			}finally {
				dbCon.dbClose(rs, pstmt, con);
				
			}//end finally
				return fileFlag;
				
			}//첨부파일 잇는지 확인
		
		
public List<FileDTO> selectFile(int num) throws SQLException{
			
			FileDTO fileDTO=null;
			List<FileDTO> list=new ArrayList<FileDTO>();
			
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
				StringBuilder selectFile=new StringBuilder();
				selectFile
				.append("	select file_name,file_num	")
				.append("	from attachment_file		")
				.append("	where file_num=?	");
				pstmt=con.prepareStatement(selectFile.toString());
				//5.바인드 변수 값 설정
				
				//공지번호에 해당하는 글의 파일이름 가져와야함
			pstmt.setInt(1, num);
				//6.조회결과 얻기
				rs=pstmt.executeQuery();
				//fileDTO=null;
				
				
				 while(rs.next()) {  //첨부파일이 존재하면
					 fileDTO=new FileDTO();
	fileDTO.setFileNum(rs.getInt("file_num"));
	fileDTO.setFileName(rs.getString("file_name"));
					list.add(fileDTO);
				 }   
				
			}finally {
				dbCon.dbClose(rs, pstmt, con);
				
			}//end finally
				return list;
				
			}//첨부파일 
		
		
			
		}//class
