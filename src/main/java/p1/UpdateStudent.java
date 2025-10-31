package p1;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/UpdateStudent")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,
                 maxFileSize = 1024 * 1024 * 10,
                 maxRequestSize = 1024 * 1024 * 50)
public class UpdateStudent extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "uploads";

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
            name == null || name.trim().isEmpty()) {
            response.sendRedirect("admindashboard.jsp?error=Required+fields+are+missing");
            return;
        }
        
        // Handle file upload
        String imagePath = null;
        Part filePart = request.getPart("image");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = getFileName(filePart);
            
            // Validate file type
            if (fileName.contains(".")) {
                String fileExtension = fileName.substring(fileName.lastIndexOf(".")).toLowerCase();
                if (!fileExtension.equals(".jpg") && !fileExtension.equals(".jpeg") && 
                    !fileExtension.equals(".png") && !fileExtension.equals(".gif")) {
                    response.sendRedirect("admindashboard.jsp?error=Invalid+file+type");
                    return;
                }
            }
            
            String applicationPath = request.getServletContext().getRealPath("");
            String uploadFilePath = applicationPath + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadFilePath);
            if (!uploadDir.exists()) {
                uploadDir.mkdirs();
            }
            
            // Generate unique filename
            String savedFileName = System.currentTimeMillis() + "_" + (int)(Math.random() * 1000) + 
                                  fileName.substring(fileName.lastIndexOf("."));
            String filePath = uploadFilePath + File.separator + savedFileName;
            filePart.write(filePath);
            
            imagePath = UPLOAD_DIR + File.separator + savedFileName;
        }
        
        Connection con = null;
        PreparedStatement pst = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reiyan", "root", "system");
            
            String query;
            if (imagePath != null) {
                // Update with new image
                query = "UPDATE students SET name=?, father=?, mother=?, course=?, dob=?, gender=?, address=?, phone=?, email=?, image_path=? WHERE student_id=?";
            } else {
                // Update without changing image
                query = "UPDATE students SET name=?, father=?, mother=?, course=?, dob=?, gender=?, address=?, phone=?, email=? WHERE student_id=?";
            }
            
            pst = con.prepareStatement(query);
            
            // Set parameters based on whether we have an image or not
            if (imagePath != null) {
                pst.setString(1, name);
                pst.setString(2, father);
                pst.setString(3, mother);
                pst.setString(4, course);
                pst.setString(5, dob);
                pst.setString(6, gender);
                pst.setString(7, address);
                pst.setString(8, phone);
                pst.setString(9, email);
                pst.setString(10, imagePath);
                pst.setString(11, student_id); // Use student_id as the identifier
            } else {
                pst.setString(1, name);
                pst.setString(2, father);
                pst.setString(3, mother);
                pst.setString(4, course);
                pst.setString(5, dob);
                pst.setString(6, gender);
                pst.setString(7, address);
                pst.setString(8, phone);
                pst.setString(9, email);
                pst.setString(10, student_id); // Use student_id as the identifier
            }
            
            int rowsUpdated = pst.executeUpdate();
            
            if (rowsUpdated > 0) {
                response.sendRedirect("Datafetch?message=Student+updated+successfully");
            } else {
                response.sendRedirect("admindashboard.jsp?error=Student+not+found+or+no+changes+made");
            }
            
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.sendRedirect("admindashboard.jsp?error=Database+error:+ " + e.getMessage());
        } finally {
            try {
                if (pst != null) pst.close();
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
    
    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        String[] tokens = contentDisp.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}