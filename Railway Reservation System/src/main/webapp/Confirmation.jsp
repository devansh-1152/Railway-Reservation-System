<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String pnr = request.getParameter("pnr");
String ticketNumber = request.getParameter("ticketNumber");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Booking Confirmation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #ffffff;
            min-height: 100vh;
            padding: 20px;
        }
        .confirmation-box {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            margin-bottom: 30px;
            text-align: center;
        }
        .ticket-info {
            margin: 20px 0;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="confirmation-box">
        <h2>🎉 Booking Confirmed!</h2>
        <div class="ticket-info">
            <p><strong>PNR Number:</strong> <%= pnr %></p>
            <p><strong>Ticket Number:</strong> <%= ticketNumber %></p>
        </div>
        <a href="MyBookings.jsp" class="btn btn-primary">View My Booking</a>
    </div>
</div>
</body>
</html>