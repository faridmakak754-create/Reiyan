package p1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Arrays;
import java.util.Calendar;
import java.util.List;

@WebServlet("/AddStudent")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 1024 * 1024 * 5,   // 5MB
    maxRequestSize = 1024 * 1024 * 10 // 10MB
)
public class AddStudent extends HttpServlet {
    
    // Database connection details
    String url = "jdbc:mysql://localhost:3306/reiyan";
    String username = "root";
    String password = "system";
    
    // Directory where images will be stored
    private static final String UPLOAD_DIR = "uploads";
    
    // Allowed image extensions
    private static final List<String> ALLOWED_EXTENSIONS = Arrays.asList(".jpg", ".jpeg", ".png", ".gif");
    
    public void init() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver load success");
        } catch (Exception e) {
            System.out.println("Driver load failed");
            e.printStackTrace();
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get all form parameters
        String student_id = request.getParameter("student_id");
        String name = request.getParameter("name");
        String father = request.getParameter("father");
        String mother = request.getParameter("mother");
        String course = request.getParameter("course");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        // Validate required fields
        if (student_id == null || student_id.trim().isEmpty() || 
            name == null || name.trim().isEmpty() || 
            father == null || father.trim().isEmpty() ||
            course == null || course.trim().isEmpty()) {
            response.sendRedirect("admindashboard.jsp?error=Please+fill+all+required+fields");
            return;
        }
        
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
            // Establish database connection
            con = DriverManager.getConnection(url, username, password);
            System.out.println("Connection success");
            
            // Handle file upload
            Part filePart = request.getPart("image");
            String savedFilePath = null;
            
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                
                // Validate file type
                String fileExtension = "";
                if (fileName.contains(".")) {
                    fileExtension = fileName.substring(fileName.lastIndexOf(".")).toLowerCase();
                    if (!ALLOWED_EXTENSIONS.contains(fileExtension)) {
                        response.sendRedirect("admindashboard.jsp?error=Invalid+file+type.+Please+upload+an+image");
                        return;
                    }
                } else {
                    response.sendRedirect("admindashboard.jsp?error=Invalid+file+type.+Please+upload+an+image");
                    return;
                }
                
                // Generate unique filename
                String uniqueFileName = System.currentTimeMillis() + "_" + (int)(Math.random() * 1000) + fileExtension;
                
                // Get application path and create upload directory if it doesn't exist
                String appPath = request.getServletContext().getRealPath("");
                Path uploadPath = Paths.get(appPath, UPLOAD_DIR);
                
                if (!Files.exists(uploadPath)) {
                    Files.createDirectories(uploadPath);
                }
                
                // Save file
                Path filePath = uploadPath.resolve(uniqueFileName);
                try (InputStream input = filePart.getInputStream()) {
                    Files.copy(input, filePath, StandardCopyOption.REPLACE_EXISTING);
                }
                
                savedFilePath = UPLOAD_DIR + "/" + uniqueFileName;
            }
            
            // Insert into students table
            String sql = "INSERT INTO students (student_id, name, father, mother, course, dob, gender, address, phone, email, image_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, student_id);
            pstmt.setString(2, name);
            pstmt.setString(3, father);
            pstmt.setString(4, mother);
            pstmt.setString(5, course);
            pstmt.setString(6, dob);
            pstmt.setString(7, gender);
            pstmt.setString(8, address);
            pstmt.setString(9, phone);
            pstmt.setString(10, email);
            
            if (savedFilePath != null) {
                pstmt.setString(11, savedFilePath);
            } else {
                pstmt.setNull(11, java.sql.Types.VARCHAR);
            }
            
            int row = pstmt.executeUpdate();
            
            if (row > 0) {
                // ✅ Auto-generate 12 unpaid fees (₹650 per month) for this student
                int year = Calendar.getInstance().get(Calendar.YEAR);
                String[] months = {
                    "January","February","March","April","May","June",
                    "July","August","September","October","November","December"
                };

                PreparedStatement psFee = con.prepareStatement(
                    "INSERT INTO fees(student_id, month, year, amount, status) VALUES (?, ?, ?, ?, ?)"
                );

                for (String m : months) {
                    psFee.setString(1, student_id);
                    psFee.setString(2, m);
                    psFee.setInt(3, year);
                    psFee.setDouble(4, 650.0); // fixed fee for all courses
                    psFee.setString(5, "Unpaid");
                    psFee.addBatch();
                }
                psFee.executeBatch();
                psFee.close();

                response.sendRedirect("Datafetch?message=Student+added+successfully+with+12+unpaid+fee+records+(650+each)");
            } else {
                response.sendRedirect("admindashboard.jsp?error=Failed+to+add+student");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admindashboard.jsp?error=Database+error:+Please+try+again");
        } finally {
            try { if (pstmt != null) pstmt.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (con != null) con.close(); System.out.println("Connection closed"); } catch (SQLException e) { e.printStackTrace(); }
        }
    }
}
