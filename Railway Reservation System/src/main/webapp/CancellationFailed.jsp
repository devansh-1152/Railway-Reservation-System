<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
String pnr = request.getParameter("pnr");
String ticketNumber = request.getParameter("ticket");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cancellation Failed - Online Railway Reservation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #ffffff;
            min-height: 100vh;
            padding: 20px;
        }
        .error-box {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            margin-bottom: 30px;
            text-align: center;
        }
        .error-icon {
            font-size: 5rem;
            color: #d9534f;
            margin-bottom: 20px;
        }
        .btn-try-again {
            background-color: #E96EC6;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
            margin-right: 10px;
        }
        .btn-home {
            background-color: #6EC7E9;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="error-box">
        <div class="error-icon">✗</div>
        <h2>Cancellation Failed</h2>
        <div class="ticket-info mt-4">
            <p><strong>PNR Number:</strong> <%= pnr %></p>
            <p><strong>Ticket Number:</strong> <%= ticketNumber %></p>
        </div>
        <div class="alert alert-danger mt-4">
            <p>We couldn't process your cancellation request.</p>
            <p>Please try again later or contact customer support.</p>
        </div>
        <div class="mt-4">
            <a href="CancelTicket.jsp?pnr=<%= pnr %>&ticket=<%= ticketNumber %>" class="btn btn-try-again">TRY AGAIN</a>
            <a href="Homepage.jsp" class="btn btn-home">BACK TO HOME</a>
        </div>
    </div>
</div>
</body>
</html>