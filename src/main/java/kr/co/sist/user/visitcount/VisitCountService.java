package kr.co.sist.user.visitcount;

import java.sql.SQLException;

public class VisitCountService {
	private static VisitCountService vcs;
	private VisitCountService() {
		
	}// VisitCountService
	
	public static VisitCountService getInstance() {
		if(vcs == null) {
			vcs = new VisitCountService();
		}// end if
		return vcs;
	}// getInstance
	
	public void addVisitCount(String ip) {
		VisitCountDAO vcDAO = VisitCountDAO.getInstance();
		
		try {
			vcDAO.insertVisitCount(ip);
		} catch (SQLException e) {
			e.printStackTrace();
		}// end catch
		
	}// addVisitCount

}
