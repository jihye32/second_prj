package kr.co.sist.admin.ask;

import java.sql.Date;

public class AskDTO {
	private int num;
	private String title,	ask,	ask_date,	answer,	user_id,	rest_area_name;
	public AskDTO() {
	}
	public synchronized int getNum() {
		return num;
	}
	public synchronized void setNum(int num) {
		this.num = num;
	}
	public synchronized String getTitle() {
		return title;
	}
	public synchronized void setTitle(String title) {
		this.title = title;
	}
	public synchronized String getAsk() {
		return ask;
	}
	public synchronized void setAsk(String ask) {
		this.ask = ask;
	}
	public synchronized String getAsk_date() {
		return ask_date;
	}
	public synchronized void setAsk_date(String ask_date) {
		this.ask_date = ask_date;
	}
	public synchronized String getAnswer() {
		return answer;
	}
	public synchronized void setAnswer(String answer) {
		this.answer = answer;
	}
	public synchronized String getUser_id() {
		return user_id;
	}
	public synchronized void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public synchronized String getRest_area_name() {
		return rest_area_name;
	}
	public synchronized void setRest_area_name(String rest_area_name) {
		this.rest_area_name = rest_area_name;
	}
	@Override
	public String toString() {
		return "AskDTO [num=" + num + ", title=" + title + ", ask=" + ask + ", ask_date=" + ask_date + ", answer="
				+ answer + ", user_id=" + user_id + ", rest_area_name=" + rest_area_name + "]";
	}


}
