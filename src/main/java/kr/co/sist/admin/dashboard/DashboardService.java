package kr.co.sist.admin.dashboard;

import java.sql.SQLException;
import java.util.List;

public class DashboardService {
	public int searchTodayVisitor() {
		int cnt = 0;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			cnt = dDAO.selectTodayVisitor();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cnt;
	}
	public int searchYesterDayVisitor() {
		int cnt = 0;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			cnt = dDAO.selectYesterDayVisitor();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cnt;
	}
	public List<VisitorDTO> searchWeekVisitor(){
		List<VisitorDTO> list = null;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			list = dDAO.selectWeekVisitor();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	public List<JoinUserDTO> searchJoinUser(){
		List<JoinUserDTO> list = null;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			list = dDAO.selectJoinUser();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	public JoinUserDTO searchThisQuaterJoinUser(){
		JoinUserDTO jDTO = null;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			jDTO = dDAO.selectThisQuarterJoinUser();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return jDTO;
	}
	public List<ReviewDTO> searchReviewAvg(){
		List<ReviewDTO> list = null;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			list = dDAO.selectReviewAvg();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;
	}
	public ReviewDTO searchMaxReview(){
		ReviewDTO rDTO = null;
		DashboardDAO dDAO = DashboardDAO.getInstance();
		try {
			rDTO = dDAO.selectMaxReview();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return rDTO;
	}
	
}
