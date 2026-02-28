package kr.co.sist.user.mypage;

import java.sql.Date;

public class AskDetailDTO {
	
	private String askTitle,askDetail,line,restAreaName,id,answerContents;
	private int restAreaCode, askNum;
	private Date inputDate;

	public AskDetailDTO() {
		super();
	}

	public AskDetailDTO(String askTitle, String askDetail, String line, String restAreaName, String id,
			String answerContents, int restAreaCode, int askNum, Date inputDate) {
		super();
		this.askTitle = askTitle;
		this.askDetail = askDetail;
		this.line = line;
		this.restAreaName = restAreaName;
		this.id = id;
		this.answerContents = answerContents;
		this.restAreaCode = restAreaCode;
		this.askNum = askNum;
		this.inputDate = inputDate;
	}

	public String getAskTitle() {
		return askTitle;
	}

	public void setAskTitle(String askTitle) {
		this.askTitle = askTitle;
	}

	public String getAskDetail() {
		return askDetail;
	}

	public void setAskDetail(String askDetail) {
		this.askDetail = askDetail;
	}

	public String getLine() {
		return line;
	}

	public void setLine(String line) {
		this.line = line;
	}

	public String getRestAreaName() {
		return restAreaName;
	}

	public void setRestAreaName(String restAreaName) {
		this.restAreaName = restAreaName;
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getAnswerContents() {
		return answerContents;
	}

	public void setAnswerContents(String answerContents) {
		this.answerContents = answerContents;
	}

	public int getRestAreaCode() {
		return restAreaCode;
	}

	public void setRestAreaCode(int restAreaCode) {
		this.restAreaCode = restAreaCode;
	}

	public int getAskNum() {
		return askNum;
	}

	public void setAskNum(int askNum) {
		this.askNum = askNum;
	}

	public Date getInputDate() {
		return inputDate;
	}

	public void setInputDate(Date inputDate) {
		this.inputDate = inputDate;
	}

	@Override
	public String toString() {
		return "AskDetailDTO [askTitle=" + askTitle + ", askDetail=" + askDetail + ", line=" + line + ", restAreaName="
				+ restAreaName + ", id=" + id + ", answerContents=" + answerContents + ", restAreaCode=" + restAreaCode
				+ ", askNum=" + askNum + ", inputDate=" + inputDate + "]";
	}

	

}
