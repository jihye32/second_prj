package kr.co.sist.user.userinfo;

public class UserInfoDTO {
    private String user_id;
    private String user_pass;
    private String name;

    public UserInfoDTO() {
    }

    public UserInfoDTO(String user_id, String user_pass, String name) {
        this.user_id = user_id;
        this.user_pass = user_pass;
        this.name = name;
    }

    public String getUser_id() {
        return user_id;
    }

    public void setUser_id(String user_id) {
        this.user_id = user_id;
    }

    public String getUser_pass() {
        return user_pass;
    }

    public void setUser_pass(String user_pass) {
        this.user_pass = user_pass;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

	@Override
	public String toString() {
		return "UserInfoDTO [user_id=" + user_id + ", user_pass=" + user_pass + ", name=" + name + "]";
	}
    
}