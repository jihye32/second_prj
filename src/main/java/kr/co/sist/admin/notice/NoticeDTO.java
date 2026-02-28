package kr.co.sist.admin.notice;

import java.util.ArrayList;
import java.util.List;

public class NoticeDTO {
	private int num;
	private String title,	contents,	date, modify_date;
	private List<String> fileName;
	
	public NoticeDTO() {
		fileName = new ArrayList<String>();
	}
	public int getNum() {
		return num;
	}
	public void setNum(int num) {
		this.num = num;
	}
	public String getTitle() {
		return title;
	}
	public void setTitle(String title) {
		this.title = title;
	}
	public String getContents() {
		return contents;
	}
	public void setContents(String contents) {
		this.contents = contents;
	}
	public String getDate() {
		return date;
	}
	public void setDate(String date) {
		this.date = date;
	}
	public List<String> getFileName() {
		return fileName;
	}
	public void setFileName(List<String> fileName) {
		this.fileName = fileName;
	}
	public String getModify_date() {
		return modify_date;
	}
	public void setModify_date(String modify_date) {
		this.modify_date = modify_date;
	}
	@Override
	public String toString() {
		return "NoticeDTO [num=" + num + ", title=" + title + ", contents=" + contents + ", date=" + date
				+ ", modify_date=" + modify_date + ", fileName=" + fileName + "]";
	}
	 
}
