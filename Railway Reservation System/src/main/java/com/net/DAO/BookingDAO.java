package com.net.DAO;

import com.net.bean.BookingBean;
import com.net.connect.Connect2;
import java.sql.*;
import java.util.*;

public class BookingDAO {
    public static void savePassenger(BookingBean passenger) throws SQLException {
        String sql = "INSERT INTO passengers (booking_ref, passenger_name, passenger_age, passenger_gender, " +
                   "id_proof_type, id_proof_number, berth_preference, passenger_number, " +
                   "coach_number, seat_number, berth_type) " +
                   "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, passenger.getBookingRef());
            stmt.setString(2, passenger.getPassengerName());
            stmt.setInt(3, passenger.getPassengerAge());
            stmt.setString(4, passenger.getPassengerGender());
            stmt.setString(5, passenger.getIdProofType());
            stmt.setString(6, passenger.getIdProofNumber());
            stmt.setString(7, passenger.getBerthPreference());
            stmt.setInt(8, passenger.getPassengerNumber());
            stmt.setString(9, passenger.getCoachNumber());
            stmt.setString(10, passenger.getSeatNumber());
            stmt.setString(11, passenger.getBerthType());
            
            stmt.executeUpdate();
            
            try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    passenger.setBookingId(generatedKeys.getInt(1));
                }
            }
        }
    }

    public static List<BookingBean> getPassengersByBookingRef(String bookingRef) throws SQLException {
        List<BookingBean> passengers = new ArrayList<>();
        String sql = "SELECT p.*, b.train_name, b.train_number, b.from_station, b.to_station, " +
                    "b.departure_time, b.arrival_time, b.journey_date, b.travel_class, " +
                    "b.contact_email, b.contact_mobile, b.status " +
                    "FROM passengers p JOIN bookings b ON p.booking_ref = b.booking_ref " +
                    "WHERE p.booking_ref = ? ORDER BY p.passenger_number";
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, bookingRef);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                BookingBean passenger = new BookingBean();
                passenger.setBookingId(rs.getInt("passenger_id"));
                passenger.setBookingRef(rs.getString("booking_ref"));
                passenger.setTrainName(rs.getString("train_name"));
                passenger.setTrainNumber(rs.getString("train_number"));
                passenger.setFromStation(rs.getString("from_station"));
                passenger.setToStation(rs.getString("to_station"));
                passenger.setDepartureTime(rs.getString("departure_time"));
                passenger.setArrivalTime(rs.getString("arrival_time"));
                passenger.setJourneyDate(rs.getString("journey_date"));
                passenger.setTravelClass(rs.getString("travel_class"));
                passenger.setPassengerName(rs.getString("passenger_name"));
                passenger.setPassengerGender(rs.getString("passenger_gender"));
                passenger.setPassengerAge(rs.getInt("passenger_age"));
                passenger.setIdProofType(rs.getString("id_proof_type"));
                passenger.setIdProofNumber(rs.getString("id_proof_number"));
                passenger.setBerthPreference(rs.getString("berth_preference"));
                passenger.setContactEmail(rs.getString("contact_email"));
                passenger.setContactMobile(rs.getString("contact_mobile"));
                passenger.setPassengerNumber(rs.getInt("passenger_number"));
                passenger.setCoachNumber(rs.getString("coach_number"));
                passenger.setSeatNumber(rs.getString("seat_number"));
                passenger.setBerthType(rs.getString("berth_type"));
                passenger.setStatus(rs.getString("status"));
                
                passengers.add(passenger);
            }
        }
        return passengers;
    }

    public static boolean updateBookingStatus(String bookingRef, String status) throws SQLException {
        String sql = "UPDATE bookings SET status = ? WHERE booking_ref = ?";
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setString(2, bookingRef);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    public static boolean createBooking(BookingBean booking) throws SQLException {
        String sql = "INSERT INTO bookings (booking_ref, train_id, train_name, train_number, " +
                   "from_station, to_station, departure_time, arrival_time, journey_date, " +
                   "travel_class, contact_email, contact_mobile, status) " +
                   "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, booking.getBookingRef());
            stmt.setInt(2, booking.getTrainId());
            stmt.setString(3, booking.getTrainName());
            stmt.setString(4, booking.getTrainNumber());
            stmt.setString(5, booking.getFromStation());
            stmt.setString(6, booking.getToStation());
            stmt.setString(7, booking.getDepartureTime());
            stmt.setString(8, booking.getArrivalTime());
            stmt.setString(9, booking.getJourneyDate());
            stmt.setString(10, booking.getTravelClass());
            stmt.setString(11, booking.getContactEmail());
            stmt.setString(12, booking.getContactMobile());
            stmt.setString(13, booking.getStatus());
            
            return stmt.executeUpdate() > 0;
        }
    }
    public static boolean cancelBooking(String pnr) throws SQLException {
        String sql = "DELETE FROM bookings WHERE pnr_number = ?"; // Or UPDATE if you prefer
        
        try (Connection conn = Connect2.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, pnr);
            return stmt.executeUpdate() > 0;
        }
    }
}