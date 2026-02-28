package kr.co.sist.user.review;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import kr.co.sist.DBConnection.DbConn;


public class ReviewManageDAO {

    private static ReviewManageDAO instance;

    private ReviewManageDAO(){}

    public static ReviewManageDAO getInstance(){
        if(instance == null){
            instance = new ReviewManageDAO();
        }
        return instance;
    }

    private Connection getConn() throws SQLException{
        return DbConn.getInstance("jdbc/dbcp").getConn();
    }

    /* -----------------------------
       1. 특정 휴게소의 총 리뷰 개수 
       ----------------------------- */
    public int selectReviewCount(int rest_area_code) {

        int count = 0;

        String sql = 
            "SELECT COUNT(*) FROM review WHERE rest_area_code = ? AND hidden_flag = 'N' ";

        try (Connection con = getConn();
             PreparedStatement pstmt = con.prepareStatement(sql);) {

            pstmt.setInt(1, rest_area_code);

            try (ResultSet rs = pstmt.executeQuery()) {
                if(rs.next()) count = rs.getInt(1);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    /* -----------------------------
       2. 페이징된 리뷰 목록 조회 (review_pic JOIN 추가)
       ----------------------------- */
    public List<ReviewDTO> selectPagedReviewList(
            int restAreaCode, int start, int end, String sort) {

        List<ReviewDTO> list = new ArrayList<>();

        String orderBy = "ORDER BY review_date DESC";

        if ("rate".equals(sort)) {
            orderBy = "ORDER BY review_rate DESC, review_date DESC";
        }

        String sql =
            "SELECT * FROM ( " +
            "   SELECT r.review_num, r.rest_area_code, r.user_id, r.review_rate, " +
            "          r.review_contents, r.review_date, r.hidden_flag, p.review_img, " +
            "          ROW_NUMBER() OVER (" + orderBy + ") rnum " +
            "   FROM review r " +
            "   LEFT JOIN review_pic p ON r.review_num = p.review_num " +
            "   WHERE r.rest_area_code = ? " +
            ") " +
            "WHERE rnum BETWEEN ? AND ?";

        try (Connection con = getConn();
             PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setInt(1, restAreaCode);
            pstmt.setInt(2, start);
            pstmt.setInt(3, end);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {
                ReviewDTO dto = new ReviewDTO();
                dto.setReview_num(rs.getInt("review_num"));
                dto.setRest_area_code(rs.getInt("rest_area_code"));
                dto.setUser_id(rs.getString("user_id"));
                dto.setReview_rate(rs.getInt("review_rate"));
                dto.setReview_contents(rs.getString("review_contents"));
                dto.setReview_img(rs.getString("review_img"));
                dto.setReview_date(rs.getDate("review_date"));
                dto.setHidden_flag(rs.getString("hidden_flag"));

                list.add(dto);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    /* -----------------------------
       3. 리뷰 단건 조회 (review_pic JOIN 추가)
       ----------------------------- */
    public ReviewDTO selectReview(int reviewNum){

        ReviewDTO dto = null;

        String sql =
            "SELECT r.review_num, r.rest_area_code, r.review_rate, r.review_contents, " +
            "       r.review_date, r.user_id, p.review_img, d.rest_area_name " +
            "FROM review r " +
            "LEFT JOIN review_pic p ON r.review_num = p.review_num " +
            "LEFT JOIN rest_area_detail d ON r.rest_area_code = d.rest_area_code " +
            "WHERE r.review_num = " + reviewNum;

        Connection con = null;
        Statement stmt = null;
        ResultSet rs = null;

        try{
            con = getConn();
            stmt = con.createStatement();
            rs = stmt.executeQuery(sql);

            if(rs.next()){
                dto = new ReviewDTO();
                dto.setReview_num(rs.getInt("review_num"));
                dto.setRest_area_code(rs.getInt("rest_area_code"));
                dto.setReview_rate(rs.getInt("review_rate"));
                dto.setReview_contents(rs.getString("review_contents"));
                dto.setReview_date(rs.getDate("review_date"));
                dto.setUser_id(rs.getString("user_id"));
                dto.setReview_img(rs.getString("review_img"));
                dto.setRest_area_name(rs.getString("rest_area_name"));
            }
        }catch(Exception e){
            e.printStackTrace();
        }finally{
            try{ DbConn.getInstance("jdbc/dbcp").dbClose(rs, stmt, con);}catch(Exception e){}
        }
        return dto;
    }

    /* -----------------------------
       리뷰 수정 (review + review_pic)
       ----------------------------- */
    public int updateReview(ReviewDTO dto){

        int cnt = 0;

        String reviewSql =
            "UPDATE review SET " +
            "review_rate = ?, " +
            "review_contents = ? " +
            "WHERE review_num = ?";

        String checkPicSql =
            "SELECT COUNT(*) FROM review_pic WHERE review_num = ?";

        String insertPicSql =
            "INSERT INTO review_pic (review_num, review_img) VALUES (?, ?)";

        String updatePicSql =
            "UPDATE review_pic SET review_img = ? WHERE review_num = ?";

        try (Connection con = getConn()) {

            try (PreparedStatement pstmt = con.prepareStatement(reviewSql)) {
                pstmt.setInt(1, dto.getReview_rate());
                pstmt.setString(2, dto.getReview_contents());
                pstmt.setInt(3, dto.getReview_num());
                cnt = pstmt.executeUpdate();
            }

            if(dto.getReview_img() != null){

                int picCnt = 0;

                try (PreparedStatement chk = con.prepareStatement(checkPicSql)) {
                    chk.setInt(1, dto.getReview_num());
                    try (ResultSet rs = chk.executeQuery()) {
                        if(rs.next()) picCnt = rs.getInt(1);
                    }
                }

                if(picCnt > 0){
                    try (PreparedStatement up = con.prepareStatement(updatePicSql)) {
                        up.setString(1, dto.getReview_img());
                        up.setInt(2, dto.getReview_num());
                        up.executeUpdate();
                    }
                } else {
                    try (PreparedStatement ins = con.prepareStatement(insertPicSql)) {
                        ins.setInt(1, dto.getReview_num());
                        ins.setString(2, dto.getReview_img());
                        ins.executeUpdate();
                    }
                }
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return cnt;
    }

    /* -----------------------------
       리뷰 삭제 (review_pic → review)
       ----------------------------- */
    public int deleteReview(int reviewNum){

        int cnt = 0;

        String deletePicSql =
            "DELETE FROM review_pic WHERE review_num = ?";

        String deleteReviewSql =
            "DELETE FROM review WHERE review_num = ?";

        try (Connection con = getConn()) {

            try (PreparedStatement pstmt = con.prepareStatement(deletePicSql)) {
                pstmt.setInt(1, reviewNum);
                pstmt.executeUpdate();
            }

            try (PreparedStatement pstmt = con.prepareStatement(deleteReviewSql)) {
                pstmt.setInt(1, reviewNum);
                cnt = pstmt.executeUpdate();
            }

        } catch(Exception e){
            e.printStackTrace();
        }

        return cnt;
    }

    /* -----------------------------
       리뷰 등록 (review + review_pic 분리 저장)
       ----------------------------- */
    public int insertReview(ReviewDTO dto) {

        int cnt = 0;
        int reviewNum = 0;

        String reviewSql =
            "INSERT INTO review ( " +
            " review_num, review_rate, review_contents, review_date, " +
            " hidden_flag, user_id, rest_area_code " +
            ") VALUES ( " +
            " SEQ_REVIEW.NEXTVAL, ?, ?, SYSDATE, 'N', ?, ? " +
            ")";

        String seqSql = "SELECT SEQ_REVIEW.CURRVAL FROM dual";

        String picSql =
            "INSERT INTO review_pic (review_num, review_img) VALUES (?, ?)";

        try (Connection con = getConn()) {

            try (PreparedStatement pstmt = con.prepareStatement(reviewSql)) {
                pstmt.setDouble(1, dto.getReview_rate());
                pstmt.setString(2, dto.getReview_contents());
                pstmt.setString(3, dto.getUser_id());
                pstmt.setInt(4, dto.getRest_area_code());
                cnt = pstmt.executeUpdate();
            }

            try (Statement stmt = con.createStatement();
                 ResultSet rs = stmt.executeQuery(seqSql)) {
                if(rs.next()) {
                    reviewNum = rs.getInt(1);
                }
            }

            if(dto.getReview_img() != null){
                try (PreparedStatement picPstmt = con.prepareStatement(picSql)) {
                    picPstmt.setInt(1, reviewNum);
                    picPstmt.setString(2, dto.getReview_img());
                    picPstmt.executeUpdate();
                }
            }


        } catch (Exception e) {
            e.printStackTrace();
        }

        return cnt;
    }

    public int selectSatisfiedReviewCount(int restAreaCode) throws SQLException {
        int cnt = 0;

        String sql = """
            SELECT COUNT(*)
            FROM review
            WHERE rest_area_code = ?
              AND review_rate >= 4
              AND hidden_flag = 'N'
        """;

        try (Connection con = getConn();
             PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setInt(1, restAreaCode);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    cnt = rs.getInt(1);
                }
            }
        }
        return cnt;
    }
    
    public String selectRestAreaName(int restAreaCode) {

        String name = null;

        String sql =
            "SELECT rest_area_name " +
            "FROM rest_area_detail " +
            "WHERE rest_area_code = ?";

        try (Connection con = getConn();
             PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setInt(1, restAreaCode);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    name = rs.getString("rest_area_name");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return name;
    }

    /* -----------------------------
       휴게소 전체 리뷰 평균 별점
       ----------------------------- */
    public double selectAverageRating(int restAreaCode) {

        double avg = 0.0;

        String sql =
            "SELECT NVL(AVG(review_rate), 0) " +
            "FROM review " +
            "WHERE rest_area_code = ? " +
            "AND hidden_flag = 'N'";

        try (Connection con = getConn();
             PreparedStatement pstmt = con.prepareStatement(sql)) {

            pstmt.setInt(1, restAreaCode);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    avg = rs.getDouble(1);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return avg;
    }

}
