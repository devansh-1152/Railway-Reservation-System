<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | RailNet</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #101C3A, #1D2A5A);
            font-family: 'Poppins', sans-serif;
            color: white;
            min-height: 100vh;
        }
        
        .admin-card {
            background-color: rgba(255, 255, 255, 0.08);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            margin-bottom: 20px;
            height: 100%;
        }
        
        .admin-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.4);
        }
        
        .card-header {
            background: linear-gradient(to right, #E96EC6, #F189C7);
            color: white;
            border-radius: 15px 15px 0 0 !important;
            padding: 20px;
            border: none;
        }
        
        .dashboard-title {
            font-weight: 800;
            margin-bottom: 0;
        }
        
        .module-card {
            background-color: rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            height: 100%;
        }
        
        .module-card:hover {
            background-color: rgba(233, 110, 198, 0.1);
            transform: translateY(-3px);
        }
        
        .module-title {
            color: #E96EC6;
            font-weight: 600;
        }
        
        .btn-admin {
            background-color: #E96EC6;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .btn-admin:hover {
            background-color: #F189C7;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(233, 110, 198, 0.3);
        }
        
        .welcome-text {
            font-size: 1.2rem;
            opacity: 0.9;
        }
    </style>
</head>
<body>
    <div class="container py-5">
        <div class="row">
            <div class="col-12">
                <div class="admin-card">
                    <div class="card-header">
                        <h3 class="dashboard-title">Welcome, ${admin}</h3>
                    </div>
                    <div class="card-body">
                        <p class="welcome-text">Admin Dashboard - Manage all aspects of the railway reservation system</p>
                        
                        <div class="row mt-4">
                            <div class="col-md-4 mb-4">
                                <div class="module-card p-4">
                                    <h5 class="module-title">User Management</h5>
                                    <p class="text-white-50">Manage all registered users and their bookings</p>
                                    <a href="userManagement.jsp" class="btn btn-admin mt-3">Manage Users</a>
                                </div>
                            </div>
                            
                            <div class="col-md-4 mb-4">
                                <div class="module-card p-4">
                                    <h5 class="module-title">Train Management</h5>
                                    <p class="text-white-50">Add, edit or remove train schedules</p>
                                    <a href="trainManagement.jsp" class="btn btn-admin mt-3">Manage Trains</a>
                                </div>
                            </div>
                            
                            <div class="col-md-4 mb-4">
                                <div class="module-card p-4">
                                    <h5 class="module-title">Booking Management</h5>
                                    <p class="text-white-50">View and manage all bookings</p>
                                    <a href="bookingManagement.jsp" class="btn btn-admin mt-3">Manage Bookings</a>
                                </div>
                            </div>
                            
                            <div class="col-md-4 mb-4">
                                <div class="module-card p-4">
                                    <h5 class="module-title">Content Management</h5>
                                    <p class="text-white-50">Update website content and announcements</p>
                                    <a href="contentManagement.jsp" class="btn btn-admin mt-3">Manage Content</a>
                                </div>
                            </div>
                            
                            <div class="col-md-4 mb-4">
                                <div class="module-card p-4">
                                    <h5 class="module-title">Reports</h5>
                                    <p class="text-white-50">Generate system reports and analytics</p>
                                    <a href="reports.jsp" class="btn btn-admin mt-3">View Reports</a>
                                </div>
                            </div>
                            
                            <div class="col-md-4 mb-4">
                                <div class="module-card p-4">
                                    <h5 class="module-title">System Settings</h5>
                                    <p class="text-white-50">Configure application settings</p>
                                    <a href="settings.jsp" class="btn btn-admin mt-3">System Settings</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>c