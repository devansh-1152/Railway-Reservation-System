<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.net.DAO.TrainDAO, com.net.bean.TrainBean, java.util.List" %>

<%
// Get search parameters from form
String fromStation = request.getParameter("fromStation");
String toStation = request.getParameter("toStation");
String journeyDate = request.getParameter("journeyDate");
String travelClass = request.getParameter("travelClass");

// Store in session for later use
session.setAttribute("fromStation", fromStation);
session.setAttribute("toStation", toStation);
session.setAttribute("journeyDate", journeyDate);
session.setAttribute("travelClass", travelClass);

// Get available trains from database
List<TrainBean> trains = null;
if (fromStation != null && toStation != null) {
    trains = TrainDAO.getAvailableTrains(fromStation, toStation, journeyDate, travelClass);
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Available Trains | RailNet</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #101C3A, #1D2A5A);
            font-family: 'Poppins', sans-serif;
            color: white;
        }
        
        .container-box {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            margin-bottom: 30px;
        }
        
        .train-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
        }
        
        .train-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
        }
        
        .train-number {
            color: #E96EC6;
            font-weight: 600;
        }
        
        .btn-custom {
            background-color: #E96EC6;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 8px;
            font-weight: 600;
            transition: 0.3s ease;
        }
        
        .btn-custom:hover {
            background-color: #F189C7;
            transform: translateY(-2px);
        }
        
        .search-params {
            background: rgba(0, 0, 0, 0.2);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 30px;
        }
        
        .duration-badge {
            background: rgba(233, 110, 198, 0.2);
            color: #E96EC6;
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <div class="container py-5">
        <h1 class="text-center mb-4" style="background: linear-gradient(90deg, #E96EC6, #F189C7); -webkit-background-clip: text; -webkit-text-fill-color: transparent;">
            Available Trains
        </h1>
        
        <div class="container-box">
            <div class="search-params">
                <div class="row">
                    <div class="col-md-4 mb-3">
                        <p><strong>From:</strong> <span class="text-white"><%= fromStation %></span></p>
                    </div>
                    <div class="col-md-4 mb-3">
                        <p><strong>To:</strong> <span class="text-white"><%= toStation %></span></p>
                    </div>
                    <div class="col-md-4 mb-3">
                        <p><strong>Date:</strong> <span class="text-white"><%= journeyDate %></span></p>
                    </div>
                </div>
            </div>
            
            <% if (trains != null && !trains.isEmpty()) { %>
                <div class="row">
                    <% for (TrainBean train : trains) { %>
                        <div class="col-md-6 mb-4">
                            <div class="train-card">
                                <div class="d-flex justify-content-between align-items-start">
                                    <div>
                                        <h3 class="mb-2"><%= train.getTrainName() %></h3>
                                        <p class="train-number mb-2"><%= train.getTrainNumber() %></p>
                                        <p class="mb-1"><%= train.getDepartureTime() %> → <%= train.getArrivalTime() %></p>
                                        <span class="duration-badge"><%= train.getTravelDuration() %></span>
                                    </div>
                                    <div class="text-end">
                                        <form method="post" action="../PassengerDetails.jsp">
                                            <input type="hidden" name="trainId" value="<%= train.getTrainId() %>">
                                            <input type="hidden" name="trainName" value="<%= train.getTrainName() %>">
                                            <input type="hidden" name="trainNumber" value="<%= train.getTrainNumber() %>">
                                            <input type="hidden" name="fromStation" value="<%= fromStation %>">
                                            <input type="hidden" name="toStation" value="<%= toStation %>">
                                            <input type="hidden" name="departureTime" value="<%= train.getDepartureTime() %>">
                                            <input type="hidden" name="arrivalTime" value="<%= train.getArrivalTime() %>">
                                            <input type="hidden" name="journeyDate" value="<%= journeyDate %>">
                                            <input type="hidden" name="travelClass" value="<%= travelClass %>">
                                           
                                        </form>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else if (fromStation != null && toStation != null) { %>
                <div class="alert alert-info text-center" style="background-color: rgba(233, 110, 198, 0.2); border: none; color: white;">
                    No trains available for the selected route and date.
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>