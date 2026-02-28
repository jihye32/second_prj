package kr.co.sist.user.joinfrm;

import java.sql.SQLException;

public class MemberJoinService {
	
private static MemberJoinService mjService;
	
	private MemberJoinService() {
		
	}
	
	public static MemberJoinService getInstance() {
		if(mjService==null) {
			mjService=new MemberJoinService();
		}//end if
		
		return mjService;
	}//getInstance
	
	public int joinMember(MemberJoinDTO mjDTO) {
		
		MemberJoinDAO mjDAO=MemberJoinDAO.getInstance();
		try {
			mjDAO.insertMember(mjDTO);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return 0;
		
		
	}//joinMember
	
	
	public boolean checkIdDup(String id) {
		
		boolean idDup=false;
		MemberJoinDAO mjDAO=MemberJoinDAO.getInstance();
		try {
			idDup=mjDAO.selectIdDup(id);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return idDup;
		
	}

}
