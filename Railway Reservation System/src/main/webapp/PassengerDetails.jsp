<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Passenger Details - Online Railway Reservation</title>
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
        .radio-group {
            display: flex;
            gap: 15px;
            margin-bottom: 15px;
        }
        .radio-option {
            display: flex;
            align-items: center;
        }
        .progress-bar {
            background-color: #E96EC6;
        }
        .passenger-card {
            background-color: rgba(255, 255, 255, 0.05);
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 3px solid #E96EC6;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="page-title">ONLINE RAILWAY RESERVATION PLATFORM</div>
    
    <!-- Progress Bar -->
    <div class="progress-container mb-4">
        <div class="d-flex justify-content-between mb-2">
            <span>Passenger Details</span>
            <span>Payment</span>
            <span>Confirmation</span>
        </div>
        <div class="progress">
            <div class="progress-bar" id="progressBar" role="progressbar" style="width: 33%"></div>
        </div>
    </div>
    
    <!-- Journey Details -->
    <div class="container-box">
        <div class="section-title">Journey Details</div>
        <div class="row">
            <div class="col-md-6">
                <p><strong>Train:</strong> <%= request.getParameter("trainName") %> (<%= request.getParameter("trainNumber") %>)</p>
                <p><strong>From:</strong> <%= request.getParameter("fromStation") %> at <%= request.getParameter("departureTime") %></p>
                <p><strong>To:</strong> <%= request.getParameter("toStation") %> at <%= request.getParameter("arrivalTime") %></p>
            </div>
            <div class="col-md-6">
                <p><strong>Date of Journey:</strong> <%= request.getParameter("journeyDate") %></p>
                <p><strong>Class:</strong> <%= request.getParameter("travelClass") %></p>
                <p><strong>Duration:</strong> <%= request.getParameter("travelDuration") %></p>
            </div>
        </div>
    </div>
    
    <!-- Passenger Details Form -->
    <form id="bookingForm" action="ProcessBooking.jsp" method="post">
        <input type="hidden" name="trainId" value="<%= request.getParameter("trainId") %>">
        <input type="hidden" name="trainName" value="<%= request.getParameter("trainName") %>">
        <input type="hidden" name="trainNumber" value="<%= request.getParameter("trainNumber") %>">
        <input type="hidden" name="fromStation" value="<%= request.getParameter("fromStation") %>">
        <input type="hidden" name="toStation" value="<%= request.getParameter("toStation") %>">
        <input type="hidden" name="departureTime" value="<%= request.getParameter("departureTime") %>">
        <input type="hidden" name="arrivalTime" value="<%= request.getParameter("arrivalTime") %>">
        <input type="hidden" name="journeyDate" value="<%= request.getParameter("journeyDate") %>">
        <input type="hidden" name="travelClass" value="<%= request.getParameter("travelClass") %>">
        <input type="hidden" name="travelDuration" value="<%= request.getParameter("travelDuration") %>">
        
        <div class="container-box">
            <div class="section-title">Passenger Details</div>
            <div class="passenger-card">
                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label">Full Name</label>
                        <input type="text" class="form-control" name="passenger_1_fullName" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Gender</label>
                        <div class="radio-group">
                            <div class="radio-option">
                                <input type="radio" name="passenger_1_gender" value="Male" checked>
                                <label>Male</label>
                            </div>
                            <div class="radio-option">
                                <input type="radio" name="passenger_1_gender" value="Female">
                                <label>Female</label>
                            </div>
                            <div class="radio-option">
                                <input type="radio" name="passenger_1_gender" value="Other">
                                <label>Other</label>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label">Age</label>
                        <input type="number" class="form-control" name="passenger_1_age" required min="1">
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">ID Proof Type</label>
                        <select class="form-select" name="passenger_1_idProofType" required>
                            <option value="Aadhar" selected>Aadhar</option>
                            <option value="Passport">Passport</option>
                            <option value="Driver License">Driver License</option>
                            <option value="Voter ID">Voter ID</option>
                        </select>
                    </div>
                </div>
                <div class="row">
                    <div class="col-md-6">
                        <label class="form-label">ID Number</label>
                        <input type="text" class="form-control" name="passenger_1_idProofNumber" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Berth Preference</label>
                        <select class="form-select" name="passenger_1_berthPreference">
                            <option value="" selected>No Preference</option>
                            <option value="Lower">Lower</option>
                            <option value="Middle">Middle</option>
                            <option value="Upper">Upper</option>
                            <option value="Side Lower">Side Lower</option>
                            <option value="Side Upper">Side Upper</option>
                        </select>
                    </div>
                </div>
            </div>
        </div>
        
        <!-- Contact Information -->
        <div class="container-box">
            <div class="section-title">Contact Information</div>
            <div class="row mb-4">
                <div class="col-md-6">
                    <label class="form-label">Contact Email</label>
                    <input type="email" class="form-control" name="contactEmail" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Mobile Number</label>
                    <input type="tel" class="form-control" name="contactMobile" required>
                </div>
            </div>
        </div>
        
        <div class="text-center">
            <button type="submit" class="btn btn-custom btn-lg">PROCEED TO PAYMENT</button>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>