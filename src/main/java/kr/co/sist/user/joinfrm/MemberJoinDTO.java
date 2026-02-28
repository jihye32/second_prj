package kr.co.sist.user.joinfrm;

import java.util.Date;

public class MemberJoinDTO {
	
	private String id,userPass,name,tel,phone,email,postcode,address,addressDetail,deleteFlag,gender;
	
	private java.sql.Date birth,joinDate;

	public MemberJoinDTO() {
		super();
	}

	public MemberJoinDTO(String id, String userPass, String name, String tel, String phone, String email,
			String postcode, String address, String addressDetail, String deleteFlag, String gender,
			java.sql.Date birth, java.sql.Date joinDate) {
		super();
		this.id = id;
		this.userPass = userPass;
		this.name = name;
		this.tel = tel;
		this.phone = phone;
		this.email = email;
		this.postcode = postcode;
		this.address = address;
		this.addressDetail = addressDetail;
		this.deleteFlag = deleteFlag;
		this.gender = gender;
		this.birth = birth;
		this.joinDate = joinDate;
	}

	public String getId() {
		return id;
	}

	public void setId(String id) {
		this.id = id;
	}

	public String getUserPass() {
		return userPass;
	}

	public void setUserPass(String userPass) {
		this.userPass = userPass;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getTel() {
		return tel;
	}

	public void setTel(String tel) {
		this.tel = tel;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPostcode() {
		return postcode;
	}

	public void setPostcode(String postcode) {
		this.postcode = postcode;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getAddressDetail() {
		return addressDetail;
	}

	public void setAddressDetail(String addressDetail) {
		this.addressDetail = addressDetail;
	}

	public String getDeleteFlag() {
		return deleteFlag;
	}

	public void setDeleteFlag(String deleteFlag) {
		this.deleteFlag = deleteFlag;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public java.sql.Date getBirth() {
		return birth;
	}

	public void setBirth(java.sql.Date birth) {
		this.birth = birth;
	}

	public java.sql.Date getJoinDate() {
		return joinDate;
	}

	public void setJoinDate(java.sql.Date joinDate) {
		this.joinDate = joinDate;
	}

	@Override
	public String toString() {
		return "MemberJoinDTO [id=" + id + ", userPass=" + userPass + ", name=" + name + ", tel=" + tel + ", phone="
				+ phone + ", email=" + email + ", postcode=" + postcode + ", address=" + address + ", addressDetail="
				+ addressDetail + ", deleteFlag=" + deleteFlag + ", gender=" + gender + ", birth=" + birth
				+ ", joinDate=" + joinDate + "]";
	}
	
}
