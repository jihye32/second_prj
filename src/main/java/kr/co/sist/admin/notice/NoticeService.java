package kr.co.sist.admin.notice;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;



public class NoticeService {
	
	public int totalCount(String searchStr) {
		int cnt = 0;
		NoticeDAO ndao = NoticeDAO.getInstance();
		if(searchStr == null) searchStr = "";//검색한 기록이 없는 경우.
		try {
			cnt = ndao.selectTotalCount(searchStr);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cnt;
	}
	
	public List<NoticeDTO> searchNoticeList(String searchStr, int fpage, int lpage){//String, int, int
		NoticeDAO ndao = NoticeDAO.getInstance();
		if(searchStr == null) searchStr = "";
		List<NoticeDTO> list = new ArrayList<NoticeDTO>();
		try {
			list = ndao.selectNoticeList(searchStr, fpage, lpage);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	public NoticeDTO searchDetailNotice(int num){//String, int, int
		NoticeDTO nDTO = null;
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			nDTO = ndao.selectNotice(num);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return nDTO;
	}
	
	public boolean write(NoticeDTO nDTO) {
		boolean flag = false;
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			ndao.insertNotice(nDTO);
			flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return flag;
	}
	
	public boolean addFile(String fileName, int num) {
		boolean flag = false;
		
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			ndao.insertFile(fileName, num);
			flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return flag;
	}
	
	public boolean modifyNotice(NoticeDTO nDTO) {
		boolean flag = false;
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			ndao.updateNotice(nDTO);
			flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
	public boolean modifyFile(String preFileName, String modifyFileName) {
		boolean flag = false;
		
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			ndao.udpateFile(preFileName,modifyFileName);
			flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return flag;
	}
	
	public boolean deleteNotice(int num) {
		boolean flag = false;
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			ndao.deleteNotice(num);
			flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
	public boolean deleteFile(String fileName) {
		boolean flag = false;
		NoticeDAO ndao = NoticeDAO.getInstance();
		try {
			ndao.deleteFile(fileName);
			flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
}
