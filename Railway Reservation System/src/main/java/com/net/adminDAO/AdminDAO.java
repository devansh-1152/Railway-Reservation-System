package com.net.adminDAO;

import com.net.bean.AdminBean;
import com.net.connect.Connect2;
import java.sql.*;

public class AdminDAO {
    private static Connection con;
    private static PreparedStatement ps;
    private static ResultSet rs;
    
    public static int AdLogin(AdminBean admin) {
        int adminId = 0;
        try {
            con = Connect2.getConnection();
            
            // Query to get admin by username and password
            String sql = "SELECT admin_id, password FROM admins WHERE username = ?";
            ps = con.prepareStatement(sql);
            ps.setString(1, admin.getUsername());
            
            rs = ps.executeQuery();
            
            if(rs.next()) {
                String storedHash = rs.getString("password");
                
                // Verify password (plain text comparison - should be hashed in production)
                if(storedHash.equals(admin.getPassword())) {
                    adminId = rs.getInt("admin_id");
                }
                
                // For production, use BCrypt verification instead:
                // if(BCrypt.checkpw(admin.getPassword(), storedHash)) {
                //     adminId = rs.getInt("admin_id");
                // }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeResources();
        }
        return adminId;
    }
    
    public static int registerAdmin(AdminBean admin) throws SQLException {
        int status = 0;
        con = null;
        try {
            con = Connect2.getConnection();
            con.setAutoCommit(false);
            
            // 1. Verify admin code
            if (!verifyAdminCode(admin.getAdminCode())) {
                con.rollback();
                return 0; // Invalid code
            }
            
            // 2. Check for duplicates
            if (isFieldExists("username", admin.getUsername()) || 
                isFieldExists("email", admin.getEmail())) {
                con.rollback();
                return -1; // Duplicate found
            }
            
            // 3. Register admin
            String sql = "INSERT INTO admins (first_name, last_name, email, username, password) " +
                       "VALUES (?, ?, ?, ?, ?)";
            
            ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, admin.getFirstName());
            ps.setString(2, admin.getLastName());
            ps.setString(3, admin.getEmail());
            ps.setString(4, admin.getUsername());
            ps.setString(5, hashPassword(admin.getPassword()));
            
            status = ps.executeUpdate();
            
            if (status > 0) {
                ResultSet generatedKeys = ps.getGeneratedKeys();
                if (generatedKeys.next()) {
                    admin.setAdminId(generatedKeys.getInt(1));
                }
                con.commit();
            }
        } catch (SQLException e) {
            if (con != null) con.rollback();
            throw e;
        } finally {
            closeResources();
        }
        return status;
    }
    
    private static boolean verifyAdminCode(String code) throws SQLException {
        String sql = "SELECT code_id FROM admin_codes WHERE code = ? AND is_used = 0";
        ps = con.prepareStatement(sql);
        ps.setString(1, code);
        rs = ps.executeQuery();
        
        if (rs.next()) {
            String updateSql = "UPDATE admin_codes SET is_used = 1 WHERE code_id = ?";
            try (PreparedStatement updatePs = con.prepareStatement(updateSql)) {
                updatePs.setInt(1, rs.getInt("code_id"));
                return updatePs.executeUpdate() > 0;
            }
        }
        return false;
    }
    
    private static boolean isFieldExists(String field, String value) throws SQLException {
        String sql = String.format("SELECT admin_id FROM admins WHERE %s = ?", field);
        ps = con.prepareStatement(sql);
        ps.setString(1, value);
        rs = ps.executeQuery();
        return rs.next();
    }
    
    private static String hashPassword(String password) {
        // In production, use:
        // return BCrypt.hashpw(password, BCrypt.gensalt());
        return password; // Remove this in production - use proper hashing
    }
    
    private static void closeResources() {
        try {
            if (rs != null) rs.close();
            if (ps != null) ps.close();
            if (con != null) {
                con.setAutoCommit(true);
                con.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}