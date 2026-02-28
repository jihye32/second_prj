package kr.co.sist.user.mypage;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AskService {
	
private static AskService askService;
	
	
	private AskService() {
			
		}
		
		public static AskService getInstance() {
			if(askService==null) {
				askService=new AskService();
			}//end if
			
			return askService;
		}//getInstance
		
		
	/**
	 * 특정 라인에 해당하는 휴게소 이름 리스트
	 * @param line
	 * @return
	 */
	public List<AskDetailDTO> showRestAreaName(String line){
		
		List<AskDetailDTO>list=new ArrayList<AskDetailDTO>();
		AskDAO askDAO=AskDAO.getInstance();
		try {
			list=askDAO.selectRestAreaName(line);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
		
	}//showRestAreaName
	
	/**
	 * 전체 노선 다 가져오기 (드롭다운에 넣을거
	 * @return
	 */
	public List<AskDetailDTO> showLine(){
		List<AskDetailDTO>list=new ArrayList<AskDetailDTO>();
		AskDAO askDAO=AskDAO.getInstance();
		
		try {
			list=askDAO.selectLine();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return list;
		
	}//showLine
	
	public void addNewAsk(AskDetailDTO askDTO) {
		AskDAO askDAO=AskDAO.getInstance();
		
		try {
			askDAO.insertNewAsk(askDTO);
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
	
	}//addNewAsk
	

}
