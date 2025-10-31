package p1;

import java.io.File;
import java.io.IOException;
import java.sql.*;
import java.util.Arrays;
import java.util.Calendar;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

@WebServlet("/AddTeacher")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class AddTeacher extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String UPLOAD_DIR = "uploads";
    private static final List<String> ALLOWED_EXTENSIONS = Arrays.asList(".jpg", ".jpeg", ".png", ".gif");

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

        if (id == null || id.trim().isEmpty() || 
            name == null || name.trim().isEmpty() ||
            subject == null || subject.trim().isEmpty()) {
            response.sendRedirect("admindashboard.jsp?error=Please+fill+all+required+fields");
            return;
        }

        // Image Upload
        String imagePath = null;
        Part filePart = request.getPart("image");
        if (filePart != null && filePart.getSize() > 0) {
            String fileName = getFileName(filePart);
            String fileExtension = "";

            if (fileName.contains(".")) {
                fileExtension = fileName.substring(fileName.lastIndexOf(".")).toLowerCase();
                if (!ALLOWED_EXTENSIONS.contains(fileExtension)) {
                    response.sendRedirect("admindashboard.jsp?error=Invalid+file+type");
                    return;
                }
            }

            String applicationPath = request.getServletContext().getRealPath("");
            String uploadFilePath = applicationPath + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadFilePath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String savedFileName = System.currentTimeMillis() + "_" + (int)(Math.random() * 1000) + fileExtension;
            String filePath = uploadFilePath + File.separator + savedFileName;
            filePart.write(filePath);

            imagePath = UPLOAD_DIR + File.separator + savedFileName;
        }

        Connection con = null;
        PreparedStatement pst = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/reiyan", "root", "system");

            // Insert Teacher
            String query = "INSERT INTO teachers (id, name, subject, qualification, dob, gender, address, phone, email, image_path) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            pst = con.prepareStatement(query);
            pst.setString(1, id);
            pst.setString(2, name);
            pst.setString(3, subject);
            pst.setString(4, qualification);
            pst.setString(5, dob);
            pst.setString(6, gender);
            pst.setString(7, address);
            pst.setString(8, phone);
            pst.setString(9, email);
            pst.setString(10, imagePath);

            int rowsAffected = pst.executeUpdate();

            if (rowsAffected > 0) {
                // ✅ Auto-generate 12 salary records
                String[] months = {"January","February","March","April","May","June","July","August","September","October","November","December"};
                int currentYear = Calendar.getInstance().get(Calendar.YEAR);

                String salaryQuery = "INSERT INTO salaries (id, name, month, year, amount, status) VALUES (?, ?, ?, ?, ?, ?)";
                PreparedStatement salaryPst = con.prepareStatement(salaryQuery);

                for (String month : months) {
                    salaryPst.setString(1, id);
                    salaryPst.setString(2, name);
                    salaryPst.setString(3, month);
                    salaryPst.setInt(4, currentYear);
                    salaryPst.setDouble(5, 6000.00);
                    salaryPst.setString(6, "Unpaid");
                    salaryPst.addBatch();
                }

                salaryPst.executeBatch();
                salaryPst.close();

                response.sendRedirect("Datafetch?message=Teacher+added+successfully+with+12+salary+records");
            } else {
                response.sendRedirect("admindashboard.jsp?error=Failed+to+add+teacher");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admindashboard.jsp?error=Database+error:+Please+try+again");
        } finally {
            try { if (pst != null) pst.close(); } catch (SQLException e) { e.printStackTrace(); }
            try { if (con != null) con.close(); } catch (SQLException e) { e.printStackTrace(); }
        }
    }

    private String getFileName(Part part) {
        String contentDisp = part.getHeader("content-disposition");
        for (String token : contentDisp.split(";")) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf("=") + 2, token.length() - 1);
            }
        }
        return "";
    }
}
