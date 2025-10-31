<%@ page import="java.sql.*" %>
<%
    String studentId = request.getParameter("studentId");
    String month = request.getParameter("month");
    int year = Integer.parseInt(request.getParameter("year"));
    double newAmount = Double.parseDouble(request.getParameter("amount"));
    String status = request.getParameter("status");

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reiyan","root","password");

        // 1. Fetch old amount
        String selectSql = "SELECT amount FROM fees WHERE studentId=? AND month=? AND year=?";
        ps = con.prepareStatement(selectSql);
        ps.setString(1, studentId);
        ps.setString(2, month);
        ps.setInt(3, year);
        rs = ps.executeQuery();

        double oldAmount = 0;
        if(rs.next()) {
            oldAmount = rs.getDouble("amount");
        }

        // 2. Calculate difference
        double difference = newAmount - oldAmount;

        // 3. If difference > 0, insert new transaction
        if(difference > 0) {
            String insertTxn = "INSERT INTO transactions(type,ref_id,description,amount,created_at) VALUES (?,?,?,?,NOW())";
            ps = con.prepareStatement(insertTxn);
            ps.setString(1, "Fee Payment");
            ps.setString(2, studentId);
            ps.setString(3, "Fee payment for " + month + "-" + year);
            ps.setDouble(4, difference);
            ps.executeUpdate();
        }

        // 4. Update fees table with new total
        String updateSql = "UPDATE fees SET amount=?, status=? WHERE studentId=? AND month=? AND year=?";
        ps = con.prepareStatement(updateSql);
        ps.setDouble(1, newAmount);
        ps.setString(2, status);
        ps.setString(3, studentId);
        ps.setString(4, month);
        ps.setInt(5, year);
        ps.executeUpdate();

        out.println("<p><b>Fees updated successfully!</b></p>");
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if(rs != null) rs.close();
        if(ps != null) ps.close();
        if(con != null) con.close();
    }
%>
