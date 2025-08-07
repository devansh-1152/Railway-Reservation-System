<%@ page import="com.net.DAO.UserDAO2" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Status</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-5">
    <div class="card">
        <div class="card-header bg-primary text-white">
            <h2>Registration Status</h2>
        </div>
        <div class="card-body">
            <jsp:useBean id="obj" class="com.net.bean.UserBean2" />
            <jsp:setProperty property="*" name="obj"/>
            
            <%
            // Server-side validation
            if (obj.getUsername() == null || obj.getPassword() == null || 
                obj.getFullName() == null || obj.getAadharNumber() == null) {
                out.print("<div class='alert alert-danger'>All required fields must be filled</div>");
                out.print("<a href='Registration2.jsp' class='btn btn-warning'>Go Back</a>");
                return;
            }
            
            if (!obj.getAadharNumber().matches("\\d{12}")) {
                out.print("<div class='alert alert-danger'>Aadhar must be exactly 12 digits</div>");
                out.print("<a href='Registration2.jsp' class='btn btn-warning'>Go Back</a>");
                return;
            }
            
            int regStatus = UserDAO2.Register(obj);
            
            if (regStatus > 0) {
                out.print("<div class='alert alert-success'>");
                out.print("<h4>Registration Successful!</h4>");
                out.print("<p>Thank you for registering. You may now <a href='Login2.jsp'>login</a> to your account.</p>");
                out.print("</div>");
            } else {
                out.print("<div class='alert alert-danger'>");
                out.print("<h4>Registration Failed</h4>");
                out.print("<p>There was an error processing your registration. Please try again.</p>");
                out.print("<p>Possible reasons: Username already exists or database error.</p>");
                out.print("</div>");
                out.print("<a href='Registration2.jsp' class='btn btn-warning'>Try Again</a>");
            }
            %>
        </div>
    </div>
</body>
</html>