package kr.co.sist.admin.review;

public class RestareaDTO {
	private int rest_area_code;
	private String rest_area_name;

	public RestareaDTO() {
	}

	public RestareaDTO(int rest_area_code, String rest_area_name) {
		this.rest_area_code = rest_area_code;
		this.rest_area_name = rest_area_name;
	}

	public int getRest_area_code() {
		return rest_area_code;
	}

	public void setRest_area_code(int rest_area_code) {
		this.rest_area_code = rest_area_code;
	}

	public String getRest_area_name() {
		return rest_area_name;
	}

	public void setRest_area_name(String rest_area_name) {
		this.rest_area_name = rest_area_name;
	}
	
}
