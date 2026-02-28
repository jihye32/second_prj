package kr.co.sist.admin.faq;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class FaqService {

	public int totalCount(String searchStr) {
		int cnt = 0;
		
		FaqDAO fdao = FaqDAO.getInstance();
		if(searchStr == null) searchStr = "";//검색한 기록이 없는 경우.
		try {
			cnt = fdao.selectTotalCount(searchStr);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return cnt;
	}
	
	public List<FaqDTO> searchFaq(String searchStr, int fpage, int lpage){//String, int, int
		FaqDAO fdao = FaqDAO.getInstance();
		if(searchStr == null) searchStr = "";
		List<FaqDTO> list = new ArrayList<FaqDTO>();
		try {
			list = fdao.selectFaqList(searchStr, fpage, lpage);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	public boolean write(FaqDTO fdto){
		boolean flag = false;
		FaqDAO fdao = FaqDAO.getInstance();
		try {
			 fdao.insert(fdto);
			 flag = true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
	public FaqDTO searchDetailFaq(int num){
		FaqDTO fdto = new FaqDTO();
		FaqDAO fdao = FaqDAO.getInstance();
		try {
			fdto = fdao.selectOneFaq(num);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return fdto;
	}
	
	public boolean modify(FaqDTO fdto){
		boolean flag = false;
		FaqDAO fdao = FaqDAO.getInstance();
		try {
			 fdao.update(fdto);
			 flag =true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
	public boolean delete(int num) {
		boolean flag = false;
		FaqDAO fdao = FaqDAO.getInstance();
		try {
			 fdao.delete(num);
			 flag =true;
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return flag;
	}
	
}
