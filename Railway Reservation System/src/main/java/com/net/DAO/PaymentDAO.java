package com.net.DAO;

import com.net.bean.PaymentBean;
import com.net.connect.Connect2;
import java.sql.*;

public class PaymentDAO {
    public static boolean savePayment(PaymentBean payment) {
        String sql = "INSERT INTO payments (card_holder_name, pnr_number, ticket_number) VALUES (?, ?, ?)";
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, payment.getCardHolderName());
            stmt.setString(2, payment.getPnrNumber());
            stmt.setString(3, payment.getTicketNumber());
            
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static PaymentBean getLatestPayment() {
        String sql = "SELECT * FROM payments ORDER BY id DESC LIMIT 1";
        PaymentBean payment = null;
        
        try (Connection conn = Connect2.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                payment = new PaymentBean();
                payment.setCardHolderName(rs.getString("card_holder_name"));
                payment.setPnrNumber(rs.getString("pnr_number"));
                payment.setTicketNumber(rs.getString("ticket_number"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return payment;
    }
    public static boolean cancelTicket(String pnr, String ticketNumber) throws SQLException {
        String sql = "UPDATE payments SET status = 'CANCELLED' WHERE pnr_number = ? AND ticket_number = ?";
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, pnr);
            stmt.setString(2, ticketNumber);
            
            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        }
    }
}

