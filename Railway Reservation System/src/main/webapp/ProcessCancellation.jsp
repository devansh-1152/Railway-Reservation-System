<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.net.DAO.PaymentDAO, com.net.DAO.BookingDAO" %>
<%
String pnr = request.getParameter("pnr");
String ticketNumber = request.getParameter("ticketNumber");

// Process cancellation - using whichever DAO actually handles bookings
boolean isCancelled = BookingDAO.cancelBooking(pnr); // Modified to use BookingDAO

if (isCancelled) {
    response.sendRedirect("CancellationSuccess.jsp?pnr=" + pnr + "&ticket=" + ticketNumber);
} else {
    response.sendRedirect("CancellationFailed.jsp?pnr=" + pnr + "&ticket=" + ticketNumber);
}
%>