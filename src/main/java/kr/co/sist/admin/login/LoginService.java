package kr.co.sist.admin.login;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.SQLException;
import java.util.Base64;

public class LoginService {
	public boolean searchLoginInfo(String id, String pass) {
		boolean chk = false;
		String password = "";
		//비밀번호 암호화
		// 비밀번호는 일방향 해시
		if (pass != null && !pass.isEmpty()) {
			try {
				MessageDigest md = MessageDigest.getInstance("SHA-1");
				md.update(pass.getBytes());
				byte[] shaArr = md.digest();
				String sha = new String(Base64.getEncoder().encode(shaArr));
				password = sha;
			} catch (NoSuchAlgorithmException e) {
				e.printStackTrace();
			}

		}
		
		// DAO 불러오기 
		LoginDAO ldao = LoginDAO.getInstance(); 
		try { 
			chk = ldao.selectLoginInfo(id, password); 
		} catch (SQLException e) {
			e.printStackTrace(); 
		}
		
		return chk;
	}
}
