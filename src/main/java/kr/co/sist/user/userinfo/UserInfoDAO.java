package kr.co.sist.user.userinfo;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;

public class UserInfoDAO {
    private static UserInfoDAO uidDAO;

    private UserInfoDAO() {}

    public static UserInfoDAO getInstance() {
        if (uidDAO == null) {
            uidDAO = new UserInfoDAO();
        }
        return uidDAO;
    }

    private Connection getConn() throws Exception {
        Context ctx = new InitialContext();
        DataSource ds = (DataSource) ctx.lookup("java:comp/env/jdbc/dbcp");
        return ds.getConnection();
    }
    
    private void closeResources(ResultSet rs, PreparedStatement pstmt, Connection con) {
        try {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (con != null) con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
    /**
     * 로그인 처리: 아이디와 비밀번호가 일치하는 회원의 정보를 반환
     * @param inputData (사용자가 입력한 id, pass)
     * @return 로그인 성공 시 회원정보(DTO), 실패 시 null
     */
    public UserInfoDTO selectLogin(UserInfoDTO inputData) throws Exception {
        UserInfoDTO resultDTO = null;
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            con = getConn();
            String selectQuery = "SELECT user_id, name, user_pass FROM user_info WHERE user_id = ? ";
            
            pstmt = con.prepareStatement(selectQuery);
            pstmt.setString(1, inputData.getUser_id());
            
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                resultDTO = new UserInfoDTO();
                resultDTO.setUser_id(rs.getString("user_id"));
                resultDTO.setName(rs.getString("name"));
                resultDTO.setUser_pass(rs.getString("user_pass"));
            }
        } finally {
            closeResources(rs, pstmt, con);
        }
        return resultDTO;
    }
    
    /**
     * 이름과 이메일로 사용자 ID를 조회합니다.
     * @param name 사용자 이름
     * @param email 사용자 이메일
     * @return 일치하는 user_id 문자열. 없으면 null 반환.
     */
    public String findIdByNameAndEmail(String name, String email) {
        String foundId = null;
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        String selectQuery = 
            "SELECT user_id FROM user_info WHERE TRIM(name) = ? AND UPPER(email) = UPPER(?)"; 

        try {
            con = getConn();
            pstmt = con.prepareStatement(selectQuery);
            pstmt.setString(1, name.trim()); 
            pstmt.setString(2, email);

            rs = pstmt.executeQuery();

            if (rs.next()) {
                foundId = rs.getString("user_id");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(rs, pstmt, con);
        }
        return foundId;
    }
  
    /**
     * 비밀번호 찾기용(1단계): 이름, 아이디, 이메일이 일치하는지 확인
     * @return true: 일치하는 회원 있음 / false: 없음
     */
    public boolean selectCheckUser(String name, String id, String email) {
        boolean isExist = false;
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        String selectQuery = "SELECT '1' FROM user_info WHERE TRIM(name) = ? AND user_id = ? AND email = ?";
        
        try {
            con = getConn();
            pstmt = con.prepareStatement(selectQuery);
            pstmt.setString(1, name);
            pstmt.setString(2, id.trim());
            pstmt.setString(3, email.trim()); 
            
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                isExist = true; 
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            closeResources(rs, pstmt, con);
        }
        return isExist;
    }

    /**
     * 비밀번호 재설정(2단계): 특정 아이디의 비밀번호를 새로운 비밀번호로 변경(UPDATE)
     * @param id 변경할 사용자의 아이디 (PK)
     * @param newPass 새로 설정할 비밀번호
     * @return 1: 변경 성공, 0: 변경 실패
     */
    public int updatePass(String id, String newPass) throws Exception {
        int cnt = 0;
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
            con = getConn();
            String updateQuery = "UPDATE user_info SET user_pass = ? WHERE user_id = ?";
            
            pstmt = con.prepareStatement(updateQuery);
            pstmt.setString(1, newPass); 
            pstmt.setString(2, id);      
            
            cnt = pstmt.executeUpdate(); 
            
        } finally {
            closeResources(null, pstmt, con);
        }
        return cnt;
    }
}