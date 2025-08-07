<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add New Train - Railway Reservation</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #ffffff;
            min-height: 100vh;
            padding: 20px;
        }
        
        .admin-container {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            max-width: 800px;
            margin: 0 auto;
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
        
        .form-label {
            color: #FFFFFF;
        }
        
        .form-control, .form-select {
            background-color: rgba(255, 255, 255, 0.1);
            border: none;
            color: #FFFFFF;
            padding: 10px 15px;
        }
        
        .form-control::placeholder, .form-select:invalid {
            color: #cccccc;
        }
        
        .form-control:focus, .form-select:focus {
            background-color: rgba(255, 255, 255, 0.15);
            color: #ffffff;
            box-shadow: none;
            border: 1px solid #E96EC6;
        }
        
        .btn-admin {
            background-color: #E96EC6;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
            transition: 0.3s ease;
            width: 100%;
        }
        
        .btn-admin:hover {
            background-color: #F189C7;
        }
        
        .alert-box {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1000;
            max-width: 400px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="admin-container">
            <div class="page-title">Add New Train</div>
            
            <%-- Display error/success messages --%>
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger">
                    <%= "1".equals(request.getParameter("error")) ? 
                        "Failed to add train. Please try again." : 
                        "Invalid input data. Please check your entries." %>
                </div>
            <% } %>
            <% if (request.getParameter("success") != null) { %>
                <div class="alert alert-success">
                    Train added successfully!
                </div>
            <% } %>
            
            <form method="post" action="ProcessAddTrain.jsp">
                <div class="form-group mb-4">
                    <label class="form-label">Train Name</label>
                    <input type="text" name="trainName" class="form-control" placeholder="Enter train name" required>
                </div>
                
                <div class="form-group mb-4">
                    <label class="form-label">Train Number</label>
                    <input type="text" name="trainNumber" class="form-control" placeholder="Enter train number" required>
                </div>
                
                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label">From Station</label>
                        <input type="text" name="fromStation" class="form-control" placeholder="Departure station" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">To Station</label>
                        <input type="text" name="toStation" class="form-control" placeholder="Arrival station" required>
                    </div>
                </div>
                
                <div class="row mb-4">
                    <div class="col-md-6">
                        <label class="form-label">Departure Time</label>
                        <input type="time" name="departureTime" class="form-control" required>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Arrival Time</label>
                        <input type="time" name="arrivalTime" class="form-control" required>
                    </div>
                </div>
                
                <div class="row mb-4">
                    <div class="col-md-4">
                        <label class="form-label">Sleeper Seats</label>
                        <input type="number" name="sleeperSeats" class="form-control" min="0" value="50" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">AC Seats</label>
                        <input type="number" name="acSeats" class="form-control" min="0" value="30" required>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Chair Car Seats</label>
                        <input type="number" name="chairCarSeats" class="form-control" min="0" value="40" required>
                    </div>
                </div>
                
                <div class="text-center mt-4">
                    <button type="submit" class="btn btn-admin">ADD TRAIN</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
    // Auto-dismiss alerts after 5 seconds
    setTimeout(function() {
        var alerts = document.querySelectorAll('.alert');
        alerts.forEach(function(alert) {
            var bsAlert = new bootstrap.Alert(alert);
            bsAlert.close();
        });
    }, 5000);
    </script>
</body>
</html>