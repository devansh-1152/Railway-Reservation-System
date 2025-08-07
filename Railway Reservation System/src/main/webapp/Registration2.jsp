<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Railway Reservation - Sign Up</title>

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

  .form-container {
    background-color: rgba(255, 255, 255, 0.08);
    backdrop-filter: blur(10px);
    border-radius: 20px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
    padding: 30px;
    max-width: 700px;
    width: 100%;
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

  .form-title {
    background: linear-gradient(90deg, #E96EC6, #F189C7);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    font-size: 2rem;
    font-weight: 600;
    text-align: center;
    margin-bottom: 20px;
  }

  .btn-custom {
    background-color: #E96EC6;
    color: #fff;
    border: none;
    transition: 0.3s ease;
  }

  .btn-custom:hover {
    background-color: #F189C7;
  }

  a {
    color: #87C0F3;
  }

  small {
    color: #ccc;
  }
</style>
</head>
<body>

<div class="form-container">
  <div class="form-title">Online Railway Reservation Registration</div>

  <form method="post" action="reg2.jsp">

    <div class="mb-3">
      <label class="form-label">Username</label>
      <input type="text" class="form-control" name="username" placeholder="Enter Username" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Password</label>
      <input type="password" class="form-control" name="password" placeholder="Enter Password" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Full Name</label>
      <input type="text" class="form-control" name="fullName" placeholder="Enter Your Full Name">
    </div>

    <div class="mb-3">
      <label class="form-label">Email ID</label>
      <input type="email" class="form-control" name="email" placeholder="Enter Email Address">
    </div>

    <div class="mb-3">
      <label class="form-label">Date of Birth</label>
      <input type="date" class="form-control" name="dob">
    </div>

    <div class="mb-3">
      <label class="form-label">City</label>
      <input type="text" class="form-control" name="city" placeholder="Enter City">
    </div>

    <div class="mb-3">
      <label class="form-label">Phone Number</label>
      <input type="tel" class="form-control" name="mobile" placeholder="Enter Phone Number">
    </div>

    <div class="mb-3">
      <label class="form-label">Aadhaar Number</label>
      <input type="text" class="form-control" name="aadharNumber" placeholder="Enter 12-digit Aadhaar Number" pattern="\d{12}" maxlength="12" required>
      <small>Aadhaar must be exactly 12 digits.</small>
    </div>

    <div class="text-center">
      <button type="submit" class="btn btn-custom w-50 mb-3">Create Account</button>
    </div>

    <div class="text-center">
      Already have an account? <a href="Login.jsp">Login here</a>
    </div>

  </form>
</div>

</body>
</html>