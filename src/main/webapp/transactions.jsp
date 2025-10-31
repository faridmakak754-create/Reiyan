<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Transaction History</title>
<style>
    /* Modern CSS Reset and Base Styles */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }
    
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        color: #2d3748;
        line-height: 1.6;
        min-height: 100vh;
        padding: 20px;
    }
    
    .container {
        max-width: 1200px;
        margin: 0 auto;
    }
    
    /* Header Styles */
    .page-header {
        text-align: center;
        margin: 30px 0;
        padding: 20px;
    }
    
    .page-title {
        font-size: 2.5rem;
        font-weight: 700;
        color: #2a4365;
        margin-bottom: 10px;
        letter-spacing: -0.5px;
        text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.1);
    }
    
    .page-subtitle {
        font-size: 1.1rem;
        color: #4a5568;
        max-width: 600px;
        margin: 0 auto;
    }
    
    /* Filter Section */
    .filter-card {
        background: white;
        border-radius: 16px;
        padding: 25px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
        margin-bottom: 30px;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    
    .filter-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
    }
    
    .filter-form {
        display: flex;
        gap: 15px;
        align-items: flex-end;
        flex-wrap: wrap;
    }
    
    .form-group {
        flex: 1;
        min-width: 250px;
    }
    
    .form-group label {
        display: block;
        margin-bottom: 8px;
        font-weight: 600;
        color: #2d3748;
        font-size: 0.9rem;
    }
    
    .form-control {
        width: 100%;
        padding: 14px 16px;
        border: 2px solid #e2e8f0;
        border-radius: 10px;
        font-size: 1rem;
        transition: all 0.3s ease;
        background-color: #f8fafc;
    }
    
    .form-control:focus {
        outline: none;
        border-color: #4299e1;
        background-color: #fff;
        box-shadow: 0 0 0 4px rgba(66, 153, 225, 0.15);
    }
    
    .btn {
        padding: 14px 28px;
        background: linear-gradient(to right, #4299e1, #3182ce);
        color: white;
        border: none;
        border-radius: 10px;
        cursor: pointer;
        font-weight: 600;
        font-size: 1rem;
        transition: all 0.3s ease;
        box-shadow: 0 4px 6px rgba(66, 153, 225, 0.2);
    }
    
    .btn:hover {
        background: linear-gradient(to right, #3182ce, #2b6cb0);
        transform: translateY(-2px);
        box-shadow: 0 7px 14px rgba(66, 153, 225, 0.3);
    }
    
    .btn:active {
        transform: translateY(0);
    }
    
    /* Results Count */
    .results-count {
        margin: 20px 0;
        font-size: 0.95rem;
        color: #4a5568;
        padding: 10px 15px;
        background-color: #ebf4ff;
        border-radius: 8px;
        display: inline-block;
    }
    
    /* Table Container */
    .table-container {
        background: white;
        border-radius: 16px;
        overflow: hidden;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05);
        margin-bottom: 40px;
    }
    
    .data-table {
        width: 100%;
        border-collapse: collapse;
    }
    
    .data-table thead {
        background: linear-gradient(to right, #4299e1, #3182ce);
        color: white;
    }
    
    .data-table th {
        padding: 18px 20px;
        text-align: left;
        font-weight: 600;
        font-size: 0.95rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    .data-table th:first-child {
        border-top-left-radius: 16px;
    }
    
    .data-table th:last-child {
        border-top-right-radius: 16px;
    }
    
    .data-table td {
        padding: 16px 20px;
        border-bottom: 1px solid #e2e8f0;
    }
    
    .data-table tr:last-child td {
        border-bottom: none;
    }
    
    .data-table tr:nth-child(even) {
        background-color: #f7fafc;
    }
    
    .data-table tr:hover {
        background-color: #ebf4ff;
    }
    
    /* Transaction Type Badges */
    .type-badge {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 20px;
        font-size: 0.85rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    .type-credit {
        background-color: #c6f6d5;
        color: #22543d;
    }
    
    .type-debit {
        background-color: #fed7d7;
        color: #742a2a;
    }
    
    /* Amount styling */
    .amount {
        font-weight: 700;
        color: #2d3748;
    }
    
    .amount.positive {
        color: #22543d;
    }
    
    .amount.negative {
        color: #742a2a;
    }
    
    /* Date styling */
    .date {
        color: #4a5568;
        font-size: 0.9rem;
    }
    
    /* Status Message */
    .status-message {
        text-align: center;
        padding: 60px 30px;
        color: #718096;
    }
    
    .status-message p {
        font-size: 1.2rem;
        margin-bottom: 15px;
    }
    
    /* Footer */
    .page-footer {
        text-align: center;
        margin-top: 50px;
        padding: 20px;
        color: #718096;
        font-size: 0.9rem;
    }
    
    /* Responsive Design */
    @media (max-width: 900px) {
        .filter-form {
            flex-direction: column;
            align-items: stretch;
        }
        
        .form-group {
            min-width: 100%;
        }
        
        .data-table {
            display: block;
            overflow-x: auto;
        }
        
        .page-title {
            font-size: 2rem;
        }
    }
    
    /* Animation for table rows */
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(10px); }
        to { opacity: 1; transform: translateY(0); }
    }
    
    .data-table tbody tr {
        animation: fadeIn 0.5s ease forwards;
    }
    
    .data-table tbody tr:nth-child(1) { animation-delay: 0.05s; }
    .data-table tbody tr:nth-child(2) { animation-delay: 0.1s; }
    .data-table tbody tr:nth-child(3) { animation-delay: 0.15s; }
    .data-table tbody tr:nth-child(4) { animation-delay: 0.2s; }
    .data-table tbody tr:nth-child(5) { animation-delay: 0.25s; }
    .data-table tbody tr:nth-child(6) { animation-delay: 0.3s; }
    .data-table tbody tr:nth-child(7) { animation-delay: 0.35s; }
    .data-table tbody tr:nth-child(8) { animation-delay: 0.4s; }
    .data-table tbody tr:nth-child(9) { animation-delay: 0.45s; }
    .data-table tbody tr:nth-child(10) { animation-delay: 0.5s; }
    
    /* Custom scrollbar for table */
    .table-container::-webkit-scrollbar {
        height: 8px;
    }
    
    .table-container::-webkit-scrollbar-track {
        background: #f1f1f1;
        border-radius: 10px;
    }
    
    .table-container::-webkit-scrollbar-thumb {
        background: #cbd5e0;
        border-radius: 10px;
    }
    
    .table-container::-webkit-scrollbar-thumb:hover {
        background: #a0aec0;
    }
</style>
</head>
<body>
<% response.setHeader("Cache-control","no-cache,no-store,must-revalidate");
        if(session.getAttribute("username")==null)
    {
    response.sendRedirect("index.jsp");
    }
    %>





<div class="container">
    <div class="page-header">
        <h1 class="page-title">Transaction History</h1>
        <p class="page-subtitle">View and filter all your financial transactions in one place</p>
    </div>

    <div class="filter-card">
        <form method="get" action="transactions.jsp" class="filter-form">
            <div class="form-group">
                <label for="keyword">Search Transactions</label>
                <input type="text" id="keyword" name="keyword" class="form-control" 
                    placeholder="Enter description or reference ID" value="<%= request.getParameter("keyword") != null ? request.getParameter("keyword") : "" %>">
            </div>
            
            <div class="form-group">
                <label for="filter">Time Period</label>
                <select id="filter" name="filter" class="form-control">
                    <option value="">All Transactions</option>
                    <option value="Monthly" <%= "Monthly".equals(request.getParameter("filter")) ? "selected" : "" %>>This Month</option>
                    <option value="Yearly" <%= "Yearly".equals(request.getParameter("filter")) ? "selected" : "" %>>This Year</option>
                </select>
            </div>
            
            <div class="form-group">
                <input type="submit" value="Apply Filters" class="btn">
            </div>
        </form>
    </div>

    <%
    String keyword = request.getParameter("keyword");
    String filter = request.getParameter("filter");
    int resultCount = 0;

    String sql = "SELECT id, type, ref_id, description, amount, created_at " +
                 "FROM transactions WHERE (description LIKE ? OR ref_id LIKE ?) ";

    if("Monthly".equals(filter)) {
        sql += " AND MONTH(created_at)=MONTH(CURDATE()) AND YEAR(created_at)=YEAR(CURDATE())";
    } else if("Yearly".equals(filter)) {
        sql += " AND YEAR(created_at)=YEAR(CURDATE())";
    }

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con2 = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/reiyan", "root", "system");

        PreparedStatement ps2 = con2.prepareStatement(sql);
        String kw = "%" + (keyword != null ? keyword : "") + "%";
        ps2.setString(1, kw);
        ps2.setString(2, kw);
        ResultSet rs2 = ps2.executeQuery();
    %>

    <div class="table-container">
        <table class="data-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Type</th>
                    <th>Reference ID</th>
                    <th>Description</th>
                    <th>Amount</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <%
                boolean hasData = false;
                while(rs2.next()) { 
                    hasData = true;
                    resultCount++;
                    String type = rs2.getString("type");
                    String amountClass = "Credit".equalsIgnoreCase(type) ? "positive" : "negative";
                %>
                <tr>
                    <td><%= rs2.getInt("id") %></td>
                    <td><span class="type-badge type-<%= type.toLowerCase() %>"><%= type %></span></td>
                    <td><%= rs2.getString("ref_id") %></td>
                    <td><%= rs2.getString("description") %></td>
                    <td class="amount <%= amountClass %>">Rs. <%= rs2.getBigDecimal("amount") %></td>
                    <td class="date"><%= rs2.getTimestamp("created_at") %></td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <%
            if(hasData) {
                out.println("<div class='results-count'>Showing " + resultCount + " transaction" + (resultCount != 1 ? "s" : "") + "</div>");
            } else {
                out.println("<div class='status-message'><p>No transactions found matching your criteria</p><p>Try adjusting your search filters</p></div>");
            }

            con2.close();
        } catch(Exception e) {
            out.println("<div class='status-message'><p>Error retrieving data: " + e.getMessage() + "</p></div>");
        }
        %>
    </div>

    <div class="page-footer">
        <p>© 2023 Financial System | Transaction History</p>
    </div>
</div>
</body>
</html>