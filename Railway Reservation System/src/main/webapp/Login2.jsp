<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Online Railway Reservation</title>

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
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 20px;
  }

  .login-box {
    background-color: rgba(255, 255, 255, 0.08);
    backdrop-filter: blur(10px);
    padding: 30px;
    border-radius: 20px;
    max-width: 450px;
    width: 100%;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
  }

  .form-label {
    color: #ffffff;
  }

  .form-control {
    background-color: rgba(255, 255, 255, 0.1);
    border: none;
    color: #ffffff;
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

  .login-title {
    font-size: 1.8rem;
    font-weight: 600;
    text-align: center;
    margin-bottom: 25px;
    background: white;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
  }

  .btn-custom {
    background-color: #E96EC6;
    color: #ffffff;
    border: none;
    transition: 0.3s ease;
  }

  .btn-custom:hover {
    background-color: #F189C7;
  }

  a {
    color: #87C0F3;
    text-decoration: none;
  }

  a:hover {
    text-decoration: underline;
  }
</style>
</head>
<body>

<div class="login-box">
  <div class="login-title">Login</div>

  <form method="post" action="log2.jsp">

    <div class="mb-3">
      <label class="form-label">Username</label>
      <input type="text" class="form-control" name="username" placeholder="Enter Username" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Password</label>
      <input type="password" class="form-control" name="password" placeholder="Enter Password" required>
    </div>

    <div class="text-center">
      <button type="submit" class="btn btn-custom w-100 mb-3">Login</button>
    </div>

    <div class="text-center">
      Don’t have an account? <a href="Registration2.jsp">Sign up here</a>
    </div>

  </form>
</div>

</body>
</html>