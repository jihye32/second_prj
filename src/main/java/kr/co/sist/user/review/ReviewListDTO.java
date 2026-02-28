package kr.co.sist.user.review;

import java.sql.Date;

public class ReviewListDTO {

    private int review_num;
    private int rest_area_code;
    private int review_rate;
    private String review_contents;
    private Date review_date;
    private String user_id;
    private String review_img;
    private String hidden_flag;


    // 화면에서 휴게소명 보여주기용
    private String rest_area_name;

    public ReviewListDTO(){}

    public int getReview_num() {
        return review_num;
    }
    public void setReview_num(int review_num) {
        this.review_num = review_num;
    }
    public int getRest_area_code() {
        return rest_area_code;
    }
    public void setRest_area_code(int rest_area_code) {
        this.rest_area_code = rest_area_code;
    }
    public int getReview_rate() {
        return review_rate;
    }
    public void setReview_rate(int review_rate) {
        this.review_rate = review_rate;
    }
    public String getReview_contents() {
        return review_contents;
    }
    public void setReview_contents(String review_contents) {
        this.review_contents = review_contents;
    }
    public Date getReview_date() {
        return review_date;
    }
    public void setReview_date(Date review_date) {
        this.review_date = review_date;
    }
    public String getUser_id() {
        return user_id;
    }
    public void setUser_id(String user_id) {
        this.user_id = user_id;
    }
    public String getReview_img() {
        return review_img;
    }
    public void setReview_img(String review_img) {
        this.review_img = review_img;
    }

    public String getRest_area_name() {
        return rest_area_name;
    }
    public void setRest_area_name(String rest_area_name) {
        this.rest_area_name = rest_area_name;
    }
    
    public String getHidden_flag() {
        return hidden_flag;
    }

    public void setHidden_flag(String hidden_flag) {
        this.hidden_flag = hidden_flag;
    }

}
