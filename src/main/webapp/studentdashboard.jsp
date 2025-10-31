<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #4a6da7;
            --secondary: #7e57c2;
            --accent: #29b6f6;
            --light: #f5f7fa;
            --dark: #2c3e50;
            --success: #66bb6a;
            --warning: #ffa726;
            --danger: #ef5350;
            --gray: #78909c;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f0f2f5;
            color: var(--dark);
        }
        
        .container {
            display: flex;
            min-height: 100vh;
        }
        
        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background: var(--primary);
            color: white;
            padding: 20px 0;
            transition: all 0.3s ease;
        }
        
        .logo {
            text-align: center;
            padding: 20px;
            background: rgba(0, 0, 0, 0.2);
            margin-bottom: 20px;
        }
        
        .logo h2 {
            font-size: 1.5rem;
        }
        
        .sidebar-menu {
            list-style: none;
        }
        
        .sidebar-menu li {
            margin-bottom: 5px;
        }
        
        .sidebar-menu a {
            display: flex;
            align-items: center;
            padding: 15px 20px;
            color: white;
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .sidebar-menu a:hover, .sidebar-menu a.active {
            background: rgba(255, 255, 255, 0.1);
            border-left: 4px solid var(--accent);
        }
        
        .sidebar-menu i {
            margin-right: 10px;
            font-size: 1.2rem;
        }
        
        /* Main Content Styles */
        .main-content {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            background: white;
            padding: 15px 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        .welcome h1 {
            font-size: 1.8rem;
            color: var(--dark);
        }
        
        .welcome p {
            color: var(--gray);
        }
        
        .user-actions {
            display: flex;
            align-items: center;
        }
        
        .notification {
            position: relative;
            margin-right: 20px;
        }
        
        .notification i {
            font-size: 1.3rem;
            color: var(--gray);
        }
        
        .notification-count {
            position: absolute;
            top: -5px;
            right: -5px;
            background: var(--danger);
            color: white;
            border-radius: 50%;
            width: 18px;
            height: 18px;
            font-size: 0.7rem;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        
        .user-profile {
            display: flex;
            align-items: center;
        }
        
        .user-profile img {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            margin-right: 10px;
            object-fit: cover;
        }
        
        /* Dashboard Cards */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .card {
            background: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }
        
        .card-title {
            font-size: 1.2rem;
            color: var(--dark);
        }
        
        .card-icon {
            width: 40px;
            height: 40px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(41, 182, 246, 0.1);
            color: var(--accent);
        }
        
        /* Content Sections */
        .content-section {
            display: none;
            background: white;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
            margin-bottom: 30px;
        }
        
        .content-section.active {
            display: block;
        }
        
        .section-title {
            font-size: 1.5rem;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
            color: var(--primary);
        }
        
        /* Profile Section */
        .profile-info {
            display: grid;
            grid-template-columns: 1fr 2fr;
            gap: 30px;
        }
        
        .profile-picture {
            text-align: center;
        }
        
        .profile-picture img {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            object-fit: cover;
            margin-bottom: 15px;
            border: 4px solid var(--light);
        }
        
        .profile-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        
        .detail-item {
            margin-bottom: 15px;
        }
        
        .detail-item label {
            display: block;
            font-weight: 600;
            color: var(--gray);
            margin-bottom: 5px;
            font-size: 0.9rem;
        }
        
        .detail-item p {
            font-size: 1.1rem;
        }
        
        /* Fee Section */
        .fee-summary {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .fee-card {
            background: var(--light);
            border-radius: 8px;
            padding: 20px;
            text-align: center;
        }
        
        .fee-card.overdue {
            background: rgba(239, 83, 80, 0.1);
        }
        
        .fee-card.paid {
            background: rgba(102, 187, 106, 0.1);
        }
        
        .fee-amount {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .fee-card.overdue .fee-amount {
            color: var(--danger);
        }
        
        .fee-card.paid .fee-amount {
            color: var(--success);
        }
        
        .fee-history {
            margin-top: 30px;
        }
        
        .table {
            width: 100%;
            border-collapse: collapse;
        }
        
        .table th, .table td {
            padding: 12px 15px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }
        
        .table th {
            background: var(--light);
            font-weight: 600;
        }
        
        .status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
        }
        
        .status.paid {
            background: rgba(102, 187, 106, 0.2);
            color: var(--success);
        }
        
        .status.pending {
            background: rgba(255, 167, 38, 0.2);
            color: var(--warning);
        }
        
        .status.overdue {
            background: rgba(239, 83, 80, 0.2);
            color: var(--danger);
        }
        
        /* Responsive Design */
        @media (max-width: 992px) {
            .container {
                flex-direction: column;
            }
            
            .sidebar {
                width: 100%;
                height: auto;
                padding: 10px 0;
            }
            
            .sidebar-menu {
                display: flex;
                overflow-x: auto;
            }
            
            .sidebar-menu li {
                margin-bottom: 0;
                margin-right: 5px;
            }
            
            .sidebar-menu a {
                padding: 10px 15px;
                border-left: none;
                border-bottom: 2px solid transparent;
            }
            
            .sidebar-menu a:hover, .sidebar-menu a.active {
                border-left: none;
                border-bottom: 2px solid var(--accent);
            }
            
            .profile-info {
                grid-template-columns: 1fr;
            }
        }
        
        @media (max-width: 576px) {
            .dashboard-cards {
                grid-template-columns: 1fr;
            }
            
            .profile-details {
                grid-template-columns: 1fr;
            }
            
            .header {
                flex-direction: column;
                text-align: center;
            }
            
            .user-actions {
                margin-top: 15px;
            }
        }
    </style>
</head>
<body>




    <div class="container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo">
                <h2><i class="fas fa-graduation-cap"></i> EduPortal</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="#" class="active" data-target="dashboard"><i class="fas fa-home"></i> Dashboard</a></li>
                <li><a href="#" data-target="profile"><i class="fas fa-user"></i> Profile</a></li>
                <li><a href="#" data-target="fee"><i class="fas fa-credit-card"></i> Fee Details</a></li>
                <li><a href="#" data-target="exam"><i class="fas fa-file-alt"></i> Exam Results</a></li>
                <li><a href="#" data-target="admit"><i class="fas fa-id-card"></i> Admit Card</a></li>
                <li><a href="#" data-target="study"><i class="fas fa-book"></i> Study Material</a></li>
                <li><a href="#" data-target="settings"><i class="fas fa-cog"></i> Settings</a></li>
                <li><a href="#"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Header -->
            <div class="header">
                <div class="welcome">
                    <h1>Welcome, Sarah Johnson!</h1>
                    <p>Computer Science - 3rd Semester</p>
                </div>
                <div class="user-actions">
                    <div class="notification">
                        <i class="fas fa-bell"></i>
                        <span class="notification-count">3</span>
                    </div>
                    <div class="user-profile">
                        <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="User Profile">
                        <span>Sarah</span>
                    </div>
                </div>
            </div>

            <!-- Dashboard Overview -->
            <div class="content-section active" id="dashboard">
                <h2 class="section-title">Dashboard Overview</h2>
                <div class="dashboard-cards">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Fee Status</h3>
                            <div class="card-icon">
                                <i class="fas fa-credit-card"></i>
                            </div>
                        </div>
                        <p class="fee-amount" style="color: var(--danger);">$425.00 Due</p>
                        <p>Due Date: 15 Oct 2023</p>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Exam Results</h3>
                            <div class="card-icon">
                                <i class="fas fa-chart-bar"></i>
                            </div>
                        </div>
                        <p class="fee-amount" style="color: var(--primary);">CGPA: 3.75</p>
                        <p>Last Semester: 3.68</p>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Upcoming Exams</h3>
                            <div class="card-icon">
                                <i class="fas fa-calendar-alt"></i>
                            </div>
                        </div>
                        <p class="fee-amount" style="color: var(--secondary);">5 Exams</p>
                        <p>Next: Data Structures - Oct 20</p>
                    </div>
                </div>
                
                <div class="card">
                    <h3 class="card-title">Recent Notifications</h3>
                    <table class="table">
                        <tr>
                            <th>Date</th>
                            <th>Notification</th>
                            <th>Status</th>
                        </tr>
                        <tr>
                            <td>Oct 5, 2023</td>
                            <td>Fee payment reminder for October</td>
                            <td><span class="status pending">Unread</span></td>
                        </tr>
                        <tr>
                            <td>Oct 3, 2023</td>
                            <td>Exam schedule published for Fall 2023</td>
                            <td><span class="status paid">Read</span></td>
                        </tr>
                        <tr>
                            <td>Sep 28, 2023</td>
                            <td>New study material available for Algorithms</td>
                            <td><span class="status paid">Read</span></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Profile Section -->
            <div class="content-section" id="profile">
                <h2 class="section-title">Student Profile</h2>
                <div class="profile-info">
                    <div class="profile-picture">
                        <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Student Photo">
                        <button class="btn"><i class="fas fa-edit"></i> Edit Photo</button>
                    </div>
                    <div class="profile-details">
                        <div class="detail-item">
                            <label>Student ID</label>
                            <p>STU20230045</p>
                        </div>
                        <div class="detail-item">
                            <label>Full Name</label>
                            <p>Sarah Johnson</p>
                        </div>
                        <div class="detail-item">
                            <label>Email</label>
                            <p>sarah.j@campus.edu</p>
                        </div>
                        <div class="detail-item">
                            <label>Phone</label>
                            <p>+1 (555) 123-4567</p>
                        </div>
                        <div class="detail-item">
                            <label>Date of Birth</label>
                            <p>March 15, 2002</p>
                        </div>
                        <div class="detail-item">
                            <label>Program</label>
                            <p>B.Tech Computer Science</p>
                        </div>
                        <div class="detail-item">
                            <label>Current Semester</label>
                            <p>3rd Semester</p>
                        </div>
                        <div class="detail-item">
                            <label>Admission Date</label>
                            <p>August 15, 2022</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Fee Details Section -->
            <div class="content-section" id="fee">
                <h2 class="section-title">Fee Details</h2>
                <div class="fee-summary">
                    <div class="fee-card overdue">
                        <h3>Total Due</h3>
                        <p class="fee-amount">$425.00</p>
                        <p>Due Date: Oct 15, 2023</p>
                    </div>
                    <div class="fee-card">
                        <h3>Last Payment</h3>
                        <p class="fee-amount">$850.00</p>
                        <p>Paid on: Aug 10, 2023</p>
                    </div>
                    <div class="fee-card paid">
                        <h3>Total Paid</h3>
                        <p class="fee-amount">$2,550.00</p>
                        <p>This Academic Year</p>
                    </div>
                </div>
                
                <div class="fee-history">
                    <h3>Payment History</h3>
                    <table class="table">
                        <tr>
                            <th>Date</th>
                            <th>Description</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                        <tr>
                            <td>Aug 10, 2023</td>
                            <td>Semester Fee - Fall 2023</td>
                            <td>$850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>May 5, 2023</td>
                            <td>Semester Fee - Spring 2023</td>
                            <td>$850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>Jan 12, 2023</td>
                            <td>Semester Fee - Winter 2023</td>
                            <td>$850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>Oct 15, 2023</td>
                            <td>Semester Fee - Fall 2023 (2nd Installment)</td>
                            <td>$425.00</td>
                            <td><span class="status overdue">Due</span></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Exam Results Section -->
            <div class="content-section" id="exam">
                <h2 class="section-title">Exam Results</h2>
                <div class="card">
                    <h3>Semester Results</h3>
                    <table class="table">
                        <tr>
                            <th>Semester</th>
                            <th>SGPA</th>
                            <th>CGPA</th>
                            <th>Class Rank</th>
                            <th>Result</th>
                        </tr>
                        <tr>
                            <td>Spring 2023</td>
                            <td>3.82</td>
                            <td>3.75</td>
                            <td>12/180</td>
                            <td><span class="status paid">Passed</span></td>
                        </tr>
                        <tr>
                            <td>Winter 2022</td>
                            <td>3.68</td>
                            <td>3.71</td>
                            <td>18/180</td>
                            <td><span class="status paid">Passed</span></td>
                        </tr>
                        <tr>
                            <td>Fall 2022</td>
                            <td>3.62</td>
                            <td>3.62</td>
                            <td>22/180</td>
                            <td><span class="status paid">Passed</span></td>
                        </tr>
                    </table>
                </div>
                
                <div class="card">
                    <h3>Subject-wise Performance</h3>
                    <table class="table">
                        <tr>
                            <th>Subject</th>
                            <th>Grade</th>
                            <th>Credits</th>
                            <th>Status</th>
                        </tr>
                        <tr>
                            <td>Data Structures</td>
                            <td>A</td>
                            <td>4</td>
                            <td><span class="status paid">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Algorithms</td>
                            <td>B+</td>
                            <td>4</td>
                            <td><span class="status paid">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Database Systems</td>
                            <td>A-</td>
                            <td>3</td>
                            <td><span class="status paid">Completed</span></td>
                        </tr>
                        <tr>
                            <td>Operating Systems</td>
                            <td>In Progress</td>
                            <td>4</td>
                            <td><span class="status pending">Current</span></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Admit Card Section -->
            <div class="content-section" id="admit">
                <h2 class="section-title">Admit Card</h2>
                <div class="card">
                    <h3>Current Admit Cards</h3>
                    <table class="table">
                        <tr>
                            <th>Exam</th>
                            <th>Date</th>
                            <th>Time</th>
                            <th>Venue</th>
                            <th>Action</th>
                        </tr>
                        <tr>
                            <td>Data Structures</td>
                            <td>Oct 20, 2023</td>
                            <td>9:00 AM</td>
                            <td>Hall A-102</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                        <tr>
                            <td>Operating Systems</td>
                            <td>Oct 22, 2023</td>
                            <td>1:00 PM</td>
                            <td>Hall B-205</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                        <tr>
                            <td>Computer Networks</td>
                            <td>Oct 25, 2023</td>
                            <td>9:00 AM</td>
                            <td>Hall C-101</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                    </table>
                </div>
                
                <div class="card">
                    <h3>Previous Admit Cards</h3>
                    <table class="table">
                        <tr>
                            <th>Exam</th>
                            <th>Date</th>
                            <th>Semester</th>
                            <th>Action</th>
                        </tr>
                        <tr>
                            <td>Algorithms</td>
                            <td>May 15, 2023</td>
                            <td>Spring 2023</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                        <tr>
                            <td>Database Systems</td>
                            <td>May 18, 2023</td>
                            <td>Spring 2023</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Study Material Section -->
            <div class="content-section" id="study">
                <h2 class="section-title">Study Material</h2>
                <div class="dashboard-cards">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Data Structures</h3>
                            <div class="card-icon">
                                <i class="fas fa-book"></i>
                            </div>
                        </div>
                        <p>5 PDFs, 3 Videos, 2 Assignments</p>
                        <button class="btn" style="margin-top: 15px;"><i class="fas fa-folder-open"></i> View Materials</button>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Operating Systems</h3>
                            <div class="card-icon">
                                <i class="fas fa-book"></i>
                            </div>
                        </div>
                        <p>7 PDFs, 5 Videos, 4 Assignments</p>
                        <button class="btn" style="margin-top: 15px;"><i class="fas fa-folder-open"></i> View Materials</button>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Computer Networks</h3>
                            <div class="card-icon">
                                <i class="fas fa-book"></i>
                            </div>
                        </div>
                        <p>4 PDFs, 6 Videos, 3 Assignments</p>
                        <button class="btn" style="margin-top: 15px;"><i class="fas fa-folder-open"></i> View Materials</button>
                    </div>
                </div>
                
                <div class="card">
                    <h3>Recent Uploads</h3>
                    <table class="table">
                        <tr>
                            <th>Date</th>
                            <th>Subject</th>
                            <th>Material Type</th>
                            <th>File</th>
                            <th>Action</th>
                        </tr>
                        <tr>
                            <td>Oct 10, 2023</td>
                            <td>Operating Systems</td>
                            <td>Lecture Notes</td>
                            <td>OS_Chapter5.pdf</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                        <tr>
                            <td>Oct 8, 2023</td>
                            <td>Data Structures</td>
                            <td>Assignment</td>
                            <td>DS_Assignment3.pdf</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                        <tr>
                            <td>Oct 5, 2023</td>
                            <td>Computer Networks</td>
                            <td>Video Lecture</td>
                            <td>CN_Lecture8.mp4</td>
                            <td><button class="btn"><i class="fas fa-download"></i> Download</button></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Settings Section -->
            <div class="content-section" id="settings">
                <h2 class="section-title">Profile Settings</h2>
                <div class="card">
                    <h3>Update Profile Information</h3>
                    <form>
                        <div class="profile-details">
                            <div class="detail-item">
                                <label for="email">Email Address</label>
                                <input type="email" id="email" value="sarah.j@campus.edu">
                            </div>
                            <div class="detail-item">
                                <label for="phone">Phone Number</label>
                                <input type="tel" id="phone" value="+1 (555) 123-4567">
                            </div>
                            <div class="detail-item">
                                <label for="address">Address</label>
                                <textarea id="address" rows="2">123 College Ave, Campus Town</textarea>
                            </div>
                            <div class="detail-item">
                                <label for="password">New Password</label>
                                <input type="password" id="password" placeholder="Enter new password">
                            </div>
                            <div class="detail-item">
                                <label for="confirm-password">Confirm Password</label>
                                <input type="password" id="confirm-password" placeholder="Confirm new password">
                            </div>
                        </div>
                        <button type="submit" class="btn" style="background: var(--primary); color: white; padding: 12px 25px; margin-top: 20px;">
                            <i class="fas fa-save"></i> Save Changes
                        </button>
                    </form>
                </div>
                
                <div class="card">
                    <h3>Notification Preferences</h3>
                    <form>
                        <div class="profile-details">
                            <div class="detail-item">
                                <label class="checkbox">
                                    <input type="checkbox" checked> Email Notifications
                                </label>
                            </div>
                            <div class="detail-item">
                                <label class="checkbox">
                                    <input type="checkbox" checked> SMS Notifications
                                </label>
                            </div>
                            <div class="detail-item">
                                <label class="checkbox">
                                    <input type="checkbox" checked> Fee Reminders
                                </label>
                            </div>
                            <div class="detail-item">
                                <label class="checkbox">
                                    <input type="checkbox" checked> Exam Alerts
                                </label>
                            </div>
                            <div class="detail-item">
                                <label class="checkbox">
                                    <input type="checkbox"> Promotion Emails
                                </label>
                            </div>
                            <div class="detail-item">
                                <label class="checkbox">
                                    <input type="checkbox" checked> Study Material Updates
                                </label>
                            </div>
                        </div>
                        <button type="submit" class="btn" style="background: var(--primary); color: white; padding: 12px 25px; margin-top: 20px;">
                            <i class="fas fa-save"></i> Save Preferences
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Simple JavaScript to handle navigation
        document.addEventListener('DOMContentLoaded', function() {
            const menuLinks = document.querySelectorAll('.sidebar-menu a');
            const contentSections = document.querySelectorAll('.content-section');
            
            menuLinks.forEach(link => {
                link.addEventListener('click', function(e) {
                    e.preventDefault();
                    
                    // Remove active class from all links and sections
                    menuLinks.forEach(item => item.classList.remove('active'));
                    contentSections.forEach(section => section.classList.remove('active'));
                    
                    // Add active class to clicked link
                    this.classList.add('active');
                    
                    // Show the corresponding section
                    const target = this.getAttribute('data-target');
                    document.getElementById(target).classList.add('active');
                });
            });
        });
    </script>
</body>
</html>