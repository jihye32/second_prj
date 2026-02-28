package kr.co.sist.user.mypage;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.user.restarea.RestAreaDTO;

public class BookmarkRestAreaService {

	public List<RestAreaDTO> searchAllBookmarkRestArea(String id) {
		List<RestAreaDTO> list = new ArrayList<RestAreaDTO>();

		BookmarkRestAreaDAO braDAO = BookmarkRestAreaDAO.getInstance();

		try {
			list = braDAO.selectAllBookmarkRestArea(id);
		} catch (SQLException e) {
			e.printStackTrace();
		}

		return list;
	}// searchAllBookmarkRestArea
}// class
