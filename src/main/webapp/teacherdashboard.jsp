<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Teacher Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary: #3f51b5;
            --secondary: #7986cb;
            --accent: #ff4081;
            --light: #f5f7fa;
            --dark: #2c3e50;
            --success: #4caf50;
            --warning: #ff9800;
            --danger: #f44336;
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
            background: rgba(255, 64, 129, 0.1);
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
        
        /* Salary Section */
        .salary-summary {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .salary-card {
            background: var(--light);
            border-radius: 8px;
            padding: 20px;
            text-align: center;
        }
        
        .salary-card.paid {
            background: rgba(76, 175, 80, 0.1);
        }
        
        .salary-card.pending {
            background: rgba(255, 152, 0, 0.1);
        }
        
        .salary-amount {
            font-size: 1.8rem;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .salary-card.paid .salary-amount {
            color: var(--success);
        }
        
        .salary-card.pending .salary-amount {
            color: var(--warning);
        }
        
        .salary-history {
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
            background: rgba(76, 175, 80, 0.2);
            color: var(--success);
        }
        
        .status.pending {
            background: rgba(255, 152, 0, 0.2);
            color: var(--warning);
        }
        
        /* Upload Section */
        .upload-area {
            border: 2px dashed var(--secondary);
            border-radius: 8px;
            padding: 30px;
            text-align: center;
            margin-bottom: 30px;
            background: rgba(121, 134, 203, 0.05);
        }
        
        .upload-icon {
            font-size: 3rem;
            color: var(--secondary);
            margin-bottom: 15px;
        }
        
        .btn {
            padding: 10px 20px;
            background: var(--primary);
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }
        
        .btn:hover {
            background: var(--secondary);
        }
        
        .btn i {
            margin-right: 8px;
        }
        
        .upload-form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: var(--dark);
        }
        
        .form-group input, .form-group select, .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1rem;
        }
        
        .form-group textarea {
            min-height: 100px;
            resize: vertical;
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
            
            .upload-form {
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
            
            .salary-summary {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo">
                <h2><i class="fas fa-chalkboard-teacher"></i> EduPortal</h2>
            </div>
            <ul class="sidebar-menu">
                <li><a href="#" class="active" data-target="dashboard"><i class="fas fa-home"></i> Dashboard</a></li>
                <li><a href="#" data-target="profile"><i class="fas fa-user"></i> Profile</a></li>
                <li><a href="#" data-target="salary"><i class="fas fa-money-check"></i> Salary</a></li>
                <li><a href="#" data-target="upload"><i class="fas fa-upload"></i> Upload Materials</a></li>
                <li><a href="#" data-target="students"><i class="fas fa-users"></i> Students</a></li>
                <li><a href="#" data-target="classes"><i class="fas fa-book"></i> Classes</a></li>
                <li><a href="#" data-target="settings"><i class="fas fa-cog"></i> Settings</a></li>
                <li><a href="#"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
            </ul>
        </div>

        <!-- Main Content -->
        <div class="main-content">
            <!-- Header -->
            <div class="header">
                <div class="welcome">
                    <h1>Welcome, Dr. Robert Smith!</h1>
                    <p>Computer Science Department - Professor</p>
                </div>
                <div class="user-actions">
                    <div class="notification">
                        <i class="fas fa-bell"></i>
                        <span class="notification-count">5</span>
                    </div>
                    <div class="user-profile">
                        <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="User Profile">
                        <span>Dr. Smith</span>
                    </div>
                </div>
            </div>

            <!-- Dashboard Overview -->
            <div class="content-section active" id="dashboard">
                <h2 class="section-title">Dashboard Overview</h2>
                <div class="dashboard-cards">
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Salary Status</h3>
                            <div class="card-icon">
                                <i class="fas fa-money-check"></i>
                            </div>
                        </div>
                        <p class="salary-amount" style="color: var(--success);">$6,850.00</p>
                        <p>Last Payment: Oct 5, 2023</p>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Teaching Load</h3>
                            <div class="card-icon">
                                <i class="fas fa-book"></i>
                            </div>
                        </div>
                        <p class="salary-amount" style="color: var(--primary);">3 Courses</p>
                        <p>12 Classes/Week</p>
                    </div>
                    
                    <div class="card">
                        <div class="card-header">
                            <h3 class="card-title">Students</h3>
                            <div class="card-icon">
                                <i class="fas fa-users"></i>
                            </div>
                        </div>
                        <p class="salary-amount" style="color: var(--secondary);">142 Students</p>
                        <p>4 Advisees</p>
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
                            <td>Oct 12, 2023</td>
                            <td>Department meeting on Friday at 3:00 PM</td>
                            <td><span class="status pending">Unread</span></td>
                        </tr>
                        <tr>
                            <td>Oct 10, 2023</td>
                            <td>Midterm grades due by October 20</td>
                            <td><span class="status paid">Read</span></td>
                        </tr>
                        <tr>
                            <td>Oct 5, 2023</td>
                            <td>Salary for September has been deposited</td>
                            <td><span class="status paid">Read</span></td>
                        </tr>
                        <tr>
                            <td>Oct 3, 2023</td>
                            <td>New classroom assignment for CS-301</td>
                            <td><span class="status paid">Read</span></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Profile Section -->
            <div class="content-section" id="profile">
                <h2 class="section-title">Teacher Profile</h2>
                <div class="profile-info">
                    <div class="profile-picture">
                        <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Teacher Photo">
                        <button class="btn"><i class="fas fa-edit"></i> Edit Photo</button>
                    </div>
                    <div class="profile-details">
                        <div class="detail-item">
                            <label>Employee ID</label>
                            <p>FAC2021008</p>
                        </div>
                        <div class="detail-item">
                            <label>Full Name</label>
                            <p>Dr. Robert Smith</p>
                        </div>
                        <div class="detail-item">
                            <label>Email</label>
                            <p>robert.smith@university.edu</p>
                        </div>
                        <div class="detail-item">
                            <label>Phone</label>
                            <p>+1 (555) 987-6543</p>
                        </div>
                        <div class="detail-item">
                            <label>Department</label>
                            <p>Computer Science</p>
                        </div>
                        <div class="detail-item">
                            <label>Position</label>
                            <p>Professor</p>
                        </div>
                        <div class="detail-item">
                            <label>Office</label>
                            <p>CS Building, Room 305</p>
                        </div>
                        <div class="detail-item">
                            <label>Office Hours</label>
                            <p>Mon/Wed 10:00 AM - 12:00 PM</p>
                        </div>
                    </div>
                </div>
                
                <div class="card" style="margin-top: 30px;">
                    <h3 class="card-title">Courses Teaching</h3>
                    <table class="table">
                        <tr>
                            <th>Course Code</th>
                            <th>Course Name</th>
                            <th>Schedule</th>
                            <th>Enrollment</th>
                        </tr>
                        <tr>
                            <td>CS-301</td>
                            <td>Data Structures and Algorithms</td>
                            <td>Mon/Wed/Fri 9:00 AM</td>
                            <td>48 Students</td>
                        </tr>
                        <tr>
                            <td>CS-305</td>
                            <td>Database Systems</td>
                            <td>Tue/Thu 11:00 AM</td>
                            <td>42 Students</td>
                        </tr>
                        <tr>
                            <td>CS-410</td>
                            <td>Artificial Intelligence</td>
                            <td>Mon/Wed 2:00 PM</td>
                            <td>36 Students</td>
                        </tr>
                        <tr>
                            <td>CS-499</td>
                            <td>Senior Project Guidance</td>
                            <td>By Appointment</td>
                            <td>16 Students</td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Salary Section -->
            <div class="content-section" id="salary">
                <h2 class="section-title">Salary Details</h2>
                <div class="salary-summary">
                    <div class="salary-card paid">
                        <h3>Last Payment</h3>
                        <p class="salary-amount">$6,850.00</p>
                        <p>Paid on: Oct 5, 2023</p>
                    </div>
                    <div class="salary-card">
                        <h3>Monthly Salary</h3>
                        <p class="salary-amount">$6,850.00</p>
                        <p>Base pay</p>
                    </div>
                    <div class="salary-card pending">
                        <h3>Next Payment</h3>
                        <p class="salary-amount">$6,850.00</p>
                        <p>Expected: Nov 5, 2023</p>
                    </div>
                </div>
                
                <div class="salary-history">
                    <h3>Payment History</h3>
                    <table class="table">
                        <tr>
                            <th>Date</th>
                            <th>Description</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                        <tr>
                            <td>Oct 5, 2023</td>
                            <td>Monthly Salary - September</td>
                            <td>$6,850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>Sep 5, 2023</td>
                            <td>Monthly Salary - August</td>
                            <td>$6,850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>Aug 5, 2023</td>
                            <td>Monthly Salary - July</td>
                            <td>$6,850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>Jul 5, 2023</td>
                            <td>Monthly Salary - June</td>
                            <td>$6,850.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                        <tr>
                            <td>Jun 5, 2023</td>
                            <td>Monthly Salary - May + Bonus</td>
                            <td>$7,350.00</td>
                            <td><span class="status paid">Paid</span></td>
                        </tr>
                    </table>
                </div>
                
                <div class="card" style="margin-top: 30px;">
                    <h3 class="card-title">Salary Breakdown</h3>
                    <table class="table">
                        <tr>
                            <th>Component</th>
                            <th>Amount</th>
                            <th>Percentage</th>
                        </tr>
                        <tr>
                            <td>Base Salary</td>
                            <td>$5,200.00</td>
                            <td>76%</td>
                        </tr>
                        <tr>
                            <td>Allowances</td>
                            <td>$1,200.00</td>
                            <td>17.5%</td>
                        </tr>
                        <tr>
                            <td>Research Stipend</td>
                            <td>$450.00</td>
                            <td>6.5%</td>
                        </tr>
                        <tr>
                            <td><strong>Total</strong></td>
                            <td><strong>$6,850.00</strong></td>
                            <td><strong>100%</strong></td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Upload Materials Section -->
            <div class="content-section" id="upload">
                <h2 class="section-title">Upload Study Materials</h2>
                
                <div class="upload-area">
                    <div class="upload-icon">
                        <i class="fas fa-cloud-upload-alt"></i>
                    </div>
                    <h3>Drag & Drop Files Here</h3>
                    <p>or</p>
                    <button class="btn"><i class="fas fa-folder-open"></i> Browse Files</button>
                    <p style="margin-top: 15px; font-size: 0.9rem;">Supported formats: PDF, DOC, PPT, XLS, ZIP (Max: 25MB)</p>
                </div>
                
                <div class="card">
                    <h3 class="card-title">Upload New Material</h3>
                    <form class="upload-form">
                        <div class="form-group">
                            <label for="title">Title</label>
                            <input type="text" id="title" placeholder="Enter material title">
                        </div>
                        <div class="form-group">
                            <label for="course">Course</label>
                            <select id="course">
                                <option value="">Select a course</option>
                                <option value="cs301">CS-301: Data Structures and Algorithms</option>
                                <option value="cs305">CS-305: Database Systems</option>
                                <option value="cs410">CS-410: Artificial Intelligence</option>
                                <option value="cs499">CS-499: Senior Project Guidance</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="type">Material Type</label>
                            <select id="type">
                                <option value="">Select type</option>
                                <option value="lecture">Lecture Notes</option>
                                <option value="assignment">Assignment</option>
                                <option value="slides">Presentation Slides</option>
                                <option value="reading">Reading Material</option>
                                <option value="other">Other</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="visibility">Visibility</label>
                            <select id="visibility">
                                <option value="public">All Students</option>
                                <option value="section">Specific Section</option>
                                <option value="private">Private</option>
                            </select>
                        </div>
                        <div class="form-group" style="grid-column: 1 / -1;">
                            <label for="description">Description</label>
                            <textarea id="description" placeholder="Brief description of the material"></textarea>
                        </div>
                    </form>
                    <button class="btn" style="margin-top: 20px;"><i class="fas fa-upload"></i> Upload Material</button>
                </div>
                
                <div class="card" style="margin-top: 30px;">
                    <h3 class="card-title">Recently Uploaded Materials</h3>
                    <table class="table">
                        <tr>
                            <th>Title</th>
                            <th>Course</th>
                            <th>Type</th>
                            <th>Upload Date</th>
                            <th>Downloads</th>
                            <th>Action</th>
                        </tr>
                        <tr>
                            <td>Lecture 5: Sorting Algorithms</td>
                            <td>CS-301</td>
                            <td>Lecture Notes</td>
                            <td>Oct 10, 2023</td>
                            <td>142</td>
                            <td>
                                <button class="btn" style="padding: 5px 10px; font-size: 0.8rem;"><i class="fas fa-edit"></i> Edit</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Assignment 3: SQL Queries</td>
                            <td>CS-305</td>
                            <td>Assignment</td>
                            <td>Oct 8, 2023</td>
                            <td>125</td>
                            <td>
                                <button class="btn" style="padding: 5px 10px; font-size: 0.8rem;"><i class="fas fa-edit"></i> Edit</button>
                            </td>
                        </tr>
                        <tr>
                            <td>AI Chapter 4: Search Algorithms</td>
                            <td>CS-410</td>
                            <td>Reading Material</td>
                            <td>Oct 5, 2023</td>
                            <td>98</td>
                            <td>
                                <button class="btn" style="padding: 5px 10px; font-size: 0.8rem;"><i class="fas fa-edit"></i> Edit</button>
                            </td>
                        </tr>
                        <tr>
                            <td>Project Guidelines 2023</td>
                            <td>CS-499</td>
                            <td>Document</td>
                            <td>Oct 1, 2023</td>
                            <td>36</td>
                            <td>
                                <button class="btn" style="padding: 5px 10px; font-size: 0.8rem;"><i class="fas fa-edit"></i> Edit</button>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>

            <!-- Other Sections (Placeholders) -->
            <div class="content-section" id="students">
                <h2 class="section-title">Student Management</h2>
                <div class="card">
                    <p>This section would contain student management features.</p>
                </div>
            </div>

            <div class="content-section" id="classes">
                <h2 class="section-title">Class Management</h2>
                <div class="card">
                    <p>This section would contain class management features.</p>
                </div>
            </div>

            <div class="content-section" id="settings">
                <h2 class="section-title">Settings</h2>
                <div class="card">
                    <p>This section would contain account settings.</p>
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
            
            // Handle file upload area
            const uploadArea = document.querySelector('.upload-area');
            uploadArea.addEventListener('click', function() {
                document.querySelector('input[type="file"]')?.click();
            });
            
            uploadArea.addEventListener('dragover', function(e) {
                e.preventDefault();
                this.style.borderColor = 'var(--accent)';
                this.style.backgroundColor = 'rgba(255, 64, 129, 0.1)';
            });
            
            uploadArea.addEventListener('dragleave', function() {
                this.style.borderColor = 'var(--secondary)';
                this.style.backgroundColor = 'rgba(121, 134, 203, 0.05)';
            });
            
            uploadArea.addEventListener('drop', function(e) {
                e.preventDefault();
                this.style.borderColor = 'var(--secondary)';
                this.style.backgroundColor = 'rgba(121, 134, 203, 0.05)';
                alert('Files dropped! In a real application, this would upload the files.');
            });
        });
    </script>
</body>
</html>