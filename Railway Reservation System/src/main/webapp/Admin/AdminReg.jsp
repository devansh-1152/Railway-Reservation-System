
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Registration - Online Railway Reservation</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: #DADCEC;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .admin-register-container {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            max-width: 700px;
            width: 100%;
        }

        .form-title {
            background: linear-gradient(90deg, #E96EC6, #F189C7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 2rem;
            font-weight: 600;
            text-align: center;
            margin-bottom: 20px;
        }

        .form-label {
            color: #FFFFFF;
        }

        .form-control {
            background-color: rgba(255, 255, 255, 0.1);
            border: none;
            color: #FFFFFF;
        }

        .form-control::placeholder {
            color: #ccc;
        }

        .form-control:focus {
            background-color: rgba(255, 255, 255, 0.15);
            color: #fff;
            box-shadow: none;
            border: 1px solid #E96EC6;
        }

        .btn-admin {
            background-color: #E96EC6;
            color: #fff;
            border: none;
            transition: 0.3s ease;
        }

        .btn-admin:hover {
            background-color: #F189C7;
        }

        a {
            color: #87C0F3;
        }

        small {
            color: #ccc;
        }

        .admin-code-field {
            position: relative;
        }

        .admin-code-field .form-control {
            padding-right: 120px;
        }

        .admin-code-label {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            background-color: rgba(233, 110, 198, 0.2);
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.8rem;
            color: #E96EC6;
        }
         .error-message {
            color: #ff6b6b;
            font-size: 0.8rem;
            margin-top: 5px;
        }
    </style>
</head>
<body>
<div class="admin-register-container">
    <div class="form-title">Admin Registration</div>
    
<% if(request.getParameter("error") != null) { %>
<div class="alert alert-danger">
<%
    String error = request.getParameter("error");
    String message;
    if ("1".equals(error)) {
        message = "Invalid admin code";
    } else if ("2".equals(error)) {
        message = "Username or email already exists";
    } else if ("3".equals(error)) {
        message = "Passwords don't match";
    } else {
        message = "Registration failed";
    }
    out.print(message);
%>
</div>
<% } %>

    <form method="post" action="Adreg.jsp" id="regForm">
        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label">First Name</label>
                <input type="text" class="form-control" name="firstName" placeholder="Enter First Name" required>
            </div>
            <div class="col-md-6 mb-3">
                <label class="form-label">Last Name</label>
                <input type="text" class="form-control" name="lastName" placeholder="Enter Last Name" required>
            </div>
        </div>

        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" class="form-control" name="email" placeholder="Enter Email Address" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" class="form-control" name="username" placeholder="Create Username" required>
        </div>

             <div class="mb-3">
            <label class="form-label">Password</label>
            <input type="password" class="form-control" name="password" id="password" 
                  placeholder="Create Password" required
                  pattern="^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$">
            <small class="text-muted">Minimum 8 chars with 1 letter, 1 number & 1 special char</small>
            <div class="error-message" id="passwordError"></div>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Confirm Password</label>
            <input type="password" class="form-control" name="confirmPassword" 
                  id="confirmPassword" placeholder="Confirm Password" required>
            <div class="error-message" id="confirmError"></div>
        </div>

        <div class="mb-3 admin-code-field">
            <label class="form-label">Admin Authorization Code</label>
            <input type="password" class="form-control" name="adminCode" placeholder="Enter Admin Code" required>
            <span class="admin-code-label">Required for admin registration</span>
        </div>

        <div class="mb-3 form-check">
            <input type="checkbox" class="form-check-input" id="termsCheck" required>
            <label class="form-check-label" for="termsCheck">I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms & Conditions</a></label>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-admin w-100 mb-3">Register as Admin</button>
        </div>

        <div class="text-center">
            Already have an account? <a href="AdminLogin.jsp">Login here</a>
        </div>
    </form>
</div>

<!-- Terms & Conditions Modal -->
<div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content bg-dark text-white">
            <div class="modal-header">
                <h5 class="modal-title" id="termsModalLabel">Admin Terms & Conditions</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                <h6>Admin Responsibilities</h6>
                <p>As an admin, you will have access to sensitive system functions and user data.</p>
                
                <h6 class="mt-3">Data Protection</h6>
                <p>You are responsible for maintaining the confidentiality of all administrative credentials.</p>
                
                <h6 class="mt-3">Privacy Policy</h6>
                <p>Admin activities are logged and monitored for security purposes.</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>
<script>
document.getElementById('regForm').addEventListener('submit', function(e) {
    const password = document.getElementById('password').value;
    const confirm = document.getElementById('confirmPassword').value;
    
    if(password !== confirm) {
        document.getElementById('confirmError').textContent = "Passwords don't match";
        e.preventDefault();
        return false;
    }
    
    if(!/^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$/.test(password)) {
        document.getElementById('passwordError').textContent = "Password doesn't meet requirements";
        e.preventDefault();
        return false;
    }
    
    return true;
});
</script>

</body>
</html>