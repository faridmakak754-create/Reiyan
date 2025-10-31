package p1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Datafetch")
public class Datafetch extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<StudentInfo> students = new ArrayList<>();
        List<TeacherInfo> teachers = new ArrayList<>();
        
        Connection con = null;
        PreparedStatement pst = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // UPDATE THESE CREDENTIALS WITH YOUR ACTUAL DATABASE INFORMATION
            String url = "jdbc:mysql://localhost:3306/reiyan";
            String dbUsername = "root"; // Change to your MySQL username
            String dbPassword = "system"; // Change to your MySQL password
            
            con = DriverManager.getConnection(url, dbUsername, dbPassword);
            System.out.println("Database connection successful");
            
            // Fetch students
            pst = con.prepareStatement("SELECT * FROM students");
            rs = pst.executeQuery();
            
            while (rs.next()) {
                StudentInfo student = new StudentInfo();
                student.setStudent_id(rs.getString("student_id"));
                student.setName(rs.getString("name"));
                student.setFather(rs.getString("father"));
                student.setMother(rs.getString("mother"));
                student.setCourse(rs.getString("course"));
                student.setDob(rs.getString("dob"));
                student.setGender(rs.getString("gender"));
                student.setAddress(rs.getString("address"));
                student.setPhone(rs.getString("phone"));
                student.setEmail(rs.getString("email"));
                student.setImagePath(rs.getString("image_path"));
                
                students.add(student);
                System.out.println("Loaded student: " + student.getName());
            }
            
            // Fetch teachers - handle missing columns gracefully
            pst = con.prepareStatement("SELECT * FROM teachers");
            rs = pst.executeQuery();
            
            while (rs.next()) {
                TeacherInfo teacher = new TeacherInfo();
                teacher.setId(rs.getString("id"));
                teacher.setName(rs.getString("name"));
                teacher.setAddress(rs.getString("address"));
                teacher.setEmail(rs.getString("email"));
                
                // Handle image_path column
                try {
                    teacher.setImage_path(rs.getString("image_path"));
                } catch (SQLException e) {
                    teacher.setImage_path(""); // Default value
                    System.out.println("image_path column not found");
                }
                
                // Handle subject column
                try {
                    teacher.setSubject(rs.getString("subject"));
                } catch (SQLException e) {
                    teacher.setSubject("Not specified");
                    System.out.println("subject column not found");
                }
                
                // Handle phone column
                try {
                    teacher.setPhone(rs.getString("phone"));
                } catch (SQLException e) {
                    teacher.setPhone("Not specified");
                    System.out.println("phone column not found");
                }
                
                // Handle qualification column
                try {
                    teacher.setQualification(rs.getString("qualification"));
                } catch (SQLException e) {
                    teacher.setQualification("Not specified");
                    System.out.println("qualification column not found");
                }
                
                // Handle dob column
                try {
                    teacher.setDob(rs.getString("dob"));
                } catch (SQLException e) {
                    teacher.setDob("Not specified");
                    System.out.println("dob column not found");
                }
                
                // Handle gender column
                try {
                    teacher.setGender(rs.getString("gender"));
                } catch (SQLException e) {
                    teacher.setGender("Not specified");
                    System.out.println("gender column not found");
                }
                
                teachers.add(teacher);
                System.out.println("Loaded teacher: " + teacher.getName());
            }
            
            request.setAttribute("students", students);
            request.setAttribute("teachers", teachers);
            request.setAttribute("studentsCount", students.size());
            request.setAttribute("teachersCount", teachers.size());
            
            System.out.println("Students loaded: " + students.size());
            System.out.println("Teachers loaded: " + teachers.size());
            
            request.getRequestDispatcher("admindashboard.jsp").forward(request, response);
            
        } catch (ClassNotFoundException e) {
            System.out.println("MySQL Driver not found: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Database driver not found: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (SQLException e) {
            System.out.println("Database error: " + e.getMessage());
            e.printStackTrace();
            request.setAttribute("error", "Database connection failed: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } finally {
            try {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}