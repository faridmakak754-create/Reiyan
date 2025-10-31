<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Finance Management</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<style>
body { 
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
    background: #f5f7fa; 
    margin: 0; 
    padding: 20px; 
    color: #333;
}
.container {
    max-width: 1400px;
    margin: 0 auto;
}
.back-link {
    display: inline-block;
    margin-bottom: 20px;
    padding: 8px 15px;
    background: #6c757d;
    color: white;
    text-decoration: none;
    border-radius: 4px;
    font-weight: 500;
}
.back-link:hover {
    background: #5a6268;
}
h2, h3, h4 { 
    color: #2c3e50; 
    margin-top: 0;
}
h2 {
    border-bottom: 2px solid #3498db;
    padding-bottom: 10px;
    margin-bottom: 25px;
}

/* Summary Cards */
.summary-cards {
    display: flex;
    gap: 20px;
    margin-bottom: 30px;
    flex-wrap: wrap;
}
.summary-card {
    flex: 1;
    min-width: 250px;
    background: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    transition: transform 0.2s;
}
.summary-card:hover {
    transform: translateY(-2px);
}
.summary-card.income { border-left: 4px solid #28a745; }
.summary-card.expense { border-left: 4px solid #dc3545; }
.summary-card.balance { border-left: 4px solid #17a2b8; }
.summary-card.students { border-left: 4px solid #ffc107; }
.summary-card h4 {
    margin-top: 0;
    font-size: 16px;
    color: #6c757d;
}
.summary-card .amount {
    font-size: 24px;
    font-weight: bold;
}

/* Cards */
.card {
    background: white;
    border-radius: 8px;
    box-shadow: 0 4px 6px rgba(0,0,0,0.1);
    margin-bottom: 30px;
    overflow: hidden;
}
.card-header {
    background: #3498db;
    color: white;
    padding: 15px 20px;
    font-weight: 600;
    font-size: 18px;
    display: flex;
    justify-content: between;
    align-items: center;
}
.card-body {
    padding: 20px;
}

/* Forms */
.form-inline {
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
    margin-bottom: 20px;
    align-items: end;
}
.form-control {
    padding: 8px 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 14px;
}
.form-group {
    display: flex;
    flex-direction: column;
}
label {
    font-size: 14px;
    color: #555;
    margin-bottom: 5px;
    font-weight: 500;
}
.btn {
    padding: 8px 15px;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    font-weight: 500;
    transition: all 0.2s;
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    gap: 5px;
    font-size: 14px;
}
.btn-primary {
    background: #007bff;
    color: white;
}
.btn-primary:hover {
    background: #0069d9;
}
.btn-success {
    background: #28a745;
    color: white;
}
.btn-success:hover {
    background: #218838;
}
.btn-secondary {
    background: #6c757d;
    color: white;
}
.btn-secondary:hover {
    background: #5a6268;
}
.btn-warning {
    background: #ffc107;
    color: #212529;
}
.btn-warning:hover {
    background: #e0a800;
}
.btn-info {
    background: #17a2b8;
    color: white;
}
.btn-info:hover {
    background: #138496;
}
.btn-sm {
    padding: 5px 10px;
    font-size: 13px;
}

/* Tables */
.table-container {
    overflow-x: auto;
    margin: 20px 0;
}
.table-striped {
    width: 100%;
    border-collapse: collapse;
    min-width: 600px;
}
.table-striped th, .table-striped td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: left;
}
.table-striped th {
    background: #f8f9fa;
    font-weight: 600;
    position: sticky;
    top: 0;
}
.table-striped tr:nth-child(even) {
    background: #f8f9fa;
}
.table-striped tr:hover {
    background: #e9ecef;
}

/* Status Badges */
.status-badge {
    padding: 4px 10px;
    border-radius: 20px;
    font-size: 13px;
    font-weight: 500;
    display: inline-block;
}
.status-paid {
    background: #d4edda;
    color: #155724;
}
.status-unpaid {
    background: #f8d7da;
    color: #721c24;
}
.text-success { color: #28a745; }
.text-danger { color: #dc3545; }
.text-warning { color: #ffc107; }

/* Action Forms */
.action-form {
    display: flex;
    gap: 5px;
    flex-wrap: wrap;
}
.locked {
    color: #6c757d;
    font-style: italic;
}

/* Messages */
.msg {
    padding: 12px 15px;
    border-radius: 4px;
    margin-bottom: 20px;
    display: flex;
    align-items: center;
    gap: 10px;
}
.msg.success {
    background: #d4edda;
    color: #155724;
    border: 1px solid #c3e6cb;
}
.msg.error {
    background: #f8d7da;
    color: #721c24;
    border: 1px solid #f5c6cb;
}
.msg.warning {
    background: #fff3cd;
    color: #856404;
    border: 1px solid #ffeaa7;
}

/* Pagination */
.pagination {
    margin-top: 20px;
    display: flex;
    gap: 5px;
    flex-wrap: wrap;
}
.pagination a {
    padding: 8px 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    text-decoration: none;
    color: #007bff;
}
.pagination a.active {
    background: #007bff;
    color: white;
    border-color: #007bff;
}

/* Filters */
.filters {
    margin-bottom: 20px;
    padding: 15px;
    background: #f8f9fa;
    border-radius: 5px;
}
.filters .form-inline {
    align-items: end;
}

/* Chart Container */
.chart-container {
    height: 300px;
    margin: 20px 0;
}

/* Bulk Operations */
.bulk-section {
    background: #f8f9fa;
    padding: 15px;
    border-radius: 5px;
    margin: 15px 0;
}
.bulk-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 10px;
    margin: 10px 0;
}

/* Responsive */
@media (max-width: 768px) {
    .summary-cards {
        flex-direction: column;
    }
    .form-inline {
        flex-direction: column;
        align-items: stretch;
    }
    .action-form {
        flex-direction: column;
    }
    .bulk-grid {
        grid-template-columns: 1fr;
    }
}

/* Multi-select */
select[multiple] {
    min-height: 120px;
}

/* Export Section */
.export-actions {
    display: flex;
    gap: 10px;
    margin: 10px 0;
    flex-wrap: wrap;
}

/* Due Reminders */
.due-reminder {
    background: #fff3cd;
    border-left: 4px solid #ffc107;
    padding: 10px 15px;
    margin: 5px 0;
    border-radius: 4px;
}
</style>
</head>
<body>
<div class="container">
  <a href="Datafetch" class="back-link"><i class="fas fa-arrow-left"></i> Back to Main Dashboard</a>
  
  <h2><i class="fas fa-money-bill-wave"></i> Finance Management Dashboard</h2>

  <%
  Class.forName("com.mysql.cj.jdbc.Driver");
  Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reiyan", "root", "system");

  /* ===================== TOP SUMMARY ===================== */
  Statement stTop = con.createStatement();
  ResultSet rsTop = stTop.executeQuery(
      "SELECT " +
      "SUM(CASE WHEN type='Income' THEN amount ELSE 0 END) AS totalIncome, " +
      "SUM(CASE WHEN type='Expense' THEN amount ELSE 0 END) AS totalExpense, " +
      "(SELECT COUNT(DISTINCT student_id) FROM fees WHERE status='Unpaid' AND year=YEAR(CURRENT_DATE())) AS dueStudents " +
      "FROM transactions");
  if(rsTop.next()) {
      double incomeTop = rsTop.getDouble("totalIncome");
      double expenseTop = rsTop.getDouble("totalExpense");
      double balanceTop = incomeTop - expenseTop;
      int dueStudents = rsTop.getInt("dueStudents");
  %>
  <div class="summary-cards">
    <div class="summary-card income">
      <h4><i class="fas fa-money-bill-trend-up"></i> Total Income</h4>
      <div class="amount">₹ <%= String.format("%,.2f", incomeTop) %></div>
    </div>
    <div class="summary-card expense">
      <h4><i class="fas fa-money-bill-transfer"></i> Total Expense</h4>
      <div class="amount">₹ <%= String.format("%,.2f", expenseTop) %></div>
    </div>
    <div class="summary-card balance">
      <h4><i class="fas fa-wallet"></i> Balance</h4>
      <div class="amount">₹ <%= String.format("%,.2f", balanceTop) %></div>
    </div>
    <div class="summary-card students">
      <h4><i class="fas fa-exclamation-triangle"></i> Pending Fees</h4>
      <div class="amount <%= dueStudents > 0 ? "text-danger" : "text-success" %>"><%= dueStudents %> Students</div>
    </div>
  </div>
  <% } %>

  <%
  /* ===================== PARAMETER HANDLING ===================== */
  String studentId = request.getParameter("studentId");
  String editMonth = request.getParameter("editMonth");
  String editYear = request.getParameter("editYear");
  String newAmount = request.getParameter("newAmount");
  String payMonth = request.getParameter("payMonth");
  String payYear = request.getParameter("payYear");
  String paymentMode = request.getParameter("paymentMode");

  String teacherId = request.getParameter("teacherId");
  String teacherName = request.getParameter("teacherName");
  String salaryMonth = request.getParameter("salaryMonth");
  String salaryYear = request.getParameter("salaryYear");
  String salaryAmount = request.getParameter("salaryAmount");
  String salaryPaymentMode = request.getParameter("salaryPaymentMode");
  String editSalaryMonth = request.getParameter("editSalaryMonth");
  String editSalaryYear = request.getParameter("editSalaryYear");
  String newSalaryAmount = request.getParameter("newSalaryAmount");

  // Bulk operations
  String[] bulkMonths = request.getParameterValues("bulkMonths");
  String bulkPaymentMode = request.getParameter("bulkPaymentMode");
  String bulkStudentId = request.getParameter("bulkStudentId");

  /* ===================== BULK FEE PAYMENT ===================== */
  if(bulkMonths != null && bulkPaymentMode != null && bulkStudentId != null) {
      try {
          con.setAutoCommit(false);
          
          for(String month : bulkMonths) {
              // Update fee status
              PreparedStatement psPay = con.prepareStatement(
                  "UPDATE fees SET status='Paid', payment_mode=? WHERE student_id=? AND month=? AND year=YEAR(CURRENT_DATE())");
              psPay.setString(1, bulkPaymentMode);
              psPay.setString(2, bulkStudentId);
              psPay.setString(3, month);
              psPay.executeUpdate();

              // Get amount for transaction
              PreparedStatement psAmount = con.prepareStatement(
                  "SELECT amount FROM fees WHERE student_id=? AND month=? AND year=YEAR(CURRENT_DATE())");
              psAmount.setString(1, bulkStudentId);
              psAmount.setString(2, month);
              ResultSet rsAmount = psAmount.executeQuery();
              
              if(rsAmount.next()) {
                  double amount = rsAmount.getDouble("amount");
                  
                  // Create transaction record
                  PreparedStatement psTxn = con.prepareStatement(
                      "INSERT INTO transactions(type, student_id, description, amount, created_at, payment_mode) VALUES ('Income', ?, ?, ?, NOW(), ?)");
                  psTxn.setString(1, bulkStudentId);
                  psTxn.setString(2, "Bulk Fee Payment - " + month + " " + java.util.Calendar.getInstance().get(java.util.Calendar.YEAR));
                  psTxn.setDouble(3, amount);
                  psTxn.setString(4, bulkPaymentMode);
                  psTxn.executeUpdate();
              }
          }
          
          con.commit();
          out.println("<div class='msg success'><i class='fas fa-check-circle'></i> Successfully processed bulk payment for " + bulkMonths.length + " months.</div>");
      } catch(Exception e) {
          con.rollback();
          out.println("<div class='msg error'><i class='fas fa-exclamation-circle'></i> Error processing bulk payment: " + e.getMessage() + "</div>");
      } finally {
          con.setAutoCommit(true);
      }
  }

  /* ===================== TEACHER SALARY UPDATE ===================== */
  if(teacherId != null && editSalaryMonth != null && editSalaryYear != null && newSalaryAmount != null) {
      PreparedStatement psOld = con.prepareStatement(
          "SELECT amount, status FROM salaries WHERE id=? AND month=? AND year=?");
      psOld.setString(1, teacherId);
      psOld.setString(2, editSalaryMonth);
      psOld.setInt(3, Integer.parseInt(editSalaryYear));
      ResultSet rsOld = psOld.executeQuery();

      if(rsOld.next()) {
          if("Unpaid".equalsIgnoreCase(rsOld.getString("status"))) {
              PreparedStatement ps3 = con.prepareStatement(
                  "UPDATE salaries SET amount=? WHERE id=? AND month=? AND year=?");
              ps3.setBigDecimal(1, new java.math.BigDecimal(newSalaryAmount));
              ps3.setString(2, teacherId);
              ps3.setString(3, editSalaryMonth);
              ps3.setInt(4, Integer.parseInt(editSalaryYear));
              ps3.executeUpdate();
              out.println("<div class='msg success'><i class='fas fa-check-circle'></i> Updated salary for " + editSalaryMonth + " " + editSalaryYear + ".</div>");
          } else {
              out.println("<div class='msg error'><i class='fas fa-exclamation-circle'></i> Cannot edit Paid salary.</div>");
          }
      }
  }

  // ===== Mark Salary as Paid =====
  if(teacherId != null && salaryMonth != null && salaryYear != null && salaryAmount != null && salaryPaymentMode != null) {
      PreparedStatement psPay = con.prepareStatement(
          "UPDATE salaries SET amount=?, status='Paid', payment_mode=? WHERE id=? AND month=? AND year=?");
      psPay.setBigDecimal(1, new java.math.BigDecimal(salaryAmount));
      psPay.setString(2, salaryPaymentMode);
      psPay.setString(3, teacherId);
      psPay.setString(4, salaryMonth);
      psPay.setInt(5, Integer.parseInt(salaryYear));
      psPay.executeUpdate();

      PreparedStatement psTxn = con.prepareStatement(
          "INSERT INTO transactions(type, ref_id, description, amount, created_at, payment_mode) VALUES ('Expense', ?, ?, ?, NOW(), ?)");
      psTxn.setString(1, teacherId);
      psTxn.setString(2, "Salary Payment " + salaryMonth + " " + salaryYear);
      psTxn.setBigDecimal(3, new java.math.BigDecimal(salaryAmount));
      psTxn.setString(4, salaryPaymentMode);
      psTxn.executeUpdate();

      out.println("<div class='msg success'><i class='fas fa-check-circle'></i> Salary Paid for " + salaryMonth + " " + salaryYear + " via " + salaryPaymentMode + ".</div>");
  }

  /* ===================== STUDENT FEES UPDATE ===================== */
  if(studentId != null && editMonth != null && editYear != null && newAmount != null) {
      PreparedStatement psOld = con.prepareStatement(
          "SELECT amount, status FROM fees WHERE student_id=? AND month=? AND year=?");
      psOld.setString(1, studentId);
      psOld.setString(2, editMonth);
      psOld.setInt(3, Integer.parseInt(editYear));
      ResultSet rsOld = psOld.executeQuery();

      if(rsOld.next()) {
          if("Unpaid".equalsIgnoreCase(rsOld.getString("status"))) {
              PreparedStatement ps3 = con.prepareStatement(
                  "UPDATE fees SET amount=? WHERE student_id=? AND month=? AND year=?");
              ps3.setBigDecimal(1, new java.math.BigDecimal(newAmount));
              ps3.setString(2, studentId);
              ps3.setString(3, editMonth);
              ps3.setInt(4, Integer.parseInt(editYear));
              ps3.executeUpdate();
              out.println("<div class='msg success'><i class='fas fa-check-circle'></i> Updated amount for " + editMonth + " " + editYear + ".</div>");
          } else {
              out.println("<div class='msg error'><i class='fas fa-exclamation-circle'></i> Cannot edit Paid fee.</div>");
          }
      }
  }

  // ===== Mark Fee as Paid =====
  if(studentId != null && payMonth != null && payYear != null && paymentMode != null) {
      PreparedStatement psPay = con.prepareStatement(
          "UPDATE fees SET status='Paid', payment_mode=? WHERE student_id=? AND month=? AND year=?");
      psPay.setString(1, paymentMode);
      psPay.setString(2, studentId);
      psPay.setString(3, payMonth);
      psPay.setInt(4, Integer.parseInt(payYear));
      psPay.executeUpdate();

      PreparedStatement psTxn = con.prepareStatement(
          "INSERT INTO transactions(type, student_id, description, amount, created_at, payment_mode) " +
          "SELECT 'Income', student_id, CONCAT('Fee Payment ', month, ' ', year), amount, NOW(), ? " +
          "FROM fees WHERE student_id=? AND month=? AND year=?");
      psTxn.setString(1, paymentMode);
      psTxn.setString(2, studentId);
      psTxn.setString(3, payMonth);
      psTxn.setInt(4, Integer.parseInt(payYear));
      psTxn.executeUpdate();

      out.println("<div class='msg success'><i class='fas fa-check-circle'></i> Fee Paid for " + payMonth + " " + payYear + " via " + paymentMode + ".</div>");
  }
  %>

  <!-- ===================== FINANCIAL CHARTS ===================== -->
  <div class="card">
    <div class="card-header">
        <i class="fas fa-chart-bar"></i> Financial Overview
    </div>
    <div class="card-body">
        <div class="chart-container">
            <canvas id="financeChart"></canvas>
        </div>
    </div>
  </div>

  <!-- ===================== STUDENT FEES SECTION ===================== -->
  <div class="card">
    <div class="card-header">
        <i class="fas fa-user-graduate"></i> Student Fees Management
    </div>
    <div class="card-body">
        <form method="get" class="form-inline">
            <div class="form-group">
                <label>Student ID</label>
                <input type="text" name="studentId" placeholder="Enter Student ID" required class="form-control" 
                       value="<%= studentId != null ? studentId : "" %>">
            </div>
            <div class="form-group">
                <input type="submit" value="Search" class="btn btn-primary">
            </div>
        </form>

        <%
        if(studentId != null && !studentId.trim().isEmpty()) {
            // Get student name from students table
            String studentName = "";
            PreparedStatement psName = con.prepareStatement("SELECT name, course FROM students WHERE student_id = ?");
            psName.setString(1, studentId);
            ResultSet rsName = psName.executeQuery();
            if(rsName.next()) {
                studentName = rsName.getString("name");
                String course = rsName.getString("course");
            
        %>
        <div style="margin: 15px 0; padding: 15px; background: #e8f4fd; border-radius: 5px;">
            <h3><%= studentName %> (ID: <%= studentId %>)</h3>
            <p><strong>Course:</strong> <%= course != null ? course : "Not specified" %></p>
        </div>
        
        <!-- Bulk Operations -->
        <div class="bulk-section">
            <h4><i class="fas fa-layer-group"></i> Bulk Fee Payment</h4>
            <form method="post" class="form-inline">
                <input type="hidden" name="bulkStudentId" value="<%= studentId %>">
                <div class="form-group">
                    <label>Select Months</label>
                    <select name="bulkMonths" multiple class="form-control" style="min-height: 120px; min-width: 150px;">
                        <%
                        String[] months = {"January", "February", "March", "April", "May", "June", 
                                         "July", "August", "September", "October", "November", "December"};
                        for(String month : months) {
                        %>
                        <option value="<%= month %>"><%= month %></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>Payment Mode</label>
                    <select name="bulkPaymentMode" class="form-control" required>
                        <option value="">Select Mode</option>
                        <option value="Cash">Cash</option>
                        <option value="Bank Transfer">Bank Transfer</option>
                        <option value="UPI">UPI</option>
                        <option value="Card">Card</option>
                    </select>
                </div>
                <div class="form-group">
                    <input type="submit" value="Pay Selected Months" class="btn btn-success">
                </div>
            </form>
        </div>
        
        <%
            PreparedStatement ps = con.prepareStatement(
                "SELECT id, month, year, amount, status, payment_mode FROM fees WHERE student_id=? " +
                "ORDER BY year, FIELD(month,'January','February','March','April','May','June','July','August','September','October','November','December')");
            ps.setString(1, studentId);
            ResultSet rs = ps.executeQuery();
        %>
        <div class="table-container">
            <table class="table-striped">
                <thead>
                    <tr>
                        <th>Month</th>
                        <th>Year</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Payment Mode</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                boolean hasRecords = false;
                while(rs.next()) {
                    hasRecords = true;
                    String st = rs.getString("status");
                    String payMode = rs.getString("payment_mode");
                %>
                <tr>
                    <td><%= rs.getString("month") %></td>
                    <td><%= rs.getInt("year") %></td>
                    <td>₹ <%= String.format("%,.2f", rs.getDouble("amount")) %></td>
                    <td><span class="status-badge <%= "Paid".equalsIgnoreCase(st) ? "status-paid" : "status-unpaid" %>"><%= st %></span></td>
                    <td><%= payMode != null ? payMode : "N/A" %></td>
                    <td>
                    <% if("Unpaid".equalsIgnoreCase(st)) { %>
                        <div class="action-form">
                            <form method="get">
                                <input type="hidden" name="studentId" value="<%= studentId %>">
                                <input type="hidden" name="editMonth" value="<%= rs.getString("month") %>">
                                <input type="hidden" name="editYear" value="<%= rs.getInt("year") %>">
                                <input type="number" step="0.01" name="newAmount" value="<%= rs.getDouble("amount") %>" class="form-control" style="width: 100px;">
                                <input type="submit" value="Update" class="btn btn-sm btn-primary">
                            </form>
                            <form method="get">
                                <input type="hidden" name="studentId" value="<%= studentId %>">
                                <input type="hidden" name="payMonth" value="<%= rs.getString("month") %>">
                                <input type="hidden" name="payYear" value="<%= rs.getInt("year") %>">
                                <select name="paymentMode" class="form-control" required style="width: 120px;">
                                    <option value="">Select Mode</option>
                                    <option value="Cash">Cash</option>
                                    <option value="Bank Transfer">Bank Transfer</option>
                                    <option value="UPI">UPI</option>
                                    <option value="Card">Card</option>
                                </select>
                                <input type="submit" value="Pay Now" class="btn btn-sm btn-success">
                            </form>
                        </div>
                    <% } else { %>
                        <form action="receipt" method="get" target="_blank">
                            <input type="hidden" name="txnId" value="<%= rs.getInt("id") %>">
                            <input type="hidden" name="type" value="fee">
                            <input type="submit" value="View Receipt" class="btn btn-sm btn-info">
                        </form>
                    <% } %>
                    </td>
                </tr>
                <% } 
                if (!hasRecords) {
                    out.println("<tr><td colspan='6' style='text-align: center;'>No fee records found for this student.</td></tr>");
                }
                %>
                </tbody>
            </table>
        </div>
        <%
            } else {
                out.println("<div class='msg error'><i class='fas fa-exclamation-circle'></i> Student with ID " + studentId + " not found.</div>");
            }
        } 
        %>
    </div>
  </div>

  <!-- ===================== DUE REMINDERS SECTION ===================== -->
  <div class="card">
    <div class="card-header">
        <i class="fas fa-bell"></i> Due Reminders
    </div>
    <div class="card-body">
        <%
        // Students with due fees
        PreparedStatement psDue = con.prepareStatement(
            "SELECT s.student_id, s.name, s.course, f.month, f.year, f.amount " +
            "FROM fees f JOIN students s ON f.student_id = s.student_id " +
            "WHERE f.status = 'Unpaid' AND f.year = YEAR(CURRENT_DATE()) " +
            "ORDER BY f.year, FIELD(f.month,'January','February','March','April','May','June','July','August','September','October','November','December') " +
            "LIMIT 15");
        ResultSet rsDue = psDue.executeQuery();
        
        int dueCount = 0;
        while(rsDue.next()) {
            dueCount++;
            if(dueCount == 1) {
        %>
        <h4>Pending Fee Payments</h4>
        <div class="table-container">
            <table class="table-striped">
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Course</th>
                        <th>Due For</th>
                        <th>Amount</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
        <% } %>
                <tr>
                    <td><%= rsDue.getString("student_id") %></td>
                    <td><%= rsDue.getString("name") %></td>
                    <td><%= rsDue.getString("course") %></td>
                    <td><%= rsDue.getString("month") %> <%= rsDue.getInt("year") %></td>
                    <td class="text-danger">₹ <%= String.format("%,.2f", rsDue.getDouble("amount")) %></td>
                    <td>
                        <a href="?studentId=<%= rsDue.getString("student_id") %>" class="btn btn-sm btn-primary">View Details</a>
                    </td>
                </tr>
        <% } 
        if(dueCount > 0) {
        %>
                </tbody>
            </table>
        </div>
        <% } else { %>
            <div class="msg success">
                <i class="fas fa-check-circle"></i> No pending fee payments found for current year.
            </div>
        <% } %>
    </div>
  </div>

  <!-- ===================== TEACHER SALARY SECTION ===================== -->
  <div class="card">
    <div class="card-header">
        <i class="fas fa-chalkboard-teacher"></i> Teacher Salary Management
    </div>
    <div class="card-body">
        <form method="get" class="form-inline">
            <div class="form-group">
                <label>Teacher ID</label>
                <input type="text" name="teacherId" placeholder="Enter Teacher ID" required class="form-control"
                       value="<%= teacherId != null ? teacherId : "" %>">
            </div>
            <div class="form-group">
                <input type="submit" value="Search Salary" class="btn btn-primary">
            </div>
        </form>

        <%
        if(teacherId != null && !teacherId.trim().isEmpty()) {
            // Get teacher name from teachers table
            String actualTeacherName = "";
            PreparedStatement psName = con.prepareStatement("SELECT name, designation FROM teachers WHERE id = ?");
            psName.setString(1, teacherId);
            ResultSet rsName = psName.executeQuery();
            if(rsName.next()) {
                actualTeacherName = rsName.getString("name");
                String designation = rsName.getString("designation");
        %>
        <div style="margin: 15px 0; padding: 15px; background: #e8f4fd; border-radius: 5px;">
            <h3><%= actualTeacherName %> (ID: <%= teacherId %>)</h3>
            <p><strong>Designation:</strong> <%= designation != null ? designation : "Not specified" %></p>
        </div>
        
        <%
                int currentYear = java.util.Calendar.getInstance().get(java.util.Calendar.YEAR);

                PreparedStatement psCheck = con.prepareStatement(
                    "SELECT COUNT(*) FROM salaries WHERE id=? AND year=?");
                psCheck.setString(1, teacherId);
                psCheck.setInt(2, currentYear);
                ResultSet rsCheck = psCheck.executeQuery();
                if(rsCheck.next() && rsCheck.getInt(1) == 0) {
                    String[] months = {"January","February","March","April","May","June",
                                     "July","August","September","October","November","December"};
                    for(String m : months) {
                        PreparedStatement psInsert = con.prepareStatement(
                            "INSERT INTO salaries(id, name, month, year, amount, status) VALUES (?,?,?,?,?,?)");
                        psInsert.setString(1, teacherId);
                        psInsert.setString(2, actualTeacherName);
                        psInsert.setString(3, m);
                        psInsert.setInt(4, currentYear);
                        psInsert.setDouble(5, 6000.00);
                        psInsert.setString(6, "Unpaid");
                        psInsert.executeUpdate();
                    }
                }

                PreparedStatement ps = con.prepareStatement(
                    "SELECT id, month, year, amount, status, payment_mode FROM salaries WHERE id=? AND year=? " +
                    "ORDER BY FIELD(month,'January','February','March','April','May','June','July','August','September','October','November','December')");
                ps.setString(1, teacherId);
                ps.setInt(2, currentYear);
                ResultSet rs = ps.executeQuery();
        %>
        <div class="table-container">
            <table class="table-striped">
                <thead>
                    <tr>
                        <th>Month</th>
                        <th>Year</th>
                        <th>Amount</th>
                        <th>Status</th>
                        <th>Payment Mode</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                <%
                boolean hasRecords = false;
                while(rs.next()) {
                    hasRecords = true;
                    String st = rs.getString("status");
                    String payMode = rs.getString("payment_mode");
                %>
                <tr>
                    <td><%= rs.getString("month") %></td>
                    <td><%= rs.getInt("year") %></td>
                    <td>₹ <%= String.format("%,.2f", rs.getDouble("amount")) %></td>
                    <td><span class="status-badge <%= "Paid".equalsIgnoreCase(st) ? "status-paid" : "status-unpaid" %>"><%= st %></span></td>
                    <td><%= payMode != null ? payMode : "N/A" %></td>
                    <td>
                    <% if("Unpaid".equalsIgnoreCase(st)) { %>
                        <div class="action-form">
                            <form method="get">
                                <input type="hidden" name="teacherId" value="<%= teacherId %>">
                                <input type="hidden" name="editSalaryMonth" value="<%= rs.getString("month") %>">
                                <input type="hidden" name="editSalaryYear" value="<%= rs.getInt("year") %>">
                                <input type="number" step="0.01" name="newSalaryAmount" value="<%= rs.getDouble("amount") %>" class="form-control" style="width: 100px;">
                                <input type="submit" value="Update" class="btn btn-sm btn-primary">
                            </form>
                            <form method="get">
                                <input type="hidden" name="teacherId" value="<%= teacherId %>">
                                <input type="hidden" name="salaryMonth" value="<%= rs.getString("month") %>">
                                <input type="hidden" name="salaryYear" value="<%= rs.getInt("year") %>">
                                <input type="hidden" name="salaryAmount" value="<%= rs.getDouble("amount") %>">
                                <select name="salaryPaymentMode" class="form-control" required style="width: 120px;">
                                    <option value="">Select Mode</option>
                                    <option value="Cash">Cash</option>
                                    <option value="Bank Transfer">Bank Transfer</option>
                                    <option value="UPI">UPI</option>
                                    <option value="Card">Card</option>
                                </select>
                                <input type="submit" value="Pay Now" class="btn btn-sm btn-success">
                            </form>
                        </div>
                    <% } else { %>
                        <form action="receipt" method="get" target="_blank">
                            <input type="hidden" name="txnId" value="<%= rs.getString("id") %>">
                            <input type="hidden" name="type" value="salary">
                            <input type="submit" value="View Receipt" class="btn btn-sm btn-info">
                        </form>
                    <% } %>
                    </td>
                </tr>
                <% } 
                if (!hasRecords) {
                    out.println("<tr><td colspan='6' style='text-align: center;'>No salary records found for this teacher.</td></tr>");
                }
                %>
                </tbody>
            </table>
        </div>
        <%
            } else {
                out.println("<div class='msg error'><i class='fas fa-exclamation-circle'></i> Teacher with ID " + teacherId + " not found.</div>");
            }
        } 
        %>
    </div>
  </div>

  <!-- ===================== FINANCIAL REPORTS SECTION ===================== -->
  <div class="card">
    <div class="card-header">
        <i class="fas fa-chart-pie"></i> Financial Reports & Export
    </div>
    <div class="card-body">
        <div class="export-actions">
            <form method="get" action="FinancialReport" target="_blank" class="form-inline">
                <div class="form-group">
                    <label>Report Type</label>
                    <select name="reportType" class="form-control" required>
                        <option value="income_statement">Income Statement</option>
                        <option value="cash_flow">Cash Flow Statement</option>
                        <option value="fee_collection">Fee Collection Report</option>
                        <option value="salary_payments">Salary Payments Report</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>From Date</label>
                    <input type="month" name="fromDate" class="form-control" required 
                           value="<%= new java.text.SimpleDateFormat("yyyy-MM").format(new java.util.Date()) %>">
                </div>
                <div class="form-group">
                    <label>To Date</label>
                    <input type="month" name="toDate" class="form-control" required
                           value="<%= new java.text.SimpleDateFormat("yyyy-MM").format(new java.util.Date()) %>">
                </div>
                <div class="form-group">
                    <label>Format</label>
                    <select name="format" class="form-control">
                        <option value="pdf">PDF</option>
                        <option value="excel">Excel</option>
                    </select>
                </div>
                <div class="form-group">
                    <input type="submit" value="Generate Report" class="btn btn-primary">
                </div>
            </form>
        </div>

        <!-- Quick Export Buttons -->
        <div style="margin-top: 15px;">
            <h4>Quick Export</h4>
            <div class="form-inline">
                <form method="get" action="ExportData" target="_blank">
                    <input type="hidden" name="exportType" value="transactions">
                    <input type="hidden" name="format" value="excel">
                    <button type="submit" class="btn btn-success">
                        <i class="fas fa-file-excel"></i> Export Transactions
                    </button>
                </form>
                <form method="get" action="ExportData" target="_blank">
                    <input type="hidden" name="exportType" value="fees">
                    <input type="hidden" name="format" value="excel">
                    <button type="submit" class="btn btn-warning">
                        <i class="fas fa-file-excel"></i> Export Fees Data
                    </button>
                </form>
                <form method="get" action="ExportData" target="_blank">
                    <input type="hidden" name="exportType" value="salaries">
                    <input type="hidden" name="format" value="excel">
                    <button type="submit" class="btn btn-info">
                        <i class="fas fa-file-excel"></i> Export Salaries Data
                    </button>
                </form>
            </div>
        </div>

        <!-- Current Month Stats -->
        <%
        // Current month stats
        Statement stCurrent = con.createStatement();
        ResultSet rsCurrent = stCurrent.executeQuery(
            "SELECT " +
            "SUM(CASE WHEN type='Income' THEN amount ELSE 0 END) AS currentIncome, " +
            "SUM(CASE WHEN type='Expense' THEN amount ELSE 0 END) AS currentExpense, " +
            "COUNT(CASE WHEN type='Income' THEN 1 END) AS incomeCount, " +
            "COUNT(CASE WHEN type='Expense' THEN 1 END) AS expenseCount " +
            "FROM transactions WHERE MONTH(created_at) = MONTH(CURRENT_DATE()) AND YEAR(created_at) = YEAR(CURRENT_DATE())");
        if(rsCurrent.next()) {
            double currIncome = rsCurrent.getDouble("currentIncome");
            double currExpense = rsCurrent.getDouble("currentExpense");
            int incomeCount = rsCurrent.getInt("incomeCount");
            int expenseCount = rsCurrent.getInt("expenseCount");
        %>
        <div style="margin-top: 20px; padding: 15px; background: #f8f9fa; border-radius: 5px;">
            <h4>Current Month Overview (<%= new java.text.SimpleDateFormat("MMMM yyyy").format(new java.util.Date()) %>)</h4>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px; margin-top: 10px;">
                <div>
                    <strong>Income:</strong> 
                    <span class="text-success">₹ <%= String.format("%,.2f", currIncome) %></span>
                    <br><small><%= incomeCount %> transactions</small>
                </div>
                <div>
                    <strong>Expense:</strong> 
                    <span class="text-danger">₹ <%= String.format("%,.2f", currExpense) %></span>
                    <br><small><%= expenseCount %> transactions</small>
                </div>
                <div>
                    <strong>Balance:</strong> 
                    <span class="<%= (currIncome - currExpense) >= 0 ? "text-success" : "text-danger" %>">
                        ₹ <%= String.format("%,.2f", currIncome - currExpense) %>
                    </span>
                </div>
                <div>
                    <strong>Savings Rate:</strong> 
                    <span class="<%= (currIncome > 0 && ((currIncome - currExpense) / currIncome) >= 0.2 ? "text-success" : "text-warning") %>">
                        <%= currIncome > 0 ? String.format("%.1f%%", ((currIncome - currExpense) / currIncome) * 100) : "0%" %>
                    </span>
                </div>
            </div>
        </div>
        <% } %>
    </div>
  </div>

  <!-- ===================== TRANSACTION HISTORY ===================== -->
  <div class="card">
    <div class="card-header">
      <i class="fas fa-receipt"></i> Transaction History
    </div>
    <div class="card-body">
      <div class="filters">
        <form method="get" class="form-inline">
          <div class="form-group">
            <label>Type</label>
            <select name="txnType" class="form-control">
                <option value="" <%= (request.getParameter("txnType")==null || request.getParameter("txnType").isEmpty()) ? "selected" : "" %>>All Types</option>
                <option value="Income" <%= "Income".equals(request.getParameter("txnType")) ? "selected" : "" %>>Income</option>
                <option value="Expense" <%= "Expense".equals(request.getParameter("txnType")) ? "selected" : "" %>>Expense</option>
            </select>
          </div>
          <div class="form-group">
            <label>Reference ID</label>
            <input type="text" name="txnRef" placeholder="Reference ID" value="<%= request.getParameter("txnRef")!=null ? request.getParameter("txnRef") : "" %>" class="form-control">
          </div>
          <div class="form-group">
            <label>Description</label>
            <input type="text" name="txnDesc" placeholder="Description" value="<%= request.getParameter("txnDesc")!=null ? request.getParameter("txnDesc") : "" %>" class="form-control">
          </div>
          <div class="form-group">
            <label>Payment Mode</label>
            <select name="paymentModeFilter" class="form-control">
                <option value="">All Modes</option>
                <option value="Cash" <%= "Cash".equals(request.getParameter("paymentModeFilter")) ? "selected" : "" %>>Cash</option>
                <option value="Bank Transfer" <%= "Bank Transfer".equals(request.getParameter("paymentModeFilter")) ? "selected" : "" %>>Bank Transfer</option>
                <option value="UPI" <%= "UPI".equals(request.getParameter("paymentModeFilter")) ? "selected" : "" %>>UPI</option>
                <option value="Card" <%= "Card".equals(request.getParameter("paymentModeFilter")) ? "selected" : "" %>>Card</option>
            </select>
          </div>
          <div class="form-group">
            <label>From Date</label>
            <input type="date" name="dateFrom" value="<%= request.getParameter("dateFrom")!=null ? request.getParameter("dateFrom") : "" %>" class="form-control">
          </div>
          <div class="form-group">
            <label>To Date</label>
            <input type="date" name="dateTo" value="<%= request.getParameter("dateTo")!=null ? request.getParameter("dateTo") : "" %>" class="form-control">
          </div>
          <div class="form-group">
            <input type="submit" value="Search" class="btn btn-primary">
            <input type="button" value="Reset" onclick="window.location.href='<%= request.getRequestURI() %>'" class="btn btn-secondary">
          </div>
        </form>
      </div>

      <%
      /* ===================== FILTER + PAGINATION ===================== */
      String txnType = request.getParameter("txnType");
      String txnRef = request.getParameter("txnRef");
      String txnDesc = request.getParameter("txnDesc");
      String paymentModeFilter = request.getParameter("paymentModeFilter");
      String dateFrom = request.getParameter("dateFrom");
      String dateTo = request.getParameter("dateTo");

      String where = " WHERE 1=1 ";
      if(txnType != null && !txnType.isEmpty()) where += " AND type='" + txnType + "'";
      if(txnRef != null && !txnRef.isEmpty()) where += " AND ref_id LIKE '%" + txnRef + "%'";
      if(txnDesc != null && !txnDesc.isEmpty()) where += " AND description LIKE '%" + txnDesc + "%'";
      if(paymentModeFilter != null && !paymentModeFilter.isEmpty()) where += " AND payment_mode='" + paymentModeFilter + "'";
      if(dateFrom != null && !dateFrom.isEmpty()) where += " AND DATE(created_at) >= '" + dateFrom + "'";
      if(dateTo != null && !dateTo.isEmpty()) where += " AND DATE(created_at) <= '" + dateTo + "'";

      int recordsPerPage = 10;
      int pageNum = 1;
      if(request.getParameter("page") != null) {
          try { pageNum = Integer.parseInt(request.getParameter("page")); } catch(Exception e) { pageNum = 1; }
      }
      int start = (pageNum - 1) * recordsPerPage;

      // Count total
      Statement stCount = con.createStatement();
      ResultSet rsCount = stCount.executeQuery("SELECT COUNT(*) FROM transactions " + where);
      int totalRecords = 0;
      if(rsCount.next()) totalRecords = rsCount.getInt(1);
      int totalPages = (int)Math.ceil(totalRecords / (double)recordsPerPage);

      // Fetch paginated records
      Statement st = con.createStatement();
      ResultSet rsTxn = st.executeQuery(
          "SELECT * FROM transactions " + where + " ORDER BY created_at DESC LIMIT " + start + "," + recordsPerPage);
      %>
      
      <div class="export-actions">
        <form method="get" action="ExportData" target="_blank">
            <input type="hidden" name="exportType" value="filtered_transactions">
            <input type="hidden" name="filters" value="<%= java.net.URLEncoder.encode(where) %>">
            <input type="hidden" name="format" value="excel">
            <button type="submit" class="btn btn-success btn-sm">
                <i class="fas fa-download"></i> Export Filtered Data
            </button>
        </form>
      </div>

      <div class="table-container">
        <table class="table-striped">
          <thead>
            <tr>
              <th>ID</th>
              <th>Type</th>
              <th>Ref ID</th>
              <th>Name</th>
              <th>Description</th>
              <th>Amount</th>
              <th>Payment Mode</th>
              <th>Date</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
          <% 
          while(rsTxn.next()) { 
              String refId = rsTxn.getString("ref_id");
              String name = "";
              
              // Get name based on transaction type
              if("Income".equals(rsTxn.getString("type"))) {
                  // For income (student fees), get student name
                  PreparedStatement psName = con.prepareStatement("SELECT name FROM students WHERE student_id = ?");
                  psName.setString(1, refId);
                  ResultSet rsName = psName.executeQuery();
                  if(rsName.next()) {
                      name = rsName.getString("name");
                  }
              } else if("Expense".equals(rsTxn.getString("type"))) {
                  // For expense (teacher salary), get teacher name
                  PreparedStatement psName = con.prepareStatement("SELECT name FROM teachers WHERE id = ?");
                  psName.setString(1, refId);
                  ResultSet rsName = psName.executeQuery();
                  if(rsName.next()) {
                      name = rsName.getString("name");
                  }
              }
          %>
          <tr>
              <td><%= rsTxn.getInt("id") %></td>
              <td><span class="<%= "Income".equals(rsTxn.getString("type")) ? "text-success" : "text-danger" %>">
                  <i class="fas fa-<%= "Income".equals(rsTxn.getString("type")) ? "arrow-down" : "arrow-up" %>"></i>
                  <%= rsTxn.getString("type") %>
              </span></td>
              <td><%= refId %></td>
              <td><%= name %></td>
              <td><%= rsTxn.getString("description") %></td>
              <td>₹ <%= String.format("%,.2f", rsTxn.getDouble("amount")) %></td>
              <td><%= rsTxn.getString("payment_mode") != null ? rsTxn.getString("payment_mode") : "N/A" %></td>
              <td><%= new java.text.SimpleDateFormat("dd MMM yyyy HH:mm").format(rsTxn.getTimestamp("created_at")) %></td>
              <td>
                <form action="receipt" method="get" target="_blank">
                    <input type="hidden" name="txnId" value="<%= rsTxn.getInt("id") %>">
                    <input type="hidden" name="type" value="<%= "Income".equals(rsTxn.getString("type")) ? "fee" : "salary" %>">
                    <input type="submit" value="Receipt" class="btn btn-sm btn-info">
                </form>
              </td>
          </tr>
          <% } %>
          </tbody>
        </table>
      </div>

      <div class="pagination">
      <%
      for(int i=1; i<=totalPages; i++) {
          String q = request.getQueryString();
          String pageLink = "?" + (q==null ? "" : q.replaceAll("(&|\\?)?page=\\d+", "")) + "&page=" + i;
          if(q != null && !q.contains("page=")) {
              pageLink = "?" + q + "&page=" + i;
          }
      %>
          <a href="<%= pageLink %>" class="<%= (i==pageNum) ? "active" : "" %>"><%= i %></a>
      <% } %>
      </div>
    </div>
  </div>

  <!-- ===================== MONTHLY SUMMARY ===================== -->
  <div class="card">
    <div class="card-header">
      <i class="fas fa-chart-line"></i> Monthly Summary
    </div>
    <div class="card-body">
      <%
      Statement stSum = con.createStatement();
      ResultSet rsSum = stSum.executeQuery(
          "SELECT DATE_FORMAT(created_at,'%Y-%m') AS month, " +
          "SUM(CASE WHEN type='Income' THEN amount ELSE 0 END) AS totalIncome, " +
          "SUM(CASE WHEN type='Expense' THEN amount ELSE 0 END) AS totalExpense, " +
          "COUNT(CASE WHEN type='Income' THEN 1 END) AS incomeCount, " +
          "COUNT(CASE WHEN type='Expense' THEN 1 END) AS expenseCount " +
          "FROM transactions GROUP BY DATE_FORMAT(created_at,'%Y-%m') ORDER BY month DESC LIMIT 12");
      %>
      <div class="table-container">
        <table class="table-striped">
          <thead>
            <tr>
              <th>Month</th>
              <th>Income</th>
              <th>Expense</th>
              <th>Balance</th>
              <th>Transactions</th>
              <th>Savings Rate</th>
            </tr>
          </thead>
          <tbody>
          <% while(rsSum.next()) { 
            double income = rsSum.getDouble("totalIncome");
            double expense = rsSum.getDouble("totalExpense");
            double balance = income - expense;
            int incomeCount = rsSum.getInt("incomeCount");
            int expenseCount = rsSum.getInt("expenseCount");
            double savingsRate = income > 0 ? (balance / income) * 100 : 0;
          %>
          <tr>
              <td><strong><%= rsSum.getString("month") %></strong></td>
              <td class="text-success">₹ <%= String.format("%,.2f", income) %></td>
              <td class="text-danger">₹ <%= String.format("%,.2f", expense) %></td>
              <td class="<%= balance >= 0 ? "text-success" : "text-danger" %>"><strong>₹ <%= String.format("%,.2f", balance) %></strong></td>
              <td><%= incomeCount %> income, <%= expenseCount %> expense</td>
              <td class="<%= savingsRate >= 20 ? "text-success" : savingsRate >= 0 ? "text-warning" : "text-danger" %>">
                  <%= String.format("%.1f%%", savingsRate) %>
              </td>
          </tr>
          <% } %>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <%
  con.close();
  %>
</div>

<script>
// Chart.js Implementation
document.addEventListener('DOMContentLoaded', function() {
    const ctx = document.getElementById('financeChart').getContext('2d');
    
    // You would typically fetch this data from an API
    // For now, we'll use static data or you can implement AJAX call
    const financeChart = new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
            datasets: [
                {
                    label: 'Income',
                    data: [120000, 190000, 150000, 180000, 160000, 195000, 210000, 185000, 175000, 200000, 220000, 240000],
                    backgroundColor: 'rgba(40, 167, 69, 0.8)',
                    borderColor: 'rgba(40, 167, 69, 1)',
                    borderWidth: 1
                },
                {
                    label: 'Expense',
                    data: [110000, 120000, 130000, 125000, 140000, 135000, 150000, 145000, 140000, 155000, 160000, 165000],
                    backgroundColor: 'rgba(220, 53, 69, 0.8)',
                    borderColor: 'rgba(220, 53, 69, 1)',
                    borderWidth: 1
                }
            ]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        callback: function(value) {
                            return '₹' + value.toLocaleString();
                        }
                    }
                }
            },
            plugins: {
                tooltip: {
                    callbacks: {
                        label: function(context) {
                            return context.dataset.label + ': ₹' + context.parsed.y.toLocaleString();
                        }
                    }
                }
            }
        }
    });
});

// Multi-select enhancement
function selectAllMonths(selectId) {
    const select = document.getElementById(selectId);
    for (let i = 0; i < select.options.length; i++) {
        select.options[i].selected = true;
    }
}

function clearAllMonths(selectId) {
    const select = document.getElementById(selectId);
    for (let i = 0; i < select.options.length; i++) {
        select.options[i].selected = false;
    }
}
</script>

</body>
</html>