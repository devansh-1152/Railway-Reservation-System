<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String pnr = request.getParameter("pnr");
String ticketNumber = request.getParameter("ticket");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cancel Ticket - Online Railway Reservation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #ffffff;
            min-height: 100vh;
            padding: 20px;
        }
        .container-box {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            margin-bottom: 30px;
            text-align: center;
        }
        .page-title {
            font-size: 2rem;
            font-weight: 600;
            text-align: center;
            margin-bottom: 30px;
            background: linear-gradient(90deg, #E96EC6, #F189C7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .btn-confirm {
            background-color: #d9534f;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
            margin-right: 10px;
        }
        .btn-back {
            background-color: #6EC7E9;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
        }
        .refund-info {
            background-color: rgba(255, 255, 255, 0.05);
            border-radius: 10px;
            padding: 15px;
            margin: 20px 0;
            border-left: 3px solid #E96EC6;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="page-title">CANCEL TICKET</div>
    
    <div class="container-box">
        <h3>Confirm Ticket Cancellation</h3>
        <div class="ticket-info">
            <p><strong>PNR Number:</strong> <%= pnr %></p>
            <p><strong>Ticket Number:</strong> <%= ticketNumber %></p>
        </div>
        
        <div class="refund-info">
            <h5>Refund Information</h5>
            <p>Cancellation charges: ₹50.00</p>
            <p>Estimated refund: ₹450.00</p>
            <p>Refund will be processed to your original payment method within 5-7 business days.</p>
        </div>
        
        <form action="ProcessCancellation.jsp" method="post">
            <input type="hidden" name="pnr" value="<%= pnr %>">
            <input type="hidden" name="ticketNumber" value="<%= ticketNumber %>">
            <button type="submit" class="btn btn-confirm">CONFIRM CANCELLATION</button>
            <a href="MyBookings.jsp" class="btn btn-back">GO BACK</a>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>