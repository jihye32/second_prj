package kr.co.sist.admin.dashboard;

import java.sql.Date;

public class VisitorDTO {
	private int weekedNum;
	private int dayVisitor;

	public VisitorDTO() {
	}
	public int getWeekedNum() {
		return weekedNum;
	}
	public void setWeekNum(int weekedNum) {
		this.weekedNum = weekedNum;
	}
	public int getDayVisitor() {
		return dayVisitor;
	}
	public void setDayVisitor(int dayVisitor) {
		this.dayVisitor = dayVisitor;
	}
	@Override
	public String toString() {
		return "VisitorDTO [weekedNum=" + weekedNum + ", dayVisitor=" + dayVisitor + "]";
	}
}
