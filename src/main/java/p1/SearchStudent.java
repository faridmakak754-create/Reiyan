package p1;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

@WebServlet("/SearchStudent")
public class SearchStudent extends HttpServlet {
    
    String url = "jdbc:mysql://localhost:3306/reiyan";
    String username = "root";
    String password = "system";
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String query = request.getParameter("query");
        String searchType = request.getParameter("searchType");
        
        if (query == null || query.trim().isEmpty()) {
            response.sendRedirect("Datafetch");
            return;
        }
        
        ArrayList<StudentInfo> studentList = new ArrayList<>();
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);
            
            String sql = "SELECT * FROM students WHERE ";
            
            switch (searchType) {
                case "name":
                    sql += "name LIKE ?";
                    break;
                case "id":
                    sql += "student_id LIKE ?";
                    break;
                case "course":
                    sql += "course LIKE ?";
                    break;
                case "email":
                    sql += "email LIKE ?";
                    break;
                default:
                    sql += "(name LIKE ? OR student_id LIKE ? OR course LIKE ? OR email LIKE ?)";
                    break;
            }
            
            PreparedStatement pstmt = con.prepareStatement(sql);
            String searchPattern = "%" + query + "%";
            
            if ("all".equals(searchType)) {
                pstmt.setString(1, searchPattern);
                pstmt.setString(2, searchPattern);
                pstmt.setString(3, searchPattern);
                pstmt.setString(4, searchPattern);
            } else {
                pstmt.setString(1, searchPattern);
            }
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                StudentInfo s = new StudentInfo();
                s.setStudent_id(rs.getString("student_id"));
                s.setName(rs.getString("name"));
                s.setFather(rs.getString("father"));
                s.setMother(rs.getString("mother"));
                s.setCourse(rs.getString("course"));
                s.setDob(rs.getString("dob"));
                s.setGender(rs.getString("gender"));
                s.setAddress(rs.getString("address"));
                s.setPhone(rs.getString("phone"));
                s.setEmail(rs.getString("email"));
                s.setImagePath(rs.getString("image_path"));
                s.setStatus("active"); // Default value
                studentList.add(s);
            }
            
            con.close();
            
            request.setAttribute("students", studentList);
            request.setAttribute("studentsCount", studentList.size());
            request.setAttribute("searchQuery", query);
            
            RequestDispatcher rd = request.getRequestDispatcher("admindashboard.jsp");
            rd.forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error searching students: " + e.getMessage());
        }
    }
}