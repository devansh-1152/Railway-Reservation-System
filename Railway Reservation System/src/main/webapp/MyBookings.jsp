<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.net.DAO.PaymentDAO, com.net.bean.PaymentBean" %>
<%
PaymentBean payment = PaymentDAO.getLatestPayment();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Booking - Online Railway Reservation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #ffffff;
            min-height: 100vh;
            padding: 20px;
        }
        
        .booking-container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .booking-card {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            border-left: 4px solid #E96EC6;
        }
        
        .booking-title {
            color: #E96EC6;
            font-size: 1.5rem;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .booking-detail {
            margin-bottom: 12px;
        }
        
        .detail-label {
            color: #F189C7;
            display: inline-block;
            width: 120px;
        }
        
        .btn-group {
            margin-top: 25px;
            text-align: center;
        }
        
        .btn-home {
            background-color: #6EC7E9;
            padding: 8px 25px;
            margin-right: 10px;
        }
        
        .btn-cancel {
            background-color: #E96EC6;
            padding: 8px 25px;
        }
        
        .no-booking {
            text-align: center;
            padding: 40px;
            background-color: rgba(255, 255, 255, 0.08);
            border-radius: 15px;
        }
    </style>
</head>
<body>
<div class="container booking-container">
    <h1 class="text-center mb-4" style="background: linear-gradient(90deg, #E96EC6, #F189C7); 
        -webkit-background-clip: text; -webkit-text-fill-color: transparent;">
        MY BOOKING
    </h1>
    
    <% if (payment != null) { %>
    <div class="booking-card">
        <h3 class="booking-title">Ticket Details</h3>
        
        <div class="booking-detail">
            <span class="detail-label">Passenger:</span>
            <%= payment.getCardHolderName() %>
        </div>
        
        <div class="booking-detail">
            <span class="detail-label">PNR Number:</span>
            <%= payment.getPnrNumber() %>
        </div>
        
        <div class="booking-detail">
            <span class="detail-label">Ticket Number:</span>
            <%= payment.getTicketNumber() %>
        </div>
        
        <div class="booking-detail">
            <span class="detail-label">Status:</span>
            <span style="color: #4CAF50;">Confirmed</span>
        </div>
        
        <div class="btn-group">
            <a href="Homepage.jsp" class="btn btn-home">BACK TO HOME</a>
            <a href="CancelTicket.jsp?pnr=<%= payment.getPnrNumber() %>&ticket=<%= payment.getTicketNumber() %>" 
               class="btn btn-cancel">CANCEL TICKET</a>
        </div>
    </div>
    <% } else { %>
    <div class="no-booking">
        <h4>No booking found</h4>
        <p class="mt-3">You don't have any active bookings</p>
        <a href="BookTickets.jsp" class="btn mt-3" style="background-color: #E96EC6;">BOOK TICKET</a>
    </div>
    <% } %>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>