package kr.co.sist.user.customerservice;

import java.sql.Date;

public class NoticeDTO {

	private int num;
	private String title,contents;
	private Date input_date;
	public NoticeDTO() {
		super();
	}
	public NoticeDTO(int num, String title, String contents, Date input_date) {
		super();
		this.num = num;
		this.title = title;
		this.contents = contents;
		this.input_date = input_date;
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
	public Date getInput_date() {
		return input_date;
	}
	public void setInput_date(Date input_date) {
		this.input_date = input_date;
	}
	@Override
	public String toString() {
		return "NoticeDTO [num=" + num + ", title=" + title + ", contents=" + contents + ", input_date=" + input_date
				+ "]";
	}
	
	
	
}
