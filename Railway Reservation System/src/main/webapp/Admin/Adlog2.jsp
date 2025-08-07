<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ page import="com.net.adminDAO.AdminDAO, com.net.bean.AdminBean" %>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    body {
        background-color: #f8f9fa;
        padding-top: 40px;
    }
    .login-container {
        max-width: 400px;
        margin: 0 auto;
        padding: 20px;
        background: #fff;
        border-radius: 5px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    .spinner {
        width: 3rem;
        height: 3rem;
        margin: 20px auto;
        display: block;
    }
</style>
</head>
<body>
    <div class="container">
        <div class="login-container">
            <% 
            AdminBean ob3 = new AdminBean();
            ob3.setUsername(request.getParameter("adminId")); // Changed from adminusername to adminId
            ob3.setPassword(request.getParameter("password"));
            
            int logStatus = AdminDAO.AdLogin(ob3);
            
            if(logStatus > 0) {
                session.setAttribute("adminname", ob3.getUsername());
                session.setAttribute("adminId", logStatus); // Store admin ID in session
            %>
                <div class="alert alert-success text-center">
                    <h4>Login Successful!</h4>
                    <p>Welcome back, <%= ob3.getUsername() %></p>
                </div>
                <div class="spinner-border text-primary" role="status">
                    <span class="visually-hidden">Loading...</span>
                </div>
                <p class="text-center">Redirecting to dashboard...</p>
                <script>
                    setTimeout(function() {
                        window.location.href = "AdminDash.jsp";
                    }, 1500);
                </script>
            <% } else { %>
                <div class="alert alert-danger">
                    Invalid username or password. Please try again.
                </div>
                <form method="post" action="Adlog2.jsp">
                    <div class="mb-3">
                        <label class="form-label">Admin ID</label>
                        <input type="text" class="form-control" name="adminId" 
                               value="<%= ob3.getUsername() != null ? ob3.getUsername() : "" %>" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Password</label>
                        <input type="password" class="form-control" name="password" required>
                    </div>
                    <button type="submit" class="btn btn-primary w-100">Login</button>
                </form>
            <% } %>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>