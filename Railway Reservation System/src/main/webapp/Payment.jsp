<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Payment - Online Railway Reservation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #ffffff;
            min-height: 100vh;
            padding: 20px;
        }
        .navbar {
            background: black;
            padding: 15px 0;
            margin-bottom: 30px;
        }
        .navbar-brand, .nav-link {
            color: white !important;
        }
        .container-box {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            margin-bottom: 30px;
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
        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 20px;
            color: #E96EC6;
        }
        .form-label {
            color: #FFFFFF;
        }
        .form-control, .form-select {
            background-color: rgba(255, 255, 255, 0.1);
            border: none;
            color: #000000;
            padding: 10px 15px;
        }
        .form-control:focus, .form-select:focus {
            background-color: rgba(255, 255, 255, 0.15);
            border: 1px solid #E96EC6;
            box-shadow: none;
            color: #000000;
        }
        .btn-custom {
            background-color: #E96EC6;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
        }
        .btn-custom:hover {
            background-color: #F189C7;
        }
        .payment-amount {
            font-size: 1.8rem;
            color: #E96EC6;
            text-align: center;
            margin: 20px 0;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="#">TrainEase</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="Homepage/HomePage.jsp">Back To Home</a></li>
                <li class="nav-item"><a class="nav-link" href="BookTickets.jsp">Previous</a></li>
               
   
            </ul>
        </div>
    </div>
</nav>
<%
String error = request.getParameter("error");
if (error != null && error.equals("payment_failed")) {
%>
    <div class="alert alert-danger">
        Payment failed. Please try again with valid card details.
    </div>
<%
}
%>
<div class="container">
    <div class="page-title">ONLINE RAILWAY RESERVATION PLATFORM</div>
    
    <div class="progress-container mb-4">
        <div class="d-flex justify-content-between mb-2">
            <span>Train Selection</span>
            <span>Payment</span>
            <span>Confirmation</span>
        </div>
        <div class="progress">
            <div class="progress-bar" id="progressBar" role="progressbar" style="width: 66%"></div>
        </div>
    </div>
    
    <div class="container-box">
        <div class="section-title">Payment Details</div>
        <div class="payment-amount">
            Amount to Pay: ₹500.00
        </div>
        
        <form id="paymentForm" action="ProcessPayment.jsp" method="post">
            <input type="hidden" name="bookingRef" value="<%= request.getParameter("bookingRef") %>">
            
            <div class="row mb-4">
                <div class="col-md-6">
                    <label class="form-label">Card Holder Name</label>
                    <input type="text" class="form-control" name="cardHolder" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Card Number</label>
                    <input type="text" class="form-control" name="cardNumber" placeholder="1234 5678 9012 3456" required>
                </div>
            </div>
            
            <div class="row mb-4">
                <div class="col-md-4">
                    <label class="form-label">Expiry Date</label>
                    <input type="text" class="form-control" name="expiryDate" placeholder="MM/YY" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">CVV</label>
                    <input type="text" class="form-control" name="cvv" placeholder="123" required>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Card Type</label>
                    <select class="form-select" name="cardType" required>
                        <option value="Visa">Visa</option>
                        <option value="MasterCard">MasterCard</option>
                        <option value="American Express">American Express</option>
                        <option value="Rupay">Rupay</option>
                    </select>
                </div>
            </div>
            
            <div class="text-center">
                <button type="submit" class="btn btn-custom btn-lg">PAY NOW</button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>