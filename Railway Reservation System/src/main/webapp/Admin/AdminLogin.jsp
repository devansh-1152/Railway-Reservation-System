<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - Online Railway Reservation</title>
    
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

        .admin-login-box {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            padding: 30px;
            max-width: 500px;
            width: 100%;
        }

        .login-title {
            background: linear-gradient(90deg, #E96EC6, #F189C7);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 2rem;
            font-weight: 600;
            text-align: center;
            margin-bottom: 25px;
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
            color: #cccccc;
        }

        .form-control:focus {
            background-color: rgba(255, 255, 255, 0.15);
            color: #ffffff;
            box-shadow: none;
            border: 1px solid #E96EC6;
        }

        .btn-admin {
            background-color: #E96EC6;
            color: #ffffff;
            border: none;
            transition: 0.3s ease;
        }

        .btn-admin:hover {
            background-color: #F189C7;
        }

        a {
            color: #87C0F3;
            text-decoration: none;
        }

        a:hover {
            text-decoration: underline;
        }

        .security-note {
            font-size: 0.8rem;
            color: #E96EC6;
            text-align: center;
            margin-top: 20px;
            padding: 10px;
            background-color: rgba(233, 110, 198, 0.1);
            border-radius: 5px;
        }
    </style>
</head>
<body>

<div class="admin-login-box">
    <div class="login-title">Admin Login</div>

    <form method="post" action="Adlog2.jsp">
        <div class="mb-4">
            <label class="form-label">Admin ID</label>
            <input type="text" class="form-control" name="adminId" placeholder="Enter Admin ID" required>
        </div>

        <div class="mb-4">
            <label class="form-label">Password</label>
            <input type="password" class="form-control" name="password" placeholder="Enter Password" required>
        </div>

        <div class="mb-3 form-check">
            <input type="checkbox" class="form-check-input" id="rememberMe">
            <label class="form-check-label" for="rememberMe">Remember me</label>
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-admin w-100 mb-3">Login</button>
        </div>

        <div class="text-center mb-3">
            <a href="AdminForgotPassword.jsp">Forgot Password?</a>
        </div>

        <div class="security-note">
            <i class="fas fa-shield-alt"></i> Restricted Access - Authorized Personnel Only
        </div>
    </form>
</div>

<!-- Font Awesome for icons -->
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

</body>
</html>