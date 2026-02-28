package kr.co.sist.user.mypage;

import java.sql.SQLException;

public class MypageService {
	
private static MypageService myPageService;
	
	
	private MypageService() {
			
		}
		
		public static MypageService getInstance() {
			if(myPageService==null) {
				myPageService=new MypageService();
			}//end if
			
			return myPageService;
		}//getInstance
		
		
		/**
		 * 내정보 조회
		 * @param id
		 * @return
		 */
		public MypageDTO searchMydata(String id) {
			MypageDTO myPageDTO=new MypageDTO();
			MypageDAO myPageDAO=MypageDAO.getInstance();
			
			try {
				myPageDTO=myPageDAO.selectMypage(id);
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			return myPageDTO;
			
		}//searchMydata
		
		/**
		 * 내정보 업데이트
		 * @param id
		 */
		public void modifyMydata(MypageDTO myPageDTO,String id) {
			myPageDTO=new MypageDTO();
			MypageDAO myPageDAO=MypageDAO.getInstance();
			
			try {
				myPageDAO.updateMypage(myPageDTO, id);
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		}//searchMydata
		
		public String searchPass(String id) {
			MypageDAO myPageDAO=MypageDAO.getInstance();
			String pass="";
			try {
				pass=myPageDAO.selectPass(id);
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			return pass;
		}//searchPass
		
	
	

}//class
