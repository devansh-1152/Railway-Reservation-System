<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.net.DAO.PaymentDAO, com.net.bean.PaymentBean, java.util.*" %>
<%
String cardHolder = request.getParameter("cardHolder");

// Generate random PNR and ticket numbers
Random rand = new Random();
String pnr = "PNR" + (100000 + rand.nextInt(900000));
String ticketNumber = "TKT" + (10000000 + rand.nextInt(90000000));

// Create and save payment
PaymentBean payment = new PaymentBean();
payment.setCardHolderName(cardHolder);
payment.setPnrNumber(pnr);
payment.setTicketNumber(ticketNumber);

boolean paymentSaved = PaymentDAO.savePayment(payment);

if (paymentSaved) {
    response.sendRedirect("Confirmation.jsp?pnr=" + pnr + "&ticketNumber=" + ticketNumber);
} else {
    response.sendRedirect("Payment.jsp?error=payment_failed");
}
%>