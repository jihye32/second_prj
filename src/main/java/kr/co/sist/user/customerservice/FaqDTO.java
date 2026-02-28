package kr.co.sist.user.customerservice;

public class FaqDTO {
	
	private int num;
	private String question,answer;
	public FaqDTO() {
		super();
	}
	public FaqDTO(int num, String question, String answer) {
		super();
		this.num = num;
		this.question = question;
		this.answer = answer;
	}
	public int getNum() {
		return num;
	}
	public void setNum(int num) {
		this.num = num;
	}
	public String getQuestion() {
		return question;
	}
	public void setQuestion(String question) {
		this.question = question;
	}
	public String getAnswer() {
		return answer;
	}
	public void setAnswer(String answer) {
		this.answer = answer;
	}
	@Override
	public String toString() {
		return "FaqDTO [num=" + num + ", question=" + question + ", answer=" + answer + "]";
	}
	
	

}
