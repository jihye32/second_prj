package kr.co.sist.admin.ask;

import java.sql.SQLException;
import java.util.List;


public class AskService {
	public int totalCount(String searchStr) {
		int cnt = 0;
		
		AskDAO adao = AskDAO.getInstance();
		if(searchStr == null) searchStr = "";//검색한 기록이 없는 경우.
		try {
			cnt = adao.selectTotalCount(searchStr);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cnt;
	}
	
	public List<AskDTO> searchAsk(String search, int fpage, int lpage){
		List<AskDTO> list = null;
		AskDAO aDAO = AskDAO.getInstance();
		
		if(!"Y".equals(search) && !"N".equals(search)) {
			search="";
		}
		try {
			list = aDAO.selectAskList(search, fpage, lpage);
		} catch (SQLException e) {
			e.printStackTrace();
		}
				
		return list;
	}
	
	public AskDTO searchOneAsk(int num) {
		AskDTO aDTO = null;
		AskDAO aDAO = AskDAO.getInstance();
		try {
			aDTO = aDAO.selectAsk(num);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		if(aDTO == null) {
			aDTO = new AskDTO();
		}
		return aDTO;
	}
	
	public boolean modify(AskDTO aDTO) {
		boolean flag = false;
		AskDAO aDAO = AskDAO.getInstance();
		try {
			aDAO.update(aDTO);
			flag=true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
	public boolean remove(int num) {
		boolean flag = false;
		AskDAO aDAO = AskDAO.getInstance();
		try {
			aDAO.delete(num);
			flag=true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
	
}
