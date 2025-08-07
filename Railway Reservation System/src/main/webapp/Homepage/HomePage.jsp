<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Railway Reservation - Home</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    
    <style>
        body {
            background: linear-gradient(to right, #101C3A, #1D2A5A) !important;
            font-family: 'Poppins', sans-serif;
            color: #333;
        }
        
        /* Navbar styling */
        .navbar {
            background: linear-gradient(to right, #101C3A, #1D2A5A) !important;
            padding: 15px 0;
        }
        
        .navbar-brand, .nav-link {
            color: white !important;
        }
        
        .btn-light {
            background-color: rgba(255, 255, 255, 0.1);
            border: none;
            color: white !important;
        }
        
        .btn-warning {
            background-color: #E96EC6;
            border: none;
            color: white !important;
        }

        /* Hero Section */
        .hero {
            background-image: url('Untitled design.gif');
            background-size: cover;
            background-position: center;
            height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            color: white;
        }
        
        .hero::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.4);
            z-index: 0;
        }
        
        .hero-content {
            position: relative;
            z-index: 1;
            width: 90%;
            max-width: 1200px;
            text-align: center;
            margin-top: -60px;
        }
        
        /* Search Form Styles */
        .search-form {
            background-color: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 30px;
            border-radius: 15px;
            max-width: 900px;
            margin: 0 auto;
        }
        
        .form-row {
            display: flex;
            gap: 10px;
            align-items: center;
            justify-content: center;
            flex-wrap: nowrap;
        }
        
        .search-form input,
        .search-form select {
            background-color: white;
            color: #333;
            padding: 12px 15px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            height: 48px;
            flex: 1 1 auto;
            min-width: 120px;
        }
        
        /* Custom date input styling */
        .date-input-container {
            position: relative;
            flex: 1 1 auto;
        }
        
        .date-input-container input[type="date"] {
            width: 100%;
            padding: 12px 15px;
            background-color: white;
            color: #333;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            height: 48px;
            appearance: none;
            -webkit-appearance: none;
        }
        
        .date-label {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #999;
            pointer-events: none;
            z-index: 1;
            background-color: white;
            padding: 0 5px;
        }
        
        /* Hide the label when date is selected */
        input[type="date"]:not(:placeholder-shown) + .date-label,
        input[type="date"]:focus + .date-label {
            display: none;
        }
        
        /* Hide the default date placeholder */
        input[type="date"]::before {
            content: attr(placeholder);
            color: #999;
        }
        
        input[type="date"]:focus::before,
        input[type="date"]:not(:placeholder-shown)::before {
            content: "";
        }
        
        .search-form button {
            background-color: #E96EC6;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-weight: 600;
            transition: 0.3s ease;
            height: 48px;
            white-space: nowrap;
        }
        
        .search-form button:hover {
            background-color: #F189C7;
        }
        
        .hero-text {
            font-size: 4rem;
            font-weight: 800;
            color: white;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.8);
            margin-bottom: 30px;
            animation: slideIn 1.5s ease-out;
        }
        
        @keyframes slideIn {
            from { transform: translateX(-100%); opacity: 0; }
            to { transform: translateX(0); opacity: 1; }
        }
        
        /* How it works section */
        .card {
            border: none;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
            background-color: rgba(255, 255, 255, 0.8);
        }
        
        .card:hover {
            transform: translateY(-10px);
        }
        
        /* Live updates */
        .live-updates {
            background-color: #E96EC6;
            color: white;
            padding: 10px 0;
        }
        
        /* Why choose us section */
        .benefit-item {
            padding: 20px;
            border-radius: 10px;
            background-color: white;
            margin: 10px 0;
        }
        
        /* Footer */
        footer {
            background: black;
            color: white;
            padding: 40px 0 20px;
        }
        
        footer a {
            color: #87C0F3;
            text-decoration: none;
        }
        
        footer a:hover {
            text-decoration: underline;
            color: #E96EC6;
        }
        
        /* Modal Styles */
        .modal-content {
            background: linear-gradient(to bottom, #101C3A, #1D2A5A);
            color: white;
            border-radius: 15px;
        }
        
        .modal-header {
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .modal-footer {
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .btn-close-white {
            filter: invert(1);
        }
        
        /* Responsive adjustments */
        @media (max-width: 992px) {
            .form-row {
                flex-wrap: wrap;
            }
            
            .search-form input,
            .search-form select,
            .search-form button {
                flex: 1 1 45%;
            }
            
            .hero-text {
                font-size: 3rem;
            }
            
            .hero-content {
                margin-top: -30px;
            }
        }
        
        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
            }
            
            .search-form input,
            .search-form select,
            .search-form button {
                width: 100%;
                flex: 1 1 100%;
            }
            
            .hero-text {
                font-size: 2.5rem;
            }
            
            .date-label {
                display: none;
            }
            
            .date-input-container input[type="date"] {
                padding-left: 15px;
            }
        }
    </style>
</head>
<body>
    <!-- 1. Header Section -->
    <nav class="navbar navbar-expand-lg navbar-dark">
        <div class="container">
            <a class="navbar-brand" href="#">TrainEase</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link active" href="#">Home</a></li>
                    <li class="nav-item"><a class="nav-link book-ticket-link" href="../BookTickets.jsp">Book Ticket</a></li>
                    <li class="nav-item"><a class="nav-link" href="../MyBookings.jsp">My Bookings</a></li>
                    <li class="nav-item"><a class="nav-link" href="ContactUs.jsp">Contact Us</a></li>
                </ul>
                <div class="d-flex">
                    <a class="btn btn-light me-2" href="../Login2.jsp">Login</a>
                    <a class="btn btn-warning" href="../Registration2.jsp">Sign Up</a>
                </div>
            </div>
        </div>
    </nav>

    <!-- 2. Hero Section with Search Form -->
    <section class="hero">
        <div class="hero-content">
            <h1 class="hero-text">Book Your Tickets Instantly!</h1>
            <form class="search-form" action="SearchTrains.jsp" method="post">
                <div class="form-row">
                    <input type="text" name="fromStation" placeholder="From Station" required>
                    <input type="text" name="toStation" placeholder="To Station" required>
                    <div class="date-input-container">
                        <input type="date" id="departureDate" name="journeyDate" required>
                        <label for="departureDate" class="date-label">Departure Date</label>
                    </div>
                    <select name="travelClass" required>
                        <option value="" disabled selected>Select Class</option>
                        <option value="SL">Sleeper</option>
                        <option value="AC">AC</option>
                        <option value="GN">General</option>
                    </select>
                    <button type="submit">Search Trains</button>
                </div>
            </form>
        </div>
    </section>

    <!-- 3. How It Works Section -->
    <section class="container my-5">
        <h2 class="text-center mb-4" style="color: white;">How It Works</h2>
        <div class="row">
            <div class="col-md-4 mb-4">
                <div class="card h-100 p-4">
                    <div class="card-body text-center">
                        <h4 class="card-title" style="color: #E96EC6;">Search Train</h4>
                        <p class="card-text">Find trains by route, time, and class easily.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card h-100 p-4">
                    <div class="card-body text-center">
                        <h4 class="card-title" style="color: #E96EC6;">Book Ticket</h4>
                        <p class="card-text">Select your seat and confirm the booking in seconds.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4 mb-4">
                <div class="card h-100 p-4">
                    <div class="card-body text-center">
                        <h4 class="card-title" style="color: #E96EC6;">Make Payment</h4>
                        <p class="card-text">Use secure gateways for quick payment.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- 4. Live Updates Section -->
    <section class="live-updates">
        <div class="container">
            <marquee><strong>Live Update:</strong> Train 123 delayed by 1 hour | New Festival Special Train added | 20% Discount on all bookings this week!</marquee>
        </div>
    </section>

    <!-- 5. Benefits Section -->
    <section class="container my-5">
        <h2 class="text-center mb-4" style="color: white;">Why Choose Our Platform?</h2>
        <div class="row text-center">
            <div class="col-md-3">
                <div class="benefit-item">
                    <p><strong>24/7 Booking</strong></p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="benefit-item">
                    <p><strong>Secure Payment</strong></p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="benefit-item">
                    <p><strong>Mobile Friendly</strong></p>
                </div>
            </div>
            <div class="col-md-3">
                <div class="benefit-item">
                    <p><strong>E-Ticket & SMS Alerts</strong></p>
                </div>
            </div>
        </div>
    </section>

    <!-- 6. Login/Register Call to Action -->
    <section class="py-5" style="background-color: rgba(16, 28, 58, 0.05);">
        <div class="container text-center">
            <p class="mb-3" style="color: white">New Here? <a href="../Registration2.jsp" style="color: #E96EC6;">Register Now</a></p>
            <p style="color: white">Already have an account? <a href="../Login2.jsp" style="color: #E96EC6;">Login to book</a></p>
        </div>
    </section>

    <!-- 7. Footer Section -->
    <footer>
        <div class="container">
            <div class="row">
                <div class="col-md-4 mb-4">
                    <h5>Quick Links</h5>
                    <ul class="list-unstyled">
                        <li><a href="../BookTickets.jsp">Book Ticket</a></li>
                        <li><a href="#">Refund Policy</a></li>
                        <li><a href="#">FAQs</a></li>
                    </ul>
                </div>
                <div class="col-md-4 mb-4">
                    <h5>Contact Info</h5>
                    <p>Email: support@trainease.com</p>
                    <p>Helpline: 1800-000-111</p>
                </div>
                <div class="col-md-4 mb-4">
                    <h5>Follow Us</h5>
                    <p>
                        <a href="#" class="me-3">Facebook</a>
                        <a href="#" class="me-3">Twitter</a>
                        <a href="#">Instagram</a>
                    </p>
                </div>
            </div>
            <div class="text-center pt-3 border-top border-secondary">
                &copy; 2025 TrainEase. All rights reserved.
            </div>
        </div>
    </footer>

   

    <!-- Login Prompt Modal (for Book Ticket click) -->
    <div class="modal fade" id="loginPromptModal" tabindex="-1" aria-labelledby="loginPromptModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="loginPromptModalLabel">Login Required</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p>You need to login to book tickets.</p>
                    <div class="d-flex justify-content-between mt-4">
                        <a href="../Login2.jsp?returnUrl=../BookTickets.jsp" class="btn btn-primary" style="background-color: #E96EC6; border: none;">Login</a>
                        <a href="../Registration2.jsp?returnUrl=../BookTickets.jsp" class="btn btn-secondary" style="background-color: #87C0F3; border: none;">Sign Up</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Function to check if user is logged in
        function isLoggedIn() {
            // This should be replaced with actual session checking logic
            // For now, we'll assume no one is logged in
            return false;
        }

        // Show login modal after 5 seconds
        document.addEventListener('DOMContentLoaded', function() {
            // 5-second login popup
            setTimeout(function() {
                var loginModal = new bootstrap.Modal(document.getElementById('loginModal'));
                loginModal.show();
            }, 5000);

            // Handle Book Ticket click
            const bookTicketLinks = document.querySelectorAll('.book-ticket-link, a[href="../BookTickets.jsp"]');
            
            bookTicketLinks.forEach(link => {
                link.addEventListener('click', function(e) {
                    if (!isLoggedIn()) {
                        e.preventDefault();
                        var loginPrompt = new bootstrap.Modal(document.getElementById('loginPromptModal'));
                        loginPrompt.show();
                    }
                    // If logged in, allow default navigation
                });
            });
            
            // Date input handling
            const dateInput = document.getElementById('departureDate');
            if (dateInput) {
                dateInput.placeholder = '';
                dateInput.addEventListener('focus', function() {
                    document.querySelector('.date-label').style.display = 'none';
                });
                dateInput.addEventListener('blur', function() {
                    if (!this.value) {
                        document.querySelector('.date-label').style.display = 'block';
                    }
                });
            }
        });
    </script>
</body>
</html>