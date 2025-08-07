package com.net.DAO;

import com.net.bean.TrainBean;
import com.net.connect.Connect2;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class TrainDAO {
	 public static List<TrainBean> searchTrains(String fromStation, String toStation, 
             String journeyDate, String travelClass) throws SQLException {
List<TrainBean> trains = new ArrayList<>();

String sql = "SELECT t.*, " +
"TIMESTAMPDIFF(HOUR, t.departure_time, t.arrival_time) AS duration_hours, " +
"COUNT(s.seat_id) AS available_seats " +
"FROM trains t " +
"LEFT JOIN seats s ON t.train_id = s.train_id " +
"WHERE s.status = 'AVAILABLE' " +
"AND s.journey_date = ? " +
"AND s.class = ? " +
"AND t.source_station = ? " +
"AND t.destination_station = ? " +
"GROUP BY t.train_id";

try (Connection conn = getConnection();
PreparedStatement stmt = conn.prepareStatement(sql)) {

stmt.setString(1, journeyDate);
stmt.setString(2, travelClass);
stmt.setString(3, fromStation);
stmt.setString(4, toStation);

ResultSet rs = stmt.executeQuery();

while (rs.next()) {
TrainBean train = new TrainBean();
train.setTrainId(rs.getInt("train_id"));
train.setTrainNumber(rs.getString("train_number"));
train.setTrainName(rs.getString("train_name"));
train.setFromStation(rs.getString("source_station"));
train.setToStation(rs.getString("destination_station"));
train.setDepartureTime(rs.getString("departure_time"));
train.setArrivalTime(rs.getString("arrival_time"));
train.setDuration(rs.getString("duration_hours") + " hrs");
train.setAvailableSeats(rs.getInt("available_seats"));
train.setPrice(rs.getDouble("price"));

trains.add(train);
}
}
return trains;
}

private static Connection getConnection() throws SQLException {
// Implement your connection pooling here
return DriverManager.getConnection("jdbc:mysql://localhost:3306/railway", "username", "password");
}
	   public static List<TrainBean> getAllTrains() {
	        List<TrainBean> trains = new ArrayList<>();
	        try (Connection con = Connect2.getConnection();
	             Statement stmt = con.createStatement();
	             ResultSet rs = stmt.executeQuery("SELECT * FROM trains")) {
	            
	            while (rs.next()) {
	                TrainBean train = new TrainBean();
	                train.setTrainId(rs.getInt("train_id"));
	                train.setTrainName(rs.getString("train_name"));
	                train.setTrainNumber(rs.getString("train_number"));
	                train.setFromStation(rs.getString("from_station"));
	                train.setToStation(rs.getString("to_station"));
	                train.setDepartureTime(rs.getString("departure_time"));
	                train.setArrivalTime(rs.getString("arrival_time"));
	                train.setToStation(rs.getString("travel_duration"));
	                train.setSleeperSeats(rs.getInt("sleeper_seats"));
	                train.setAcSeats(rs.getInt("ac_seats"));
	                train.setChairCarSeats(rs.getInt("chair_car_seats"));
	                trains.add(train);
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return trains;
	    }
	    
	    public static List<TrainBean> getAvailableTrains(String fromStation, String toStation, 
	                                                   String journeyDate, String travelClass) {
	        List<TrainBean> trains = new ArrayList<>();
	        String query = "SELECT * FROM trains WHERE from_station = ? AND to_station = ?";
	        
	        try (Connection con = Connect2.getConnection();
	             PreparedStatement ps = con.prepareStatement(query)) {
	            
	            ps.setString(1, fromStation);
	            ps.setString(2, toStation);
	            
	            try (ResultSet rs = ps.executeQuery()) {
	                while (rs.next()) {
	                    TrainBean train = new TrainBean();
	                    train.setTrainId(rs.getInt("train_id"));
	                    train.setTrainName(rs.getString("train_name"));
	                    train.setTrainNumber(rs.getString("train_number"));
	                    train.setFromStation(rs.getString("from_station"));
	                    train.setToStation(rs.getString("to_station"));
	                    train.setDepartureTime(rs.getString("departure_time"));
	                    train.setArrivalTime(rs.getString("arrival_time"));
	                    train.setFromStation(rs.getString("travel_duration"));
	                    train.setSleeperSeats(rs.getInt("sleeper_seats"));
	                    train.setAcSeats(rs.getInt("ac_seats"));
	                    train.setChairCarSeats(rs.getInt("chair_car_seats"));
	                    train.setWaitingList(rs.getInt("waiting_list"));
	                    
	                    // Set status based on selected class availability
	                    if ("Sleeper".equalsIgnoreCase(travelClass)) {
	                        train.setStatus(train.getSleeperSeats() > 0 ? "Available" : "Waiting");
	                    } else if ("AC".equalsIgnoreCase(travelClass)) {
	                        train.setStatus(train.getAcSeats() > 0 ? "Available" : "Waiting");
	                    } else if ("Chair Car".equalsIgnoreCase(travelClass)) {
	                        train.setStatus(train.getChairCarSeats() > 0 ? "Available" : "Waiting");
	                    }
	                    
	                    trains.add(train);
	                }
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return trains;
	    }

// Calculate waiting list if needed
public static int getWaitingListCount(int trainId, String travelClass) {
// Implementation to get waiting list count
return 0; // Replace with actual implementation
}

    public static boolean addTrain(TrainBean train) throws SQLException {
        String sql = "INSERT INTO trains (train_name, train_number, from_station, to_station, " +
                    "departure_time, arrival_time, sleeper_seats, ac_seats, chair_car_seats) " +
                    "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection con = Connect2.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, train.getTrainName());
            ps.setString(2, train.getTrainNumber());
            ps.setString(3, train.getFromStation());
            ps.setString(4, train.getToStation());
            ps.setString(5, train.getDepartureTime());
            ps.setString(6, train.getArrivalTime());
            ps.setInt(7, train.getSleeperSeats());
            ps.setInt(8, train.getAcSeats());
            ps.setInt(9, train.getChairCarSeats());
            
            return ps.executeUpdate() > 0;
        }
    }
    public static boolean updateSeatAvailability(int trainId, String travelClass, int seatsBooked) {
        String column = "";
        switch(travelClass) {
            case "Sleeper": column = "sleeper_seats"; break;
            case "AC": column = "ac_seats"; break;
            case "Chair Car": column = "chair_car_seats"; break;
            default: return false;
        }
        
        String sql = "UPDATE trains SET " + column + " = " + column + " - ? WHERE train_id = ?";
        
        try (Connection con = Connect2.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, seatsBooked);
            ps.setInt(2, trainId);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
 // In TrainDAO.java
    public static boolean assignSeat(int bookingId, String travelClass, String berthPreference) {
        String sql = "UPDATE bookings b " +
                     "JOIN seats s ON b.train_id = s.train_id AND b.journey_date = s.journey_date " +
                     "SET b.coach_number = s.coach_number, " +
                     "    b.seat_number = s.seat_number, " +
                     "    b.berth_type = s.berth_type, " +
                     "    s.is_available = false " +
                     "WHERE b.booking_id = ? " +
                     "AND s.class = ? " +
                     "AND (s.berth_type = ? OR ? IS NULL) " +  // Allow null preference
                     "AND s.is_available = true " +
                     "LIMIT 1";
        
        try (Connection con = Connect2.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, bookingId);
            ps.setString(2, travelClass);
            ps.setString(3, berthPreference);
            ps.setString(4, berthPreference);  // For the OR condition
            
            int updated = ps.executeUpdate();
            return updated > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    public static Map<String, String> getSeatAllocation(int bookingId) {
        Map<String, String> seatInfo = new HashMap<>();
        String sql = "SELECT coach_number, seat_number, berth_type FROM bookings WHERE booking_id = ?";
        
        try (Connection con = Connect2.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, bookingId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    seatInfo.put("coach", rs.getString("coach_number"));
                    seatInfo.put("seat", rs.getString("seat_number"));
                    seatInfo.put("berth", rs.getString("berth_type"));
                } else {
                    seatInfo.put("coach", "Not assigned");
                    seatInfo.put("seat", "Not assigned");
                    seatInfo.put("berth", "Not assigned");
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            seatInfo.put("error", "Error retrieving seat information");
        }
        return seatInfo;
    }
}