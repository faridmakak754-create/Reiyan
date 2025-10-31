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

@WebServlet("/UpdateTeacher")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2,
                 maxFileSize = 1024 * 1024 * 10,
                 maxRequestSize = 1024 * 1024 * 50)
public class UpdateTeacher extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "uploads";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String subject = request.getParameter("subject");
        String qualification = request.getParameter("qualification");
        String dob = request.getParameter("dob");
        String gender = request.getParameter("gender");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        // Validate required fields
        if (id == null || id.trim().isEmpty() || 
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
                query = "UPDATE teachers SET name=?, subject=?, qualification=?, dob=?, gender=?, address=?, phone=?, email=?, image_path=? WHERE id=?";
            } else {
                query = "UPDATE teachers SET name=?, subject=?, qualification=?, dob=?, gender=?, address=?, phone=?, email=? WHERE id=?";
            }
            
            pst = con.prepareStatement(query);
            
            // Set parameters based on whether we have an image or not
            if (imagePath != null) {
                pst.setString(1, name);
                pst.setString(2, subject);
                pst.setString(3, qualification);
                pst.setString(4, dob);
                pst.setString(5, gender);
                pst.setString(6, address);
                pst.setString(7, phone);
                pst.setString(8, email);
                pst.setString(9, imagePath);
                pst.setString(10, id);
            } else {
                pst.setString(1, name);
                pst.setString(2, subject);
                pst.setString(3, qualification);
                pst.setString(4, dob);
                pst.setString(5, gender);
                pst.setString(6, address);
                pst.setString(7, phone);
                pst.setString(8, email);
                pst.setString(9, id);
            }
            
            int rowsUpdated = pst.executeUpdate();
            
            if (rowsUpdated > 0) {
                response.sendRedirect("Datafetch?message=Teacher+updated+successfully");
            } else {
                response.sendRedirect("admindashboard.jsp?error=Teacher+not+found+or+no+changes+made");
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