<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
// Store all request parameters in session to use after login
session.setAttribute("bookingParams", request.getParameterMap());

// Redirect to login page with a return URL
String returnUrl = "PassengerDetails.jsp";
response.sendRedirect("Login2.jsp?returnUrl=" + returnUrl);
%>