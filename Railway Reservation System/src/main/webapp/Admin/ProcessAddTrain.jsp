<%@ page import="com.net.DAO.TrainDAO, com.net.bean.TrainBean" %>
<%@ page import="java.sql.SQLException" %>
<%
try {
    TrainBean train = new TrainBean();
    train.setTrainName(request.getParameter("trainName"));
    train.setTrainNumber(request.getParameter("trainNumber"));
    train.setFromStation(request.getParameter("fromStation"));
    train.setToStation(request.getParameter("toStation"));
    train.setDepartureTime(request.getParameter("departureTime"));
    train.setArrivalTime(request.getParameter("arrivalTime"));
    train.setSleeperSeats(Integer.parseInt(request.getParameter("sleeperSeats")));
    train.setAcSeats(Integer.parseInt(request.getParameter("acSeats")));
    train.setChairCarSeats(Integer.parseInt(request.getParameter("chairCarSeats")));
    
    if (TrainDAO.addTrain(train)) {
    	out.print("<script> alert('Train Added Successfully...'); window.open('TrainManagement.jsp','_self'); </script>");
    } else {
        response.sendRedirect("AddTrain.jsp?error=1");
    }
} catch (NumberFormatException e) {
    response.sendRedirect("AddTrain.jsp?error=2");
} 
%>