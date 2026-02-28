package kr.co.sist.admin.review;

public class ReviewDTO {
	private String contents,	date,	hidden_flag,	user_id,	rest_area_name,	img, user_name;	
	private int num;
	private double rate;
	public ReviewDTO() {
	}
	
	public synchronized String getUser_name() {
		return user_name;
	}

	public synchronized void setUser_name(String user_name) {
		this.user_name = user_name;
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
	public void setDate(String review_date) {
		this.date = review_date;
	}
	public String getHidden_flag() {
		return hidden_flag;
	}
	public void setHidden_flag(String hidden_flag) {
		this.hidden_flag = hidden_flag;
	}
	public String getUser_id() {
		return user_id;
	}
	public void setUser_id(String user_id) {
		this.user_id = user_id;
	}
	public String getRest_area_name() {
		return rest_area_name;
	}
	public void setRest_area_name(String rest_area_name) {
		this.rest_area_name = rest_area_name;
	}
	public String getImg() {
		return img;
	}
	public void setImg(String review_img) {
		this.img = review_img;
	}
	public int getNum() {
		return num;
	}
	public void setNum(int num) {
		this.num = num;
	}
	public double getRate() {
		return rate;
	}
	public void setRate(double rate) {
		this.rate = rate;
	}

	@Override
	public String toString() {
		return "ReviewDTO [contents=" + contents + ", date=" + date + ", hidden_flag=" + hidden_flag + ", user_id="
				+ user_id + ", rest_area_name=" + rest_area_name + ", img=" + img + ", user_name=" + user_name
				+ ", num=" + num + ", rate=" + rate + "]";
	}	

}
