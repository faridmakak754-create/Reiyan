<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management</title>
<style>
    /* Add to your existing CSS */
    .action-form {
        display: flex;
        gap: 10px;
        margin-bottom: 20px;
    }
    
    .action-btn {
        padding: 10px 15px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        font-size: 16px;
    }
    
    .add-btn {
        background: #27ae60;
        color: white;
    }
    
    .view-btn {
        background: #3498db;
        color: white;
    }
    
    .student-form {
        background: white;
        border-radius: 8px;
        padding: 20px;
        margin-bottom: 20px;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }
    
    .form-row {
        display: flex;
        gap: 15px;
        margin-bottom: 15px;
    }
    
    .form-group {
        flex: 1;
    }
    
    .form-group label {
        display: block;
        margin-bottom: 5px;
        font-weight: 600;
        color: #2c3e50;
    }
</style>
</head>
<body>
    <%
        response.setHeader("Cache-control", "no-cache, no-store, must-revalidate");
        if(session.getAttribute("username") == null) {
            response.sendRedirect("index.jsp?error=2");
            return;
        }
    %>
    
    <div class="header">
        <h1>School Management System</h1>
        <div class="user-info">
            <span>Welcome, <%= session.getAttribute("username") %></span>
            <a href="LogoutServlet" class="logout-btn">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <h2>Student Management</h2>
        
        <div class="action-form">
            <button class="action-btn add-btn" onclick="showAddForm()">Add New Student</button>
            <a href="students.jsp?action=view" class="action-btn view-btn">View All Students</a>
        </div>
        
        <%
            String action = request.getParameter("action");
            if ("add".equals(action)) {
        %>
        <div class="student-form" id="addForm">
            <h3>Add New Student</h3>
            <form action="StudentServlet" method="post">
                <input type="hidden" name="action" value="add">
                <div class="form-row">
                    <div class="form-group">
                        <label for="studentId">Student ID</label>
                        <input type="text" id="studentId" name="studentId" required>
                    </div>
                    <div class="form-group">
                        <label for="name">Full Name</label>
                        <input type="text" id="name" name="name" required>
                    </div>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label for="class">Class</label>
                        <input type="text" id="class" name="class" required>
                    </div>
                    <div class="form-group">
                        <label for="contact">Contact Number</label>
                        <input type="text" id="contact" name="contact" required>
                    </div>
                </div>
                <button type="submit" class="action-btn add-btn">Add Student</button>
            </form>
        </div>
        <%
            }
        %>
        
        <%
            if ("view".equals(action)) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/reiyan", "root", "system");
                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM students ORDER BY student_id");
        %>
        <div class="card">
            <h3>All Students</h3>
            <table>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Class</th>
                    <th>Contact</th>
                    <th>Actions</th>
                </tr>
                <%
                    while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getString("student_id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("class") %></td>
                    <td><%= rs.getString("contact") %></td>
                    <td>
                        <a href="students.jsp?action=edit&id=<%= rs.getString("student_id") %>">Edit</a> | 
                        <a href="StudentServlet?action=delete&id=<%= rs.getString("student_id") %>" 
                           onclick="return confirm('Are you sure you want to delete this student?')">Delete</a>
                    </td>
                </tr>
                <%
                    }
                %>
            </table>
        </div>
        <%
                    con.close();
                } catch (Exception e) {
                    out.println("<div class='message error'>Error: " + e.getMessage() + "</div>");
                }
            }
        %>
        
        <div class="navigation">
            <a href="dashboard.jsp">Back to Dashboard</a>
        </div>
    </div>
    
    <script>
        function showAddForm() {
            window.location.href = 'students.jsp?action=add';
        }
    </script>
</body>
</html>