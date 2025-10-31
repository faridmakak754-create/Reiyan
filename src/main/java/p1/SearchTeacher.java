package p1;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

@WebServlet("/SearchTeacher")
public class SearchTeacher extends HttpServlet {
    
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
        
        ArrayList<TeacherInfo> teacherList = new ArrayList<>();
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, username, password);
            
            String sql = "SELECT * FROM teachers WHERE ";
            
            switch (searchType) {
                case "name":
                    sql += "name LIKE ?";
                    break;
                case "id":
                    sql += "id LIKE ?";
                    break;
                case "email":
                    sql += "email LIKE ?";
                    break;
                default:
                    sql += "(name LIKE ? OR id LIKE ? OR email LIKE ?)";
                    break;
            }
            
            PreparedStatement pstmt = con.prepareStatement(sql);
            String searchPattern = "%" + query + "%";
            
            if ("all".equals(searchType)) {
                pstmt.setString(1, searchPattern);
                pstmt.setString(2, searchPattern);
                pstmt.setString(3, searchPattern);
            } else {
                pstmt.setString(1, searchPattern);
            }
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                TeacherInfo t = new TeacherInfo();
                t.setId(rs.getString("id"));
                t.setName(rs.getString("name"));
                t.setAddress(rs.getString("address"));
                t.setEmail(rs.getString("email"));
           
                teacherList.add(t);
            }
            
            con.close();
            
            request.setAttribute("teachers", teacherList);
            request.setAttribute("teachersCount", teacherList.size());
            request.setAttribute("searchtQuery", query);
            
            RequestDispatcher rd = request.getRequestDispatcher("admindashboard.jsp");
            rd.forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error searching teachers: " + e.getMessage());
        }
    }
}