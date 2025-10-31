<%@ page import="java.util.*, p1.StudentInfo, p1.TeacherInfo"%>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Reiyan</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* Base styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        :root {
            --primary: #4e73df;
            --secondary: #6c757d;
            --success: #1cc88a;
            --info: #36b9cc;
            --warning: #f6c23e;
            --danger: #e74a3b;
            --light: #f8f9fc;
            --dark: #5a5c69;
        }
        
        body {
            background-color: #f8f9fc;
            color: #333;
            line-height: 1.6;
            overflow-x: hidden;
        }
        
        .container {
            display: flex;
            min-height: 100vh;
            flex-direction: column;
        }
        
        /* Mobile Header */
        .mobile-header {
            display: none;
            background: linear-gradient(180deg, #4e73df 10%, #224abe 100%);
            color: white;
            padding: 15px;
            position: fixed;
            width: 100%;
            z-index: 1000;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .mobile-header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .mobile-menu-toggle {
            background: none;
            border: none;
            color: white;
            font-size: 1.5rem;
            cursor: pointer;
        }
        
        /* Sidebar styles */
        .sidebar {
            width: 250px;
            background: linear-gradient(180deg, #4e73df 10%, #224abe 100%);
            color: white;
            height: 100vh;
            position: fixed;
            overflow-y: auto;
            z-index: 999;
            transition: transform 0.3s ease;
        }
        
        .sidebar.mobile-hidden {
            transform: translateX(-100%);
        }
        
        .logo {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.3);
        }
        
        .sidebar-menu {
            list-style: none;
            padding: 10px 0;
        }
        
        .sidebar-menu li a {
            display: block;
            padding: 15px 20px;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .sidebar-menu li a:hover,
        .sidebar-menu li a.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            padding-left: 25px;
        }
        
        .sidebar-menu li a i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }
        
        .menu-section {
            padding: 15px 20px 5px;
            font-size: 12px;
            text-transform: uppercase;
            color: rgba(255, 255, 255, 0.6);
            letter-spacing: 1px;
        }
        
        /* Main content */
        .main-content {
            flex: 1;
            margin-left: 250px;
            padding: 20px;
            transition: margin-left 0.3s ease;
        }
        
        .main-content.mobile-expanded {
            margin-left: 0;
        }
        
        /* Overlay for mobile sidebar */
        .sidebar-overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: rgba(0,0,0,0.5);
            z-index: 998;
        }
        
        .sidebar-overlay.active {
            display: block;
        }
        
        /* Header */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 0;
            margin-bottom: 20px;
            border-bottom: 1px solid #e3e6f0;
            flex-wrap: wrap;
        }
        
        .welcome h1 {
            font-size: 24px;
            color: var(--dark);
        }
        
        .welcome p {
            color: var(--secondary);
        }
        
        .user-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .notification {
            position: relative;
            cursor: pointer;
        }
        
        .notification-count {
            position: absolute;
            top: -5px;
            right: -5px;
            background-color: var(--danger);
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            font-size: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .notification-panel {
            display: none;
            position: absolute;
            top: 40px;
            right: 0;
            width: 350px;
            background: white;
            border-radius: 5px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            z-index: 100;
        }
        
        .notification-panel.active {
            display: block;
        }
        
        .notification-header {
            padding: 15px;
            border-bottom: 1px solid #e3e6f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .mark-all-read {
            color: var(--primary);
            cursor: pointer;
            font-size: 14px;
        }
        
        .notification-item {
            padding: 15px;
            border-bottom: 1px solid #e3e6f0;
        }
        
        .notification-item.unread {
            background-color: #f8f9fc;
        }
        
        .notification-message {
            font-weight: 500;
        }
        
        .notification-time {
            font-size: 12px;
            color: var(--secondary);
        }
        
        .user-profile {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .user-profile img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            object-fit: cover;
        }
        
        /* Content sections */
        .content-section {
            display: none;
        }
        
        .content-section.active {
            display: block;
        }
        
        .section-title {
            font-size: 24px;
            margin-bottom: 20px;
            color: var(--dark);
        }
        
        /* Stats container */
        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 0 15px rgba(0,0,0,0.05);
            display: flex;
            align-items: center;
        }
        
        .stat-icon {
            width: 50px;
            height: 50px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            font-size: 24px;
            color: white;
        }
        
        .stat-icon.students { background-color: var(--primary); }
        .stat-icon.teachers { background-color: var(--success); }
        .stat-icon.courses { background-color: var(--info); }
        .stat-icon.revenue { background-color: var(--warning); }
        
        .stat-value {
            font-size: 24px;
            font-weight: bold;
            color: var(--dark);
        }
        
        .stat-label {
            font-size: 14px;
            color: var(--secondary);
        }
        
        /* Dashboard cards */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 0 15px rgba(0,0,0,0.05);
        }
        
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .card-title {
            font-size: 18px;
            color: var(--dark);
        }
        
        .card-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            background-color: var(--light);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
        }
        
        .fee-amount {
            font-size: 24px;
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        /* Table styles */
        .table-container {
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }
        
        .table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 0 15px rgba(0,0,0,0.05);
            min-width: 600px;
        }
        
        .table th,
        .table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e3e6f0;
        }
        
        .table th {
            background-color: #f8f9fc;
            font-weight: 600;
            color: var(--dark);
        }
        
        .table tr:hover {
            background-color: #f8f9fc;
        }
        
        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 500;
        }
        
        .status.active {
            background-color: #e6f4ee;
            color: var(--success);
        }
        
        .status.pending {
            background-color: #fef5e6;
            color: var(--warning);
        }
        
        /* Buttons */
        .btn {
            padding: 10px 15px;
            border-radius: 4px;
            border: none;
            cursor: pointer;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s;
            min-height: 44px; /* Touch-friendly */
        }
        
        .btn-sm {
            padding: 8px 12px;
            font-size: 12px;
            min-height: 36px;
        }
        
        .btn-primary {
            background-color: var(--primary);
            color: white;
        }
        
        .btn-primary:hover {
            background-color: #3a5fc8;
        }
        
        .btn-secondary {
            background-color: var(--secondary);
            color: white;
        }
        
        .btn-info {
            background-color: var(--info);
            color: white;
        }
        
        .btn-danger {
            background-color: var(--danger);
            color: white;
        }
        
        .btn-warning {
            background-color: var(--warning);
            color: white;
        }
        
        .btn-success {
            background-color: var(--success);
            color: white;
        }
        
        /* Search */
        .search-container {
            margin-bottom: 20px;
        }
        
        .search-form {
            background: #f8f9fc;
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 15px;
        }
        
        .search-controls {
            display: flex;
            gap: 10px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .search-input {
            flex: 1;
            min-width: 200px;
            padding: 12px;
            border: 1px solid #d1d3e2;
            border-radius: 4px;
            font-size: 16px; /* Prevent zoom on iOS */
        }
        
        .search-select {
            padding: 12px;
            border: 1px solid #d1d3e2;
            border-radius: 4px;
            font-size: 16px; /* Prevent zoom on iOS */
        }
        
        .search-results-info {
            background: #e8f4fd;
            padding: 10px 15px;
            border-radius: 4px;
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .clear-search-btn {
            background: none;
            border: none;
            color: var(--primary);
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 5px;
            min-height: 44px; /* Touch-friendly */
        }
        
        /* Modal */
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
            align-items: center;
            justify-content: center;
            padding: 20px;
            box-sizing: border-box;
        }
        
        .modal-content {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 600px;
            max-height: 90vh;
            overflow-y: auto;
        }
        
        .modal-header {
            padding: 15px 20px;
            border-bottom: 1px solid #e3e6f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .modal-title {
            margin: 0;
            font-size: 1.25rem;
            color: var(--primary);
        }
        
        .close-modal {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #6e707e;
            min-height: 44px; /* Touch-friendly */
            min-width: 44px;
        }
        
        .modal-body {
            padding: 20px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #4e4e4e;
        }
        
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #d1d3e2;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 16px; /* Prevent zoom on iOS */
        }
        
        .form-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 15px;
        }
        
        /* Additional styles for student and teacher details modals */
        .details-grid {
            display: grid;
            grid-template-columns: 1fr;
            gap: 15px;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
            padding: 10px;
            border-bottom: 1px solid #eee;
        }

        .detail-label {
            font-weight: bold;
            color: #555;
            margin-bottom: 5px;
        }

        .detail-value {
            color: #333;
        }
        
        .teacher-image-container, .student-image-container {
            text-align: center; 
            margin-bottom: 20px;
        }
        
        .teacher-image-container img, .student-image-container img {
            width: 150px; 
            height: 150px; 
            border-radius: 50%; 
            object-fit: cover;
        }
        
        .modal-footer {
            text-align: right; 
            margin-top: 20px;
            padding: 15px 20px;
            border-top: 1px solid #e3e6f0;
        }
        
        .student-image, .teacher-image {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #6c757d;
        }
        
        .no-data i {
            font-size: 48px;
            margin-bottom: 15px;
            display: block;
            color: #d1d3e2;
        }
        
        .action-buttons {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
        }
        
        /* Alerts */
        .alert {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 10000;
            padding: 15px;
            border-radius: 5px;
            max-width: 300px;
            display: flex;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        
        .alert-success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .alert button {
            background: none;
            border: none;
            margin-left: 15px;
            cursor: pointer;
            font-size: 18px;
            min-height: 44px;
            min-width: 44px;
        }
        
        .error-message {
            color: var(--danger);
            font-size: 12px;
            margin-top: 5px;
            display: none;
        }

        input:invalid, select:invalid, textarea:invalid {
            border-color: var(--danger) !important;
        }

        input:valid, select:valid, textarea:valid {
            border-color: #d1d3e2 !important;
        }

        .form-group {
            margin-bottom: 20px; /* Add more space for error messages */
        }
        
        /* Mobile-specific styles */
        @media (max-width: 992px) {
            .sidebar {
                transform: translateX(-100%);
            }
            
            .sidebar.mobile-visible {
                transform: translateX(0);
            }
            
            .main-content {
                margin-left: 0;
            }
            
            .mobile-header {
                display: block;
            }
            
            .header {
                margin-top: 70px; /* Account for fixed mobile header */
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .user-actions {
                width: 100%;
                justify-content: space-between;
            }
            
            .stats-container {
                grid-template-columns: 1fr 1fr;
            }
            
            .dashboard-cards {
                grid-template-columns: 1fr;
            }
            
            .search-controls {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-input, .search-select {
                min-width: 100%;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .action-buttons .btn {
                width: 100%;
                justify-content: center;
            }
            
            .notification-panel {
                width: 300px;
                right: -50px;
            }
        }
        
        @media (max-width: 576px) {
            .main-content {
                padding: 15px;
            }
            
            .stats-container {
                grid-template-columns: 1fr;
            }
            
            .section-title {
                font-size: 20px;
            }
            
            .card-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }
            
            .card-header .btn {
                width: 100%;
                justify-content: center;
            }
            
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .details-grid {
                grid-template-columns: 1fr;
            }
            
            .teacher-image-container img, .student-image-container img {
                width: 120px;
                height: 120px;
            }
            
            .notification-panel {
                width: 280px;
                right: -80px;
            }
        }
    </style>
</head>
<body>
    <% 
        response.setHeader("Cache-control","no-cache,no-store,must-revalidate");
        if(session.getAttribute("username")==null) {
            response.sendRedirect("index.jsp");
        }
    %>

    <!-- Alert/Notification System -->
    <%
        String message = request.getParameter("message");
        String error = request.getParameter("error");
        if (message != null) {
    %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> <%= message %>
            <button onclick="this.parentElement.style.display='none'">×</button>
        </div>
    <%
        }
        if (error != null) {
    %>
        <div class="alert alert-danger">
            <i class="fas fa-exclamation-circle"></i> <%= error %>
            <button onclick="this.parentElement.style.display='none'">×</button>
        </div>
    <%
        }
    %>

    <!-- Mobile Header -->
    <div class="mobile-header">
        <div class="mobile-header-content">
            <button class="mobile-menu-toggle" id="mobile-menu-toggle">
                <i class="fas fa-bars"></i>
            </button>
            <h2><i class="fas fa-user-cog"></i> Admin Portal</h2>
            <div class="user-profile">
                <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="Admin Profile">
            </div>
        </div>
    </div>

    <!-- Sidebar Overlay for Mobile -->
    <div class="sidebar-overlay" id="sidebar-overlay"></div>

    <div class="container">
        <!-- Sidebar -->
        <div class="sidebar" id="sidebar">
            <div class="logo">
                <h2><i class="fas fa-user-cog"></i> Admin Portal</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="#" class="active" data-target="dashboard"><i class="fas fa-home"></i> Dashboard</a></li>
                
                <div class="menu-section">User Management</div>
                <li><a href="#" data-target="students"><i class="fas fa-users"></i> Students</a></li>
                <li><a href="#" data-target="teachers"><i class="fas fa-chalkboard-teacher"></i> Teachers</a></li>
                <li><a href="fees.jsp"><i class="fas fa-user-shield"></i> Administrators</a></li>
                
                <div class="menu-section">Academic Management</div>
                <li><a href="#" data-target="courses"><i class="fas fa-book"></i> Courses</a></li>
                <li><a href="#" data-target="classes"><i class="fas fa-chalkboard"></i> Classes</a></li>
                <li><a href="#" data-target="exams"><i class="fas fa-file-alt"></i> Exams</a></li>
                
                <div class="menu-section">Financial Management</div>
                <li><a href="#" data-target="fees"><i class="fas fa-credit-card"></i> Fee Management</a></li>
                <li><a href="#" data-target="salaries"><i class="fas fa-money-check"></i> Salary Management</a></li>
                
                <div class="menu-section">Content Management</div>
                <li><a href="#" data-target="materials"><i class="fas fa-upload"></i> Study Materials</a></li>
                <li><a href="#" data-target="notifications"><i class="fas fa-bell"></i> Notifications</a></li>
                
                <div class="menu-section">System</div>
                <li><a href="#" data-target="settings"><i class="fas fa-cog"></i> Settings</a></li>
                <li>
                    <form action="LogoutServlet" style="display: inline;">
                        <button type="submit" style="background: none; border: none; color: white; cursor: pointer; display: flex; align-items: center; width: 100%; padding: 15px 20px;">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </button>
                    </form>
                </li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content" id="main-content">
            <!-- Header -->
            <div class="header">
                <div class="welcome">
                    <h1>${username}</h1>
                    <p>Reiyan Administration System</p>
                </div>
                <div class="user-actions">
                    <div class="notification" id="notification-icon">
                        <i class="fas fa-bell"></i>
                        <span class="notification-count">5</span>
                        <div class="notification-panel" id="notification-panel">
                            <div class="notification-header">
                                <span>Notifications</span>
                                <span class="mark-all-read">Mark all as read</span>
                            </div>
                            <div class="notification-item unread">
                                <div class="notification-message">New student registration requires approval</div>
                                <div class="notification-time">10 minutes ago</div>
                            </div>
                            <div class="notification-item unread">
                                <div class="notification-message">Teacher uploaded new course material</div>
                                <div class="notification-time">45 minutes ago</div>
                            </div>
                            <div class="notification-item">
                                <div class="notification-message">System backup completed successfully</div>
                                <div class="notification-time">Yesterday</div>
                            </div>
                        </div>
                    </div>
                    <div class="user-profile">
                        <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="Admin Profile">
                        <span>${username}</span>
                    </div>
                </div>
            </div>

            <!-- Dashboard Section -->
            <div class="content-section active" id="dashboard">
                <h2 class="section-title">Dashboard Overview</h2>
                
                <div class="stats-container">
                    <div class="stat-card">
                        <div class="stat-icon students">
                            <i class="fas fa-user-graduate"></i>
                        </div>
                        <div class="stat-value">${studentsCount}</div>
                        <div class="stat-label">Total Students</div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon teachers">
                            <i class="fas fa-chalkboard-teacher"></i>
                        </div>
                        <div class="stat-value">${teachersCount}</div>
                        <div class="stat-label">Total Teachers</div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon courses">
                            <i class="fas fa-book"></i>
                        </div>
                        <div class="stat-value">42</div>
                        <div class="stat-label">Active Courses</div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon revenue">
                            <i class="fas fa-dollar-sign"></i>
                        </div>
                        <div class="stat-value">${balance}</div>
                        <div class="stat-label">Revenue This Month</div>
                    </div>
                </div>
                
                <div class="dashboard-cards">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Pending Approvals</h3>
                            <div class="card-icon">
                                <i class="fas fa-tasks"></i>
                            </div>
                        </div>
                        <p class="fee-amount" style="color: var(--warning);">12 Requests</p>
                        <p>5 Teacher Applications, 7 Course Requests</p>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">System Status</h3>
                            <div class="card-icon">
                                <i class="fas fa-server"></i>
                            </div>
                        </div>
                        <p class="fee-amount" style="color: var(--success);">All Systems Operational</p>
                        <p>Last checked: Today, 10:30 AM</p>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Upcoming Events</h3>
                            <div class="card-icon">
                                <i class="fas fa-calendar-alt"></i>
                            </div>
                        </div>
                        <p class="fee-amount" style="color: var(--info);">3 Events This Week</p>
                        <p>Faculty Meeting: Wednesday, 3:00 PM</p>
                    </div>
                </div>
                
                <div class="card">
                    <h3 class="card-title">Recent Activities</h3>
                    <div class="table-container">
                        <table class="table">
                            <tr>
                                <th>Date</th>
                                <th>User</th>
                                <th>Activity</th>
                                <th>Status</th>
                            </tr>
                            <tr>
                                <td>Oct 15, 2023 10:24 AM</td>
                                <td>Dr. Robert Smith</td>
                                <td>Uploaded new study material</td>
                                <td><span class="status active">Completed</span></td>
                            </tr>
                            <tr>
                                <td>Oct 15, 2023 9:45 AM</td>
                                <td>Sarah Johnson</td>
                                <td>Submitted assignment</td>
                                <td><span class="status pending">Needs Review</span></td>
                            </tr>
                            <tr>
                                <td>Oct 14, 2023 4:12 PM</td>
                                <td>Admin User</td>
                                <td>Created new course</td>
                                <td><span class="status active">Completed</span></td>
                            </tr>
                            <tr>
                                <td>Oct 14, 2023 2:30 PM</td>
                                <td>Michael Brown</td>
                                <td>Fee payment</td>
                                <td><span class="status active">Completed</span></td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Students Management Section -->
            <div class="content-section" id="students">
                <h2 class="section-title">Student Management</h2>
                
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">All Students</h3>
                        <button class="btn btn-primary" id="add-student-btn"><i class="fas fa-plus"></i> Add New Student</button>
                    </div>
                    
                    <!-- Search Bar -->
                    <div class="search-container">
                        <div class="search-form">
                            <div class="search-controls">
                                <input type="text" id="student-search-input" placeholder="Search students by name, ID, course, email..." class="search-input">
                                <select id="student-search-type" class="search-select">
                                    <option value="all">All Fields</option>
                                    <option value="name">Name</option>
                                    <option value="id">Student ID</option>
                                    <option value="course">Course</option>
                                    <option value="email">Email</option>
                                </select>
                                <button type="button" id="student-search-btn" class="btn btn-primary">
                                    <i class="fas fa-search"></i> Search
                                </button>
                                <button type="button" id="student-reset-btn" class="btn btn-secondary">
                                    <i class="fas fa-sync"></i> Reset
                                </button>
                            </div>
                        </div>
                        
                        <div id="student-search-results" class="search-results-info" style="display: none;">
                            <i class="fas fa-search"></i> Showing results for: "<strong id="student-search-query"></strong>"
                            <span></span>
                            <button type="button" class="clear-search-btn">
                                <i class="fas fa-times"></i> Clear search
                            </button>
                        </div>
                    </div>
                    
                    <div class="table-container">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Image</th>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Father</th>
                                    <th>Course</th>
                                    <th>Email</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    List<StudentInfo> students = (List<StudentInfo>) request.getAttribute("students");
                                    if (students != null && !students.isEmpty()) {
                                        for (StudentInfo s : students) {
                                            String imagePath = s.getImagePath();
                                            if (imagePath == null || imagePath.isEmpty() || imagePath.equals("null")) {
                                                imagePath = "https://via.placeholder.com/50x50?text=No+Image";
                                            } else if (!imagePath.startsWith("http")) {
                                                // Fix image path for display
                                                if (!imagePath.startsWith("/")) {
                                                    imagePath = request.getContextPath() + "/" + imagePath;
                                                } else {
                                                    imagePath = request.getContextPath() + imagePath;
                                                }
                                            }
                                %>
                                <tr data-student-id="<%= s.getStudent_id() %>" 
                                    data-name="<%= s.getName() %>" 
                                    data-father="<%= s.getFather() %>" 
                                    data-mother="<%= s.getMother() %>" 
                                    data-course="<%= s.getCourse() %>" 
                                    data-dob="<%= s.getDob() %>" 
                                    data-gender="<%= s.getGender() %>" 
                                    data-address="<%= s.getAddress() %>" 
                                    data-phone="<%= s.getPhone() %>" 
                                    data-email="<%= s.getEmail() %>">
                                    <td>
                                        <img src="<%= imagePath %>" alt="Student Image" class="student-image">
                                    </td>
                                    <td><%= s.getStudent_id() %></td>
                                    <td><%= s.getName() %></td>
                                    <td><%= s.getFather() %></td>
                                    <td><%= s.getCourse() %></td>
                                    <td><%= s.getEmail() %></td>
                                    <td class="action-buttons">
                                        <button class="btn btn-sm btn-primary edit-student-btn" 
                                            data-id="<%= s.getStudent_id() %>" 
                                            data-name="<%= s.getName() %>" 
                                            data-father="<%= s.getFather() %>" 
                                            data-mother="<%= s.getMother() %>" 
                                            data-course="<%= s.getCourse() %>" 
                                            data-dob="<%= s.getDob() %>" 
                                            data-gender="<%= s.getGender() %>" 
                                            data-address="<%= s.getAddress() %>" 
                                            data-phone="<%= s.getPhone() %>" 
                                            data-email="<%= s.getEmail() %>" 
                                            data-image="<%= s.getImagePath() %>">
                                            <i class="fas fa-edit"></i> Edit
                                        </button>
                                        
                                        <button class="btn btn-sm btn-info view-details-btn" 
                                            data-id="<%= s.getStudent_id() %>"
                                            data-name="<%= s.getName() %>" 
                                            data-father="<%= s.getFather() %>" 
                                            data-mother="<%= s.getMother() %>" 
                                            data-course="<%= s.getCourse() %>" 
                                            data-dob="<%= s.getDob() %>" 
                                            data-gender="<%= s.getGender() %>" 
                                            data-address="<%= s.getAddress() %>" 
                                            data-phone="<%= s.getPhone() %>" 
                                            data-email="<%= s.getEmail() %>" 
                                            data-image="<%= s.getImagePath() %>">
                                            <i class="fas fa-eye"></i> Details
                                        </button>
                                        
                                       <form action="DeleteStudent" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this Student?');">
										    <input type="hidden" name="id" value="<%= s.getStudent_id() %>">
										    <button type="submit" class="btn btn-sm btn-danger"><i class="fas fa-trash"></i> Delete</button>
										</form>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="7" class="no-data">
                                        <i class="fas fa-users-slash"></i>
                                        <br>No students found in the database.
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Add Student Modal -->
            <div class="modal" id="add-student-modal">
                <div class="modal-content">
                    <div class="modal-header">
                        <h3 class="modal-title">Add New Student</h3>
                        <button class="close-modal">&times;</button>
                    </div>
                   <form id="add-student-form" action="AddStudent" method="post" enctype="multipart/form-data" novalidate>
    <div class="modal-body">
        <div class="form-group">
            <label for="student_id">Student Id *</label>
            <input type="text" id="student_id" name="student_id" required>
            <div class="error-message" id="student_id_error"></div>
        </div>
    
        <div class="form-group">
            <label for="studentName">Full Name *</label>
            <input type="text" id="studentName" name="name" required>
            <div class="error-message" id="studentName_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentFather">Father's Name *</label>
            <input type="text" id="studentFather" name="father" required>
            <div class="error-message" id="studentFather_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentMother">Mother's Name *</label>
            <input type="text" id="studentMother" name="mother" required>
            <div class="error-message" id="studentMother_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentCourse">Course *</label>
            <input type="text" id="studentCourse" name="course" required>
            <div class="error-message" id="studentCourse_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentDob">Date of Birth *</label>
            <input type="date" id="studentDob" name="dob" required>
            <div class="error-message" id="studentDob_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentGender">Gender *</label>
            <select id="studentGender" name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>
            <div class="error-message" id="studentGender_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentAddress">Address *</label>
            <textarea id="studentAddress" name="address" required></textarea>
            <div class="error-message" id="studentAddress_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentPhone">Phone Number *</label>
            <input type="text" id="studentPhone" name="phone" required>
            <div class="error-message" id="studentPhone_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentEmail">Email Address *</label>
            <input type="email" id="studentEmail" name="email" required>
            <div class="error-message" id="studentEmail_error"></div>
        </div>
        
        <div class="form-group">
            <label for="studentImage">Student Photo</label>
            <input type="file" id="studentImage" name="image" accept="image/*">
            <div class="error-message" id="studentImage_error"></div>
        </div>
           
    </div>
  
    <div class="modal-footer">
        <button type="button" class="btn btn-secondary close-modal">Cancel</button>
        <button type="submit" class="btn btn-primary">Add Student</button>
    </div>
</form>
                </div>
            </div> 

            <!-- Update Student Modal -->
            <div class="modal" id="update-student-modal">
                <div class="modal-content">
                    <div class="modal-header">
                        <h3 class="modal-title">Update Student</h3>
                        <button class="close-modal">&times;</button>
                    </div>
                    <form id="update-student-form" action="UpdateStudent" method="post" enctype="multipart/form-data" novalidate>
    <input type="hidden" id="update-student-id" name="student_id">
    <div class="modal-body">
        <div class="form-group">
            <label for="update-student-name">Full Name *</label>
            <input type="text" id="update-student-name" name="name" required>
            <div class="error-message" id="update-student-name_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-father">Father's Name *</label>
            <input type="text" id="update-student-father" name="father" required>
            <div class="error-message" id="update-student-father_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-mother">Mother's Name *</label>
            <input type="text" id="update-student-mother" name="mother" required>
            <div class="error-message" id="update-student-mother_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-course">Course *</label>
            <input type="text" id="update-student-course" name="course" required>
            <div class="error-message" id="update-student-course_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-dob">Date of Birth *</label>
            <input type="date" id="update-student-dob" name="dob" required>
            <div class="error-message" id="update-student-dob_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-gender">Gender *</label>
            <select id="update-student-gender" name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>
            <div class="error-message" id="update-student-gender_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-address">Address *</label>
            <textarea id="update-student-address" name="address" required></textarea>
            <div class="error-message" id="update-student-address_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-phone">Phone Number *</label>
            <input type="text" id="update-student-phone" name="phone" required>
            <div class="error-message" id="update-student-phone_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-email">Email Address *</label>
            <input type="email" id="update-student-email" name="email" required>
            <div class="error-message" id="update-student-email_error"></div>
        </div>
        
        <div class="form-group">
            <label for="update-student-image">Student Photo</label>
            <input type="file" id="update-student-image" name="image" accept="image/*">
            <div class="error-message" id="update-student-image_error"></div>
        </div>
    </div>
    <div class="modal-footer">
        <button type="button" class="btn btn-secondary close-modal">Cancel</button>
        <button type="submit" class="btn btn-primary">Update Student</button>
    </div>
</form>
                </div>
            </div>

            <!-- Teachers Management Section -->
            <div class="content-section" id="teachers">
                <h2 class="section-title">Teacher Management</h2>
                
                <div class="card">
                    <div class="card-header">
                        <h3 class="card-title">All Teachers</h3>
                        <button class="btn btn-primary" id="add-teacher-btn"><i class="fas fa-plus"></i> Add New Teacher</button>
                    </div>
                    
                    <!-- Search Bar -->
                    <div class="search-container">
                        <div class="search-form">
                            <div class="search-controls">
                                <input type="text" id="teacher-search-input" placeholder="Search teachers by name, ID, email..." class="search-input">
                                <select id="teacher-search-type" class="search-select">
                                    <option value="all">All Fields</option>
                                    <option value="name">Name</option>
                                    <option value="id">Teacher ID</option>
                                    <option value="email">Email</option>
                                    <option value="subject">Subject</option>
                                </select>
                                <button type="button" id="teacher-search-btn" class="btn btn-primary">
                                    <i class="fas fa-search"></i> Search
                                </button>
                                <button type="button" id="teacher-reset-btn" class="btn btn-secondary">
                                    <i class="fas fa-sync"></i> Reset
                                </button>
                            </div>
                        </div>
                        
                        <div id="teacher-search-results" class="search-results-info" style="display: none;">
                            <i class="fas fa-search"></i> Showing results for: "<strong id="teacher-search-query"></strong>"
                            <span></span>
                            <button type="button" class="clear-search-btn">
                                <i class="fas fa-times"></i> Clear search
                            </button>
                        </div>
                    </div>
                    
                    <div class="table-container">
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>Image</th>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Subject</th>
                                    <th>Email</th>
                                    <th>Phone</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    List<TeacherInfo> teachers = (List<TeacherInfo>) request.getAttribute("teachers");
                                    if (teachers != null && !teachers.isEmpty()) {
                                        for (TeacherInfo t : teachers) {
                                            // Handle image path for each teacher
                                            String teacherImagePath = t.getImage_path();
                                            if (teacherImagePath == null || teacherImagePath.isEmpty() || teacherImagePath.equals("null")) {
                                                teacherImagePath = "https://via.placeholder.com/50x50?text=No+Image";
                                            } else if (!teacherImagePath.startsWith("http")) {
                                                // Fix image path for display
                                                if (!teacherImagePath.startsWith("/")) {
                                                    teacherImagePath = request.getContextPath() + "/" + teacherImagePath;
                                                } else {
                                                    teacherImagePath = request.getContextPath() + teacherImagePath;
                                                }
                                            }
                                %>
                                <tr data-teacher-id="<%= t.getId() %>" 
                                    data-name="<%= t.getName() %>" 
                                    data-subject="<%= t.getSubject() %>" 
                                    data-address="<%= t.getAddress() %>" 
                                    data-phone="<%= t.getPhone() %>" 
                                    data-email="<%= t.getEmail() %>"
                                    data-qualification="<%= t.getQualification() %>"
                                    data-dob="<%= t.getDob() %>"
                                    data-gender="<%= t.getGender() %>">
                                    <td>
                                        <img src="<%= teacherImagePath %>" alt="Teacher Image" class="teacher-image">
                                    </td>
                                    <td><%= t.getId() %></td>
                                    <td><%= t.getName() %></td>
                                    <td><%= t.getSubject() %></td>
                                    <td><%= t.getEmail() %></td>
                                    <td><%= t.getPhone() %></td>
                                    <td class="action-buttons">
                                        <button class="btn btn-sm btn-primary edit-teacher-btn" 
                                            data-id="<%= t.getId() %>" 
                                            data-name="<%= t.getName() %>" 
                                            data-subject="<%= t.getSubject() %>" 
                                            data-address="<%= t.getAddress() %>" 
                                            data-phone="<%= t.getPhone() %>" 
                                            data-email="<%= t.getEmail() %>"
                                            data-qualification="<%= t.getQualification() %>"
                                            data-dob="<%= t.getDob() %>"
                                            data-gender="<%= t.getGender() %>"
                                            data-image="<%= t.getImage_path() %>">
                                            <i class="fas fa-edit"></i> Edit
                                        </button>
                                        
                                        <button class="btn btn-sm btn-info view-teacher-details-btn" 
                                            data-id="<%= t.getId() %>" 
                                            data-name="<%= t.getName() %>" 
                                            data-subject="<%= t.getSubject() %>" 
                                            data-address="<%= t.getAddress() %>" 
                                            data-phone="<%= t.getPhone() %>" 
                                            data-email="<%= t.getEmail() %>"
                                            data-qualification="<%= t.getQualification() %>"
                                            data-dob="<%= t.getDob() %>"
                                            data-gender="<%= t.getGender() %>"
                                            data-image="<%= t.getImage_path() %>">
                                            <i class="fas fa-eye"></i> Details
                                        </button>
                                        
                                        <form action="DeleteTeacher" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this teacher?');">
                                            <input type="hidden" name="id" value="<%= t.getId() %>">
                                            <button type="submit" class="btn btn-sm btn-danger"><i class="fas fa-trash"></i> Delete</button>
                                        </form>
                                    </td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="7" class="no-data">
                                        <i class="fas fa-users-slash"></i>
                                        <br>No teachers found in the database.
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Settings Section -->
            <div class="content-section" id="settings">
                <h2 class="section-title">System Settings</h2>
                
                <div class="card">
                    <h3 class="card-title">General Settings</h3>
                    <form id="settings-form">
                        <div class="form-grid">
                            <div class="form-group">
                                <label for="schoolName">School Name</label>
                                <input type="text" id="schoolName" value="EduPortal University">
                            </div>
                            <div class="form-group">
                                <label for="adminEmail">Admin Email</label>
                                <input type="email" id="adminEmail" value="admin@eduportal.edu">
                            </div>
                            <div class="form-group">
                                <label for="timezone">Timezone</label>
                                <select id="timezone">
                                    <option selected>(UTC-05:00) Eastern Time</option>
                                    <option>(UTC-06:00) Central Time</option>
                                    <option>(UTC-07:00) Mountain Time</option>
                                    <option>(UTC-08:00) Pacific Time</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label for="dateFormat">Date Format</label>
                                <select id="dateFormat">
                                    <option selected>MM/DD/YYYY</option>
                                    <option>DD/MM/YYYY</option>
                                    <option>YYYY-MM-DD</option>
                                </select>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-primary">
                            <i class="fas fa-save"></i> Save Settings
                        </button>
                    </form>
                </div>
                
                <div class="card" style="margin-top: 30px;">
                    <h3 class="card-title">System Information</h3>
                    <div class="form-grid">
                        <div class="form-group">
                            <label>System Version</label>
                            <input type="text" value="EduPortal v2.3.1" disabled>
                        </div>
                        <div class="form-group">
                            <label>Last Update</label>
                            <input type="text" value="October 5, 2023" disabled>
                        </div>
                        <div class="form-group">
                            <label>Server Status</label>
                            <input type="text" value="Online" disabled>
                        </div>
                        <div class="form-group">
                            <label>Database Size</label>
                            <input type="text" value="2.4 GB" disabled>
                        </div>
                    </div>
                    <div class="action-buttons" style="margin-top: 20px;">
                        <button class="btn btn-warning"><i class="fas fa-sync"></i> Check for Updates</button>
                        <button class="btn btn-danger"><i class="fas fa-database"></i> Backup Database</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Student Details Modal -->
    <div class="modal" id="student-details-modal">
        <div class="modal-content" style="max-width: 600px;">
            <div class="modal-header">
                <h3 class="modal-title">Student Details</h3>
                <button class="close-modal">&times;</button>
            </div>
            <div class="modal-body">
                <div class="student-details-container">
                    <div class="student-image-container">
                        <img id="detail-student-image" src="" alt="Student Image">
                    </div>
                    
                    <div class="details-grid">
                        <div class="detail-item">
                            <span class="detail-label">Student ID:</span>
                            <span id="detail-student-id" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Name:</span>
                            <span id="detail-name" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Father's Name:</span>
                            <span id="detail-father" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Mother's Name:</span>
                            <span id="detail-mother" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Course:</span>
                            <span id="detail-course" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Date of Birth:</span>
                            <span id="detail-dob" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Gender:</span>
                            <span id="detail-gender" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Address:</span>
                            <span id="detail-address" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Phone:</span>
                            <span id="detail-phone" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Email:</span>
                            <span id="detail-email" class="detail-value"></span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary close-modal">Close</button>
            </div>
        </div>
    </div>
    
    <!-- Teacher Details Modal -->
    <div class="modal" id="teacher-details-modal">
        <div class="modal-content" style="max-width: 600px;">
            <div class="modal-header">
                <h3 class="modal-title">Teacher Details</h3>
                <button class="close-modal">&times;</button>
            </div>
            <div class="modal-body">
                <div class="teacher-details-container">
                    <div class="teacher-image-container">
                        <img id="detail-teacher-image" src="" alt="Teacher Image">
                    </div>
                    
                    <div class="details-grid">
                        <div class="detail-item">
                            <span class="detail-label">Teacher ID:</span>
                            <span id="detail-teacher-id" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Name:</span>
                            <span id="detail-teacher-name" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Subject:</span>
                            <span id="detail-teacher-subject" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Qualification:</span>
                            <span id="detail-teacher-qualification" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Date of Birth:</span>
                            <span id="detail-teacher-dob" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Gender:</span>
                            <span id="detail-teacher-gender" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Address:</span>
                            <span id="detail-teacher-address" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Phone:</span>
                            <span id="detail-teacher-phone" class="detail-value"></span>
                        </div>
                        <div class="detail-item">
                            <span class="detail-label">Email:</span>
                            <span id="detail-teacher-email" class="detail-value"></span>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer">
                <button class="btn btn-secondary close-modal">Close</button>
            </div>
        </div>
    </div>
    
    <!-- Add Teacher Modal -->
    <div class="modal" id="add-teacher-modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 class="modal-title">Add New Teacher</h3>
                <button class="close-modal">&times;</button>
            </div>
           <form id="add-teacher-form" action="AddTeacher" method="post" enctype="multipart/form-data" novalidate>
    <div class="modal-body">
        <div class="form-group">
            <label for="teacherId">Teacher ID *</label>
            <input type="text" id="teacherId" name="id" required>
            <div class="error-message" id="teacherId_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherName">Full Name *</label>
            <input type="text" id="teacherName" name="name" required>
            <div class="error-message" id="teacherName_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherSubject">Subject *</label>
            <input type="text" id="teacherSubject" name="subject" required>
            <div class="error-message" id="teacherSubject_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherQualification">Qualification *</label>
            <input type="text" id="teacherQualification" name="qualification" required>
            <div class="error-message" id="teacherQualification_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherDob">Date of Birth *</label>
            <input type="date" id="teacherDob" name="dob" required>
            <div class="error-message" id="teacherDob_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherGender">Gender *</label>
            <select id="teacherGender" name="gender" required>
                <option value="">Select Gender</option>
                <option value="Male">Male</option>
                <option value="Female">Female</option>
                <option value="Other">Other</option>
            </select>
            <div class="error-message" id="teacherGender_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherAddress">Address *</label>
            <textarea id="teacherAddress" name="address" required></textarea>
            <div class="error-message" id="teacherAddress_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherPhone">Phone Number *</label>
            <input type="text" id="teacherPhone" name="phone" required>
            <div class="error-message" id="teacherPhone_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherEmail">Email Address *</label>
            <input type="email" id="teacherEmail" name="email" required>
            <div class="error-message" id="teacherEmail_error"></div>
        </div>
        
        <div class="form-group">
            <label for="teacherImage">Teacher Photo</label>
            <input type="file" id="teacherImage" name="image" accept="image/*">
            <div class="error-message" id="teacherImage_error"></div>
        </div>
    </div>
    <div class="modal-footer">
        <button type="button" class="btn btn-secondary close-modal">Cancel</button>
        <button type="submit" class="btn btn-primary">Add Teacher</button>
    </div>
</form>
        </div>
    </div>

    <!-- Update Teacher Modal -->
    <div class="modal" id="update-teacher-modal">
        <div class="modal-content">
            <div class="modal-header">
                <h3 class="modal-title">Update Teacher</h3>
                <button class="close-modal">&times;</button>
            </div>
            <form id="update-teacher-form" action="UpdateTeacher" method="post" enctype="multipart/form-data" novalidate>
                <input type="hidden" id="update-teacher-id" name="id">
                <div class="modal-body">
                    <div class="form-group">
                        <label for="update-teacher-name">Full Name *</label>
                        <input type="text" id="update-teacher-name" name="name" required>
                        <div class="error-message" id="update-teacher-name_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-subject">Subject *</label>
                        <input type="text" id="update-teacher-subject" name="subject" required>
                        <div class="error-message" id="update-teacher-subject_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-qualification">Qualification *</label>
                        <input type="text" id="update-teacher-qualification" name="qualification" required>
                        <div class="error-message" id="update-teacher-qualification_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-dob">Date of Birth *</label>
                        <input type="date" id="update-teacher-dob" name="dob" required>
                        <div class="error-message" id="update-teacher-dob_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-gender">Gender *</label>
                        <select id="update-teacher-gender" name="gender" required>
                            <option value="">Select Gender</option>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                        <div class="error-message" id="update-teacher-gender_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-address">Address *</label>
                        <textarea id="update-teacher-address" name="address" required></textarea>
                        <div class="error-message" id="update-teacher-address_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-phone">Phone Number *</label>
                        <input type="text" id="update-teacher-phone" name="phone" required>
                        <div class="error-message" id="update-teacher-phone_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-email">Email Address *</label>
                        <input type="email" id="update-teacher-email" name="email" required>
                        <div class="error-message" id="update-teacher-email_error"></div>
                    </div>
                    
                    <div class="form-group">
                        <label for="update-teacher-image">Teacher Photo</label>
                        <input type="file" id="update-teacher-image" name="image" accept="image/*">
                        <div class="error-message" id="update-teacher-image_error"></div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary close-modal">Cancel</button>
                    <button type="submit" class="btn btn-primary">Update Teacher</button>
                </div>
            </form>
        </div>
    </div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        // ========== MOBILE NAVIGATION ==========
        const mobileMenuToggle = document.getElementById('mobile-menu-toggle');
        const sidebar = document.getElementById('sidebar');
        const sidebarOverlay = document.getElementById('sidebar-overlay');
        const mainContent = document.getElementById('main-content');
        
        if (mobileMenuToggle && sidebar) {
            mobileMenuToggle.addEventListener('click', function() {
                sidebar.classList.toggle('mobile-visible');
                sidebarOverlay.classList.toggle('active');
            });
            
            sidebarOverlay.addEventListener('click', function() {
                sidebar.classList.remove('mobile-visible');
                sidebarOverlay.classList.remove('active');
            });
            
            // Close sidebar when clicking on a menu item on mobile
            const menuLinks = document.querySelectorAll('.sidebar-menu a');
            menuLinks.forEach(link => {
                link.addEventListener('click', function() {
                    if (window.innerWidth <= 992) {
                        sidebar.classList.remove('mobile-visible');
                        sidebarOverlay.classList.remove('active');
                    }
                });
            });
        }
        
        // ========== HELPER FUNCTIONS ==========
        function showError(elementId, message) {
            const errorElement = document.getElementById(elementId);
            if (errorElement) {
                errorElement.textContent = message;
                errorElement.style.display = 'block';
            }
        }

        function isValidEmail(email) {
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            return emailRegex.test(email);
        }

        function isValidPhone(phone) {
            const phoneRegex = /^[0-9+\-\s()]{10,}$/;
            return phoneRegex.test(phone);
        }
        
        // ========== REAL-TIME VALIDATION ==========
        function validateField(field) {
            const errorId = field.id + '_error';
            const errorElement = document.getElementById(errorId);
            
            if (!errorElement) return;
            
            errorElement.style.display = 'none';
            field.style.borderColor = '#d1d3e2';
            
            if (field.hasAttribute('required') && !field.value.trim()) {
                showError(errorId, 'This field is required');
                field.style.borderColor = 'var(--danger)';
                return;
            }
            
            if (field.type === 'email' && field.value && !isValidEmail(field.value)) {
                showError(errorId, 'Please enter a valid email address');
                field.style.borderColor = 'var(--danger)';
                return;
            }
            
            // Handle both student and teacher phone fields
            const phoneFields = [
                'studentPhone', 'update-student-phone', 
                'teacherPhone', 'update-teacher-phone'
            ];
            if (phoneFields.includes(field.id) && field.value && !isValidPhone(field.value)) {
                showError(errorId, 'Please enter a valid phone number');
                field.style.borderColor = 'var(--danger)';
                return;
            }
        }
        
        function setupFormValidation(formId) {
            const form = document.getElementById(formId);
            if (!form) return;
            
            const inputs = form.querySelectorAll('input, select, textarea');
            
            inputs.forEach(input => {
                input.addEventListener('blur', function() {
                    validateField(this);
                });
                
                input.addEventListener('input', function() {
                    // Clear error when user starts typing
                    const errorId = this.id + '_error';
                    const errorElement = document.getElementById(errorId);
                    if (errorElement) {
                        errorElement.style.display = 'none';
                        this.style.borderColor = '#d1d3e2';
                    }
                });
            });
        }
        
        // ========== FORM VALIDATION FUNCTIONS ==========
        // Add Student Form Validation
        function validateAddStudentForm() {
            let isValid = true;
            
            // Clear previous errors
            document.querySelectorAll('#add-student-form .error-message').forEach(el => {
                el.style.display = 'none';
                el.textContent = '';
            });
            
            // Validate Student ID
            const studentId = document.getElementById('student_id');
            if (!studentId.value.trim()) {
                showError('student_id_error', 'Student ID is required');
                isValid = false;
            }
            
            // Validate Name
            const name = document.getElementById('studentName');
            if (!name.value.trim()) {
                showError('studentName_error', 'Full name is required');
                isValid = false;
            }
            
            // Validate Father's Name
            const father = document.getElementById('studentFather');
            if (!father.value.trim()) {
                showError('studentFather_error', "Father's name is required");
                isValid = false;
            }
            
            // Validate Mother's Name
            const mother = document.getElementById('studentMother');
            if (!mother.value.trim()) {
                showError('studentMother_error', "Mother's name is required");
                isValid = false;
            }
            
            // Validate Course
            const course = document.getElementById('studentCourse');
            if (!course.value.trim()) {
                showError('studentCourse_error', 'Course is required');
                isValid = false;
            }
            
            // Validate Date of Birth
            const dob = document.getElementById('studentDob');
            if (!dob.value) {
                showError('studentDob_error', 'Date of birth is required');
                isValid = false;
            }
            
            // Validate Gender
            const gender = document.getElementById('studentGender');
            if (!gender.value) {
                showError('studentGender_error', 'Gender is required');
                isValid = false;
            }
            
            // Validate Address
            const address = document.getElementById('studentAddress');
            if (!address.value.trim()) {
                showError('studentAddress_error', 'Address is required');
                isValid = false;
            }
            
            // Validate Phone
            const phone = document.getElementById('studentPhone');
            if (!phone.value.trim()) {
                showError('studentPhone_error', 'Phone number is required');
                isValid = false;
            } else if (!isValidPhone(phone.value)) {
                showError('studentPhone_error', 'Please enter a valid phone number');
                isValid = false;
            }
            
            // Validate Email
            const email = document.getElementById('studentEmail');
            if (!email.value.trim()) {
                showError('studentEmail_error', 'Email is required');
                isValid = false;
            } else if (!isValidEmail(email.value)) {
                showError('studentEmail_error', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate Image (if provided)
            const image = document.getElementById('studentImage');
            if (image.files.length > 0) {
                const file = image.files[0];
                const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif'];
                const maxSize = 5 * 1024 * 1024; // 5MB
                
                if (!allowedTypes.includes(file.type)) {
                    showError('studentImage_error', 'Please select a valid image file (JPG, PNG, GIF)');
                    isValid = false;
                }
                
                if (file.size > maxSize) {
                    showError('studentImage_error', 'Image size must be less than 5MB');
                    isValid = false;
                }
            }
            
            return isValid;
        }
        
        // Update Student Form Validation
        function validateUpdateStudentForm() {
            let isValid = true;
            
            // Clear previous errors
            document.querySelectorAll('#update-student-form .error-message').forEach(el => {
                el.style.display = 'none';
                el.textContent = '';
            });
            
            // Validate Name
            const name = document.getElementById('update-student-name');
            if (!name.value.trim()) {
                showError('update-student-name_error', 'Full name is required');
                isValid = false;
            }
            
            // Validate Father's Name
            const father = document.getElementById('update-student-father');
            if (!father.value.trim()) {
                showError('update-student-father_error', "Father's name is required");
                isValid = false;
            }
            
            // Validate Mother's Name
            const mother = document.getElementById('update-student-mother');
            if (!mother.value.trim()) {
                showError('update-student-mother_error', "Mother's name is required");
                isValid = false;
            }
            
            // Validate Course
            const course = document.getElementById('update-student-course');
            if (!course.value.trim()) {
                showError('update-student-course_error', 'Course is required');
                isValid = false;
            }
            
            // Validate Date of Birth
            const dob = document.getElementById('update-student-dob');
            if (!dob.value) {
                showError('update-student-dob_error', 'Date of birth is required');
                isValid = false;
            }
            
            // Validate Gender
            const gender = document.getElementById('update-student-gender');
            if (!gender.value) {
                showError('update-student-gender_error', 'Gender is required');
                isValid = false;
            }
            
            // Validate Address
            const address = document.getElementById('update-student-address');
            if (!address.value.trim()) {
                showError('update-student-address_error', 'Address is required');
                isValid = false;
            }
            
            // Validate Phone
            const phone = document.getElementById('update-student-phone');
            if (!phone.value.trim()) {
                showError('update-student-phone_error', 'Phone number is required');
                isValid = false;
            } else if (!isValidPhone(phone.value)) {
                showError('update-student-phone_error', 'Please enter a valid phone number');
                isValid = false;
            }
            
            // Validate Email
            const email = document.getElementById('update-student-email');
            if (!email.value.trim()) {
                showError('update-student-email_error', 'Email is required');
                isValid = false;
            } else if (!isValidEmail(email.value)) {
                showError('update-student-email_error', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate Image (if provided)
            const image = document.getElementById('update-student-image');
            if (image.files.length > 0) {
                const file = image.files[0];
                const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif'];
                const maxSize = 5 * 1024 * 1024; // 5MB
                
                if (!allowedTypes.includes(file.type)) {
                    showError('update-student-image_error', 'Please select a valid image file (JPG, PNG, GIF)');
                    isValid = false;
                }
                
                if (file.size > maxSize) {
                    showError('update-student-image_error', 'Image size must be less than 5MB');
                    isValid = false;
                }
            }
            
            return isValid;
        }
        
        // Add Teacher Form Validation
        function validateAddTeacherForm() {
            let isValid = true;
            
            // Clear previous errors
            document.querySelectorAll('#add-teacher-form .error-message').forEach(el => {
                el.style.display = 'none';
                el.textContent = '';
            });
            
            // Validate Teacher ID
            const teacherId = document.getElementById('teacherId');
            if (!teacherId.value.trim()) {
                showError('teacherId_error', 'Teacher ID is required');
                isValid = false;
            }
            
            // Validate Name
            const name = document.getElementById('teacherName');
            if (!name.value.trim()) {
                showError('teacherName_error', 'Full name is required');
                isValid = false;
            }
            
            // Validate Subject
            const subject = document.getElementById('teacherSubject');
            if (!subject.value.trim()) {
                showError('teacherSubject_error', 'Subject is required');
                isValid = false;
            }
            
            // Validate Qualification
            const qualification = document.getElementById('teacherQualification');
            if (!qualification.value.trim()) {
                showError('teacherQualification_error', 'Qualification is required');
                isValid = false;
            }
            
            // Validate Date of Birth
            const dob = document.getElementById('teacherDob');
            if (!dob.value) {
                showError('teacherDob_error', 'Date of birth is required');
                isValid = false;
            }
            
            // Validate Gender
            const gender = document.getElementById('teacherGender');
            if (!gender.value) {
                showError('teacherGender_error', 'Gender is required');
                isValid = false;
            }
            
            // Validate Address
            const address = document.getElementById('teacherAddress');
            if (!address.value.trim()) {
                showError('teacherAddress_error', 'Address is required');
                isValid = false;
            }
            
            // Validate Phone
            const phone = document.getElementById('teacherPhone');
            if (!phone.value.trim()) {
                showError('teacherPhone_error', 'Phone number is required');
                isValid = false;
            } else if (!isValidPhone(phone.value)) {
                showError('teacherPhone_error', 'Please enter a valid phone number');
                isValid = false;
            }
            
            // Validate Email
            const email = document.getElementById('teacherEmail');
            if (!email.value.trim()) {
                showError('teacherEmail_error', 'Email is required');
                isValid = false;
            } else if (!isValidEmail(email.value)) {
                showError('teacherEmail_error', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate Image (if provided)
            const image = document.getElementById('teacherImage');
            if (image.files.length > 0) {
                const file = image.files[0];
                const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif'];
                const maxSize = 5 * 1024 * 1024; // 5MB
                
                if (!allowedTypes.includes(file.type)) {
                    showError('teacherImage_error', 'Please select a valid image file (JPG, PNG, GIF)');
                    isValid = false;
                }
                
                if (file.size > maxSize) {
                    showError('teacherImage_error', 'Image size must be less than 5MB');
                    isValid = false;
                }
            }
            
            return isValid;
        }

        // Update Teacher Form Validation
        function validateUpdateTeacherForm() {
            let isValid = true;
            
            // Clear previous errors
            document.querySelectorAll('#update-teacher-form .error-message').forEach(el => {
                el.style.display = 'none';
                el.textContent = '';
            });
            
            // Validate Name
            const name = document.getElementById('update-teacher-name');
            if (!name.value.trim()) {
                showError('update-teacher-name_error', 'Full name is required');
                isValid = false;
            }
            
            // Validate Subject
            const subject = document.getElementById('update-teacher-subject');
            if (!subject.value.trim()) {
                showError('update-teacher-subject_error', 'Subject is required');
                isValid = false;
            }
            
            // Validate Qualification
            const qualification = document.getElementById('update-teacher-qualification');
            if (!qualification.value.trim()) {
                showError('update-teacher-qualification_error', 'Qualification is required');
                isValid = false;
            }
            
            // Validate Date of Birth
            const dob = document.getElementById('update-teacher-dob');
            if (!dob.value) {
                showError('update-teacher-dob_error', 'Date of birth is required');
                isValid = false;
            }
            
            // Validate Gender
            const gender = document.getElementById('update-teacher-gender');
            if (!gender.value) {
                showError('update-teacher-gender_error', 'Gender is required');
                isValid = false;
            }
            
            // Validate Address
            const address = document.getElementById('update-teacher-address');
            if (!address.value.trim()) {
                showError('update-teacher-address_error', 'Address is required');
                isValid = false;
            }
            
            // Validate Phone
            const phone = document.getElementById('update-teacher-phone');
            if (!phone.value.trim()) {
                showError('update-teacher-phone_error', 'Phone number is required');
                isValid = false;
            } else if (!isValidPhone(phone.value)) {
                showError('update-teacher-phone_error', 'Please enter a valid phone number');
                isValid = false;
            }
            
            // Validate Email
            const email = document.getElementById('update-teacher-email');
            if (!email.value.trim()) {
                showError('update-teacher-email_error', 'Email is required');
                isValid = false;
            } else if (!isValidEmail(email.value)) {
                showError('update-teacher-email_error', 'Please enter a valid email address');
                isValid = false;
            }
            
            // Validate Image (if provided)
            const image = document.getElementById('update-teacher-image');
            if (image.files.length > 0) {
                const file = image.files[0];
                const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif'];
                const maxSize = 5 * 1024 * 1024; // 5MB
                
                if (!allowedTypes.includes(file.type)) {
                    showError('update-teacher-image_error', 'Please select a valid image file (JPG, PNG, GIF)');
                    isValid = false;
                }
                
                if (file.size > maxSize) {
                    showError('update-teacher-image_error', 'Image size must be less than 5MB');
                    isValid = false;
                }
            }
            
            return isValid;
        }
        
        // ========== FORM SUBMISSION HANDLERS ==========
        // Add student form submission validation
        const addStudentForm = document.getElementById('add-student-form');
        if (addStudentForm) {
            addStudentForm.addEventListener('submit', function(e) {
                if (!validateAddStudentForm()) {
                    e.preventDefault();
                    
                    // Scroll to first error
                    const firstError = document.querySelector('#add-student-form .error-message[style="display: block"]');
                    if (firstError) {
                        firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }
            });
        }
        
        // Update student form submission validation
        const updateStudentForm = document.getElementById('update-student-form');
        if (updateStudentForm) {
            updateStudentForm.addEventListener('submit', function(e) {
                if (!validateUpdateStudentForm()) {
                    e.preventDefault();
                    
                    // Scroll to first error
                    const firstError = document.querySelector('#update-student-form .error-message[style="display: block"]');
                    if (firstError) {
                        firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }
            });
        }
        
        // Add teacher form submission validation
        const addTeacherForm = document.getElementById('add-teacher-form');
        if (addTeacherForm) {
            addTeacherForm.addEventListener('submit', function(e) {
                if (!validateAddTeacherForm()) {
                    e.preventDefault();
                    
                    // Scroll to first error
                    const firstError = document.querySelector('#add-teacher-form .error-message[style="display: block"]');
                    if (firstError) {
                        firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }
            });
        }

        // Update teacher form submission validation
        const updateTeacherForm = document.getElementById('update-teacher-form');
        if (updateTeacherForm) {
            updateTeacherForm.addEventListener('submit', function(e) {
                if (!validateUpdateTeacherForm()) {
                    e.preventDefault();
                    
                    // Scroll to first error
                    const firstError = document.querySelector('#update-teacher-form .error-message[style="display: block"]');
                    if (firstError) {
                        firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }
            });
        }
        
        // ========== SETUP FORM VALIDATION ==========
        // Setup validation for all forms
        setupFormValidation('add-student-form');
        setupFormValidation('update-student-form');
        setupFormValidation('add-teacher-form');
        setupFormValidation('update-teacher-form');
        
        // ========== SIDEBAR NAVIGATION ==========
        const menuLinks = document.querySelectorAll('.sidebar-menu a[data-target]');
        const contentSections = document.querySelectorAll('.content-section');
        
        menuLinks.forEach(link => {
            link.addEventListener('click', function(e) {
                e.preventDefault();
                menuLinks.forEach(item => item.classList.remove('active'));
                contentSections.forEach(section => section.classList.remove('active'));
                this.classList.add('active');
                document.getElementById(this.getAttribute('data-target')).classList.add('active');
            });
        });
        
        // ========== NOTIFICATION PANEL ==========
        const notificationIcon = document.getElementById('notification-icon');
        const notificationPanel = document.getElementById('notification-panel');
        
        if (notificationIcon && notificationPanel) {
            notificationIcon.addEventListener('click', function(e) {
                e.stopPropagation();
                notificationPanel.classList.toggle('active');
            });
            
            document.addEventListener('click', function(e) {
                if (!notificationIcon.contains(e.target) && !notificationPanel.contains(e.target)) {
                    notificationPanel.classList.remove('active');
                }
            });
        }
        
        // ========== STUDENT SEARCH FUNCTIONALITY ==========
        const studentSearchInput = document.getElementById('student-search-input');
        const studentSearchType = document.getElementById('student-search-type');
        const studentSearchBtn = document.getElementById('student-search-btn');
        const studentResetBtn = document.getElementById('student-reset-btn');
        const studentSearchResults = document.getElementById('student-search-results');
        const studentSearchQuery = document.getElementById('student-search-query');

        if (studentSearchBtn && studentResetBtn) {
            studentSearchBtn.addEventListener('click', performStudentSearch);
            studentResetBtn.addEventListener('click', resetStudentSearch);
            studentSearchInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') performStudentSearch();
            });
        }

        function performStudentSearch() {
            const query = studentSearchInput.value.trim().toLowerCase();
            const searchType = studentSearchType.value;
            
            if (query === '') {
                resetStudentSearch();
                return;
            }
            
            const studentRows = document.querySelectorAll('#students tbody tr');
            let foundCount = 0;
            
            studentRows.forEach(row => {
                if (row.classList.contains('no-data')) return;
                
                let match = false;
                const studentId = row.getAttribute('data-student-id') || '';
                const name = row.getAttribute('data-name') || '';
                const course = row.getAttribute('data-course') || '';
                const email = row.getAttribute('data-email') || '';
                const father = row.getAttribute('data-father') || '';
                
                switch (searchType) {
                    case 'name':
                        match = name.toLowerCase().includes(query);
                        break;
                    case 'id':
                        match = studentId.toLowerCase().includes(query);
                        break;
                    case 'course':
                        match = course.toLowerCase().includes(query);
                        break;
                    case 'email':
                        match = email.toLowerCase().includes(query);
                        break;
                    case 'all':
                    default:
                        match = (
                            name.toLowerCase().includes(query) ||
                            studentId.toLowerCase().includes(query) ||
                            course.toLowerCase().includes(query) ||
                            email.toLowerCase().includes(query) ||
                            father.toLowerCase().includes(query)
                        );
                        break;
                }
                
                if (match) {
                    row.style.display = '';
                    foundCount++;
                } else {
                    row.style.display = 'none';
                }
            });
            
            studentSearchQuery.textContent = query;
            studentSearchResults.style.display = 'block';
            studentSearchResults.querySelector('span').textContent = ` - Found ${foundCount} student(s)`;
        }

        function resetStudentSearch() {
            studentSearchInput.value = '';
            studentSearchType.value = 'all';
            studentSearchResults.style.display = 'none';
            
            const studentRows = document.querySelectorAll('#students tbody tr');
            studentRows.forEach(row => {
                row.style.display = '';
            });
        }
        
        // ========== TEACHER SEARCH FUNCTIONALITY ==========
        const teacherSearchInput = document.getElementById('teacher-search-input');
        const teacherSearchType = document.getElementById('teacher-search-type');
        const teacherSearchBtn = document.getElementById('teacher-search-btn');
        const teacherResetBtn = document.getElementById('teacher-reset-btn');
        const teacherSearchResults = document.getElementById('teacher-search-results');
        const teacherSearchQuery = document.getElementById('teacher-search-query');

        if (teacherSearchBtn && teacherResetBtn) {
            teacherSearchBtn.addEventListener('click', performTeacherSearch);
            teacherResetBtn.addEventListener('click', resetTeacherSearch);
            teacherSearchInput.addEventListener('keypress', function(e) {
                if (e.key === 'Enter') performTeacherSearch();
            });
        }

        function performTeacherSearch() {
            const query = teacherSearchInput.value.trim().toLowerCase();
            const searchType = teacherSearchType.value;
            
            if (query === '') {
                resetTeacherSearch();
                return;
            }
            
            const teacherRows = document.querySelectorAll('#teachers tbody tr');
            let foundCount = 0;
            
            teacherRows.forEach(row => {
                let match = false;
                const teacherId = row.getAttribute('data-teacher-id') || '';
                const name = row.getAttribute('data-name') || '';
                const email = row.getAttribute('data-email') || '';
                const subject = row.getAttribute('data-subject') || '';
                
                switch (searchType) {
                    case 'name':
                        match = name.toLowerCase().includes(query);
                        break;
                    case 'id':
                        match = teacherId.toLowerCase().includes(query);
                        break;
                    case 'email':
                        match = email.toLowerCase().includes(query);
                        break;
                    case 'subject':
                        match = subject.toLowerCase().includes(query);
                        break;
                    case 'all':
                    default:
                        match = (
                            name.toLowerCase().includes(query) ||
                            teacherId.toLowerCase().includes(query) ||
                            email.toLowerCase().includes(query) ||
                            subject.toLowerCase().includes(query)
                        );
                        break;
                }
                
                if (match) {
                    row.style.display = '';
                    foundCount++;
                } else {
                    row.style.display = 'none';
                }
            });
            
            teacherSearchQuery.textContent = query;
            teacherSearchResults.style.display = 'block';
            teacherSearchResults.querySelector('span').textContent = ` - Found ${foundCount} teacher(s)`;
        }

        function resetTeacherSearch() {
            teacherSearchInput.value = '';
            teacherSearchType.value = 'all';
            teacherSearchResults.style.display = 'none';
            
            const teacherRows = document.querySelectorAll('#teachers tbody tr');
            teacherRows.forEach(row => {
                row.style.display = '';
            });
        }
        
        // ========== CLEAR SEARCH BUTTONS ==========
        document.querySelectorAll('.clear-search-btn').forEach(button => {
            button.addEventListener('click', function() {
                if (this.closest('#student-search-results')) {
                    resetStudentSearch();
                } else if (this.closest('#teacher-search-results')) {
                    resetTeacherSearch();
                }
            });
        });

        // ========== MODAL HANDLING ==========
        const addStudentBtn = document.getElementById('add-student-btn');
        const addStudentModal = document.getElementById('add-student-modal');
        
        if (addStudentBtn && addStudentModal) {
            addStudentBtn.addEventListener('click', () => {
                addStudentModal.style.display = 'flex';
            });
        }
        
        // Add teacher modal
        const addTeacherBtn = document.getElementById('add-teacher-btn');
        const addTeacherModal = document.getElementById('add-teacher-modal');
        
        if (addTeacherBtn && addTeacherModal) {
            addTeacherBtn.addEventListener('click', () => {
                addTeacherModal.style.display = 'flex';
            });
        }
        
        // Close modals
        document.querySelectorAll('.close-modal').forEach(button => {
            button.addEventListener('click', function() {
                const modal = this.closest('.modal');
                if (modal) modal.style.display = 'none';
            });
        });
        
        document.querySelectorAll('.modal').forEach(modal => {
            modal.addEventListener('click', function(e) {
                if (e.target === this) this.style.display = 'none';
            });
        });
        
        // ========== STUDENT DETAILS FUNCTIONALITY ==========
        const viewDetailsButtons = document.querySelectorAll('.view-details-btn');
        const studentDetailsModal = document.getElementById('student-details-modal');

        viewDetailsButtons.forEach(button => {
            button.addEventListener('click', function() {
                // Get all data attributes
                const id = this.getAttribute('data-id');
                const name = this.getAttribute('data-name');
                const father = this.getAttribute('data-father');
                const mother = this.getAttribute('data-mother');
                const course = this.getAttribute('data-course');
                const dob = this.getAttribute('data-dob');
                const gender = this.getAttribute('data-gender');
                const address = this.getAttribute('data-address');
                const phone = this.getAttribute('data-phone');
                const email = this.getAttribute('data-email');
                
                // Get image path - use the exact path from the database
                let imagePath = this.getAttribute('data-image');
                
                // Set the values in the modal
                document.getElementById('detail-student-id').textContent = id;
                document.getElementById('detail-name').textContent = name;
                document.getElementById('detail-father').textContent = father;
                document.getElementById('detail-mother').textContent = mother;
                document.getElementById('detail-course').textContent = course;
                document.getElementById('detail-dob').textContent = dob;
                document.getElementById('detail-gender').textContent = gender;
                document.getElementById('detail-address').textContent = address;
                document.getElementById('detail-phone').textContent = phone;
                document.getElementById('detail-email').textContent = email;
                
                // Set the image - use the path as is (it's already correct from the server)
                const imgElement = document.getElementById('detail-student-image');
                if (imagePath && imagePath !== 'null') {
                    imgElement.src = imagePath;
                } else {
                    imgElement.src = 'https://via.placeholder.com/150x150?text=No+Image';
                }
                
                // Show the modal
                studentDetailsModal.style.display = 'flex';
            });
        });

        // ========== TEACHER DETAILS FUNCTIONALITY ==========
        const viewTeacherDetailsButtons = document.querySelectorAll('.view-teacher-details-btn');
        const teacherDetailsModal = document.getElementById('teacher-details-modal');

        viewTeacherDetailsButtons.forEach(button => {
            button.addEventListener('click', function() {
                // Get all data attributes
                const id = this.getAttribute('data-id');
                const name = this.getAttribute('data-name');
                const subject = this.getAttribute('data-subject');
                const qualification = this.getAttribute('data-qualification');
                const dob = this.getAttribute('data-dob');
                const gender = this.getAttribute('data-gender');
                const address = this.getAttribute('data-address');
                const phone = this.getAttribute('data-phone');
                const email = this.getAttribute('data-email');
                
                // Get image path - use the exact path from the database
                let imagePath = this.getAttribute('data-image');
                
                // Set the values in the modal
                document.getElementById('detail-teacher-id').textContent = id;
                document.getElementById('detail-teacher-name').textContent = name;
                document.getElementById('detail-teacher-subject').textContent = subject;
                document.getElementById('detail-teacher-qualification').textContent = qualification;
                document.getElementById('detail-teacher-dob').textContent = dob;
                document.getElementById('detail-teacher-gender').textContent = gender;
                document.getElementById('detail-teacher-address').textContent = address;
                document.getElementById('detail-teacher-phone').textContent = phone;
                document.getElementById('detail-teacher-email').textContent = email;
                
                // Set the image - use the path as is (it's already correct from the server)
                const imgElement = document.getElementById('detail-teacher-image');
                if (imagePath && imagePath !== 'null') {
                    imgElement.src = imagePath;
                } else {
                    imgElement.src = 'https://via.placeholder.com/150x150?text=No+Image';
                }
                
                // Show the modal
                teacherDetailsModal.style.display = 'flex';
            });
        });
        
        // ========== EDIT STUDENT BUTTONS ==========
        document.querySelectorAll('.edit-student-btn').forEach(button => {
            button.addEventListener('click', function() {
                const modal = document.getElementById('update-student-modal');
                if (!modal) return;
                
                document.getElementById('update-student-id').value = this.getAttribute('data-id');
                document.getElementById('update-student-name').value = this.getAttribute('data-name');
                document.getElementById('update-student-father').value = this.getAttribute('data-father');
                document.getElementById('update-student-mother').value = this.getAttribute('data-mother');
                document.getElementById('update-student-course').value = this.getAttribute('data-course');
                document.getElementById('update-student-dob').value = this.getAttribute('data-dob');
                document.getElementById('update-student-gender').value = this.getAttribute('data-gender');
                document.getElementById('update-student-address').value = this.getAttribute('data-address');
                document.getElementById('update-student-phone').value = this.getAttribute('data-phone');
                document.getElementById('update-student-email').value = this.getAttribute('data-email');
                
                modal.style.display = 'flex';
            });
        });
        
        // ========== EDIT TEACHER BUTTONS ==========
        document.querySelectorAll('.edit-teacher-btn').forEach(button => {
            button.addEventListener('click', function() {
                const modal = document.getElementById('update-teacher-modal');
                if (!modal) return;
                
                document.getElementById('update-teacher-id').value = this.getAttribute('data-id');
                document.getElementById('update-teacher-name').value = this.getAttribute('data-name');
                document.getElementById('update-teacher-subject').value = this.getAttribute('data-subject');
                document.getElementById('update-teacher-qualification').value = this.getAttribute('data-qualification');
                document.getElementById('update-teacher-dob').value = this.getAttribute('data-dob');
                document.getElementById('update-teacher-gender').value = this.getAttribute('data-gender');
                document.getElementById('update-teacher-address').value = this.getAttribute('data-address');
                document.getElementById('update-teacher-phone').value = this.getAttribute('data-phone');
                document.getElementById('update-teacher-email').value = this.getAttribute('data-email');
                
                modal.style.display = 'flex';
            });
        });
        
        // ========== NOTIFICATIONS ==========
        const markAllRead = document.querySelector('.mark-all-read');
        if (markAllRead) {
            markAllRead.addEventListener('click', function() {
                document.querySelectorAll('.notification-item.unread').forEach(item => {
                    item.classList.remove('unread');
                });
                document.querySelector('.notification-count').textContent = '0';
            });
        }
        
        // ========== AUTO-HIDE ALERTS ==========
        setTimeout(function() {
            const alerts = document.querySelectorAll('.alert');
            alerts.forEach(alert => {
                alert.style.display = 'none';
            });
        }, 5000);
    });
</script>
</body>
</html>