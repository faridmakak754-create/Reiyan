package p1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteStudent")
public class DeleteStudent extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get the student ID from the request parameter
        String studentId = request.getParameter("id");
        
        Connection con = null;
        PreparedStatement pst = null;

        try {
            // Validate that ID is provided
            if (studentId == null || studentId.trim().isEmpty()) {
                response.sendRedirect("admindashboard.jsp?error=No+student+ID+provided");
                return;
            }
            
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reiyan", "root", "system");

            // Delete from database using student_id
            String query = "DELETE FROM students WHERE student_id=?";
            pst = con.prepareStatement(query);
            pst.setString(1, studentId);

            int rowsDeleted = pst.executeUpdate();

            if (rowsDeleted > 0) {
                response.sendRedirect("Datafetch?message=Student+deleted+successfully");
            } else {
                response.sendRedirect("admindashboard.jsp?error=No+student+found+with+ID+" + studentId);
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admindashboard.jsp?error=Error+deleting+student:+Please+try+again");
        } finally {
            try { 
                if (pst != null) pst.close(); 
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
            try { 
                if (con != null) con.close(); 
            } catch (SQLException e) { 
                e.printStackTrace(); 
            }
        }
    }
}