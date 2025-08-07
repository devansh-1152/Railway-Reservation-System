<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.net.DAO.TrainDAO, com.net.bean.TrainBean, java.util.List,java.util.Set,java.util.HashSet" %>
<%
// Get unique stations from database for dropdowns
Set<String> stations = new HashSet<>();
List<TrainBean> allTrains = TrainDAO.getAllTrains();
for (TrainBean train : allTrains) {
    stations.add(train.getFromStation());
    stations.add(train.getToStation());
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Tickets - Online Railway Reservation</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>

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
        .navbar {
            background: #000000 !important;
            padding: 15px 0; margin-bottom:50px;
        }

        .navbar-brand, .nav-link {
            color: #E96EC6 !important;
        }

        .btn-light {
            background-color: rgba(255, 255, 255, 0.1);
            border: none;
            color: #E96EC6 !important;
        }

        .btn-warning {
            background-color: #E96EC6;
            border: none;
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

        .btn-custom {
            background-color: #E96EC6;
            color: #ffffff;
            border: none;
            padding: 10px 25px;
            font-weight: 600;
            transition: 0.3s ease;
        }

        .btn-custom:hover {
            background-color: #F189C7;
        }

        .train-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            margin-bottom: 30px;
        }

        .train-table th {
            background-color: rgba(233, 110, 198, 0.2);
            color: #E96EC6;
            padding: 12px 15px;
            text-align: left;
        }

        .train-table td {
            padding: 12px 15px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .train-table tr:hover {
            background-color: rgba(255, 255, 255, 0.05);
        }

        .available {
            color: #4CAF50;
        }

        .waiting {
            color: #FFC107;
        }

        .user-info-box {
            background-color: rgba(255, 255, 255, 0.05);
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            border-left: 3px solid #E96EC6;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="#" style="color: #E96EC6 !important;">TrainEase</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item"><a class="nav-link" href="Homepage/HomePage.jsp" style="color: #E96EC6 !important;">Home</a></li>
                <li class="nav-item"><a class="nav-link active" href="#" style="color: white !important; font-weight: bold;">Book Ticket</a></li>
                <li class="nav-item"><a class="nav-link" href="#" style="color: #E96EC6 !important;">My Bookings</a></li>
                <li class="nav-item"><a class="nav-link" href="ContactUs.jsp" style="color: #E96EC6 !important;">Contact Us</a></li>
            </ul>
        </div>
    </div>
</nav>

<div class="container">
    <div class="page-title">BOOK TRAIN TICKETS</div>
  
    <!-- Search Trains Section -->
    <div class="container-box">
        <div class="section-title">Search Trains</div>
        <form method="post" action="BookTickets.jsp">
            <div class="row mb-4">
                <div class="col-md-6">
                    <label class="form-label">From Station</label>
                    <select class="form-select" name="fromStation" required>
                        <option value="" selected disabled>Select departure station</option>
                        <% for (String station : stations) { %>
                            <% if (!station.matches(".*\\d{2}:\\d{2}.*")) { %>
                                <option class="text-dark" value="<%= station %>"><%= station %></option>
                            <% } %>
                        <% } %>
                    </select>
                </div>
                <div class="col-md-6">
                    <label class="form-label">To Station</label>
                    <select class="form-select" name="toStation" required>
                        <option value="" selected disabled>Select arrival station</option>
                        <% for (String station : stations) { %>
                            <% if (!station.matches(".*\\d{2}:\\d{2}.*")) { %>
                                <option class="text-dark" value="<%= station %>"><%= station %></option>
                            <% } %>
                        <% } %>
                    </select>
                </div>
            </div>
            
            <div class="row mb-4">
                <div class="col-md-6">
                    <label class="form-label">Date of Journey</label>
                    <input type="date" class="form-control" name="journeyDate" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Class</label>
                    <select class="form-select" name="travelClass" required>
                        <option class="text-dark" value="" selected disabled>Select Class</option>
                        <option class="text-dark"value="Sleeper">Sleeper</option>
                        <option class="text-dark"value="AC">AC</option>
                        <option class="text-dark" value="Chair Car">Chair Car</option>
                    </select>
                </div>
            </div>
            
            <div class="text-center">
                <button type="submit" class="btn btn-custom">SEARCH TRAINS</button>
            </div>
        </form>
    </div>
  
    <!-- Available Trains Section -->
<% 
    // Get search parameters from request
    String fromStation = request.getParameter("fromStation");
    String toStation = request.getParameter("toStation");
    String journeyDate = request.getParameter("journeyDate");
    String travelClass = request.getParameter("travelClass");
    
    // Get trains from database based on search criteria
    List<TrainBean> trains = null;
    if (fromStation != null && !fromStation.isEmpty() && 
        toStation != null && !toStation.isEmpty()) {
        trains = TrainDAO.getAvailableTrains(fromStation, toStation, journeyDate, travelClass);
    }
%>
  
    <% if (trains != null && !trains.isEmpty()) { %>
    <div class="container-box">
        <div class="section-title">Available Trains</div>
        <table class="train-table">
            <thead>
                <tr>
                    <th>Train Name</th>
                    <th>Train No.</th>
                    <th>Departure</th>
                    <th>Arrival</th>
                    <th>Duration</th>
                    <th>Available Classes</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% for (TrainBean train : trains) { %>
                <tr>
                    <td><%= train.getTrainName() %></td>
                    <td><%= train.getTrainNumber() %></td>
                    <td><%= train.getDepartureTime() %></td>
                    <td><%= train.getArrivalTime() %></td>
                    <td><%= train.getTravelDuration() %></td>
                    <td>
                        <% if (train.getSleeperSeats() > 0) { %>Sleeper <% } %>
                        <% if (train.getAcSeats() > 0) { %>AC <% } %>
                        <% if (train.getChairCarSeats() > 0) { %>Chair Car<% } %>
                    </td>
                    <td class="<%= train.getStatus().toLowerCase() %>">
                        <%= train.getStatus() %>
                        <% if ("waiting".equals(train.getStatus().toLowerCase())) { %>
                            (WL: <%= train.getWaitingList() %>)
                        <% } %>
                    </td>
                    <td>
                        <form method="post" action="Payment.jsp">
                            <input type="hidden" name="trainId" value="<%= train.getTrainId() %>">
                            <input type="hidden" name="trainName" value="<%= train.getTrainName() %>">
                            <input type="hidden" name="trainNumber" value="<%= train.getTrainNumber() %>">
                            <input type="hidden" name="fromStation" value="<%= fromStation %>">
                            <input type="hidden" name="toStation" value="<%= toStation %>">
                            <input type="hidden" name="departureTime" value="<%= train.getDepartureTime() %>">
                            <input type="hidden" name="arrivalTime" value="<%= train.getArrivalTime() %>">
                            <input type="hidden" name="journeyDate" value="<%= journeyDate %>">
                            <input type="hidden" name="travelClass" value="<%= travelClass %>">
                            <input type="hidden" name="travelDuration" value="<%= train.getTravelDuration() %>">
                            <button type="submit" class="btn btn-sm btn-custom">Book Now</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <% } else if (fromStation != null && toStation != null) { %>
        <div class="container-box text-center">
            <div class="alert alert-info">
                No trains available for the selected route and date.
            </div>
        </div>
    <% } %>
</div>
</body>
</html>