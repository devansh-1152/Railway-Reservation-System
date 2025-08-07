<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.net.DAO.BookingDAO, com.net.bean.BookingBean, java.util.*, java.text.SimpleDateFormat" %>
<%
// Generate a shorter unique booking reference (max 20 chars)
String bookingRef = "B" + new SimpleDateFormat("yyMMddHHmm").format(new Date()) + 
                   (int)(Math.random() * 100);

// Create and save the booking
BookingBean booking = new BookingBean();
booking.setBookingRef(bookingRef);
booking.setTrainId(Integer.parseInt(request.getParameter("trainId")));
booking.setTrainName(request.getParameter("trainName"));
booking.setTrainNumber(request.getParameter("trainNumber"));
booking.setFromStation(request.getParameter("fromStation"));
booking.setToStation(request.getParameter("toStation"));
booking.setDepartureTime(request.getParameter("departureTime"));
booking.setArrivalTime(request.getParameter("arrivalTime"));
booking.setJourneyDate(request.getParameter("journeyDate"));
booking.setTravelClass(request.getParameter("travelClass"));
booking.setContactEmail(request.getParameter("contactEmail"));
booking.setContactMobile(request.getParameter("contactMobile"));
booking.setStatus("Pending Payment"); // Will be updated after payment

// Save the booking
BookingDAO.createBooking(booking);

// Create and save passenger
BookingBean passenger = new BookingBean();
passenger.setBookingRef(bookingRef);
passenger.setPassengerName(request.getParameter("passenger_1_fullName"));
passenger.setPassengerGender(request.getParameter("passenger_1_gender"));
passenger.setPassengerAge(Integer.parseInt(request.getParameter("passenger_1_age")));
passenger.setIdProofType(request.getParameter("passenger_1_idProofType"));
passenger.setIdProofNumber(request.getParameter("passenger_1_idProofNumber"));
passenger.setBerthPreference(request.getParameter("passenger_1_berthPreference"));
passenger.setPassengerNumber(1); // For first passenger

// Save passenger
BookingDAO.savePassenger(passenger);

// Redirect to payment page with booking reference
response.sendRedirect("Payment.jsp?bookingRef=" + bookingRef);
%>