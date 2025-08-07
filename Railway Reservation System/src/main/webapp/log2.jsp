<%@ page import="com.net.DAO.UserDAO2" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h2>Login Status</h2>
        </div>
        <div class="card-body">
            <jsp:useBean id="obj" class="com.net.bean.UserBean2" />
            <jsp:setProperty property="*" name="obj"/>
            
            <%
            if (obj.getUsername() == null || obj.getPassword() == null) {
                out.print("<div class='alert alert-danger'>Username and password are required</div>");
                out.print("<a href='Login2.jsp' class='btn btn-warning'>Go Back</a>");
                return;
            }
            
            int loginStatus = UserDAO2.Login(obj);
            
            if (loginStatus > 0) {
                session.setAttribute("username", obj.getUsername());
                out.print("<div class='alert alert-success'>");
                out.print("<h4>Login Successful!</h4>");
                out.print("<p>Welcome back! Directing to Ticket Booking...</p>");
                out.print("</div>");
                response.setHeader("Refresh", "3;url=BookTickets.jsp");
            } else {
                out.print("<div class='alert alert-danger'>");
                out.print("<h4>Login Failed</h4>");
                out.print("<p>Invalid username or password. Please try again.</p>");
                out.print("</div>");
                out.print("<a href='Login2.jsp' class='btn btn-warning'>Try Again</a>");
            }
            %>
        </div>
    </div>
</body>
</html>