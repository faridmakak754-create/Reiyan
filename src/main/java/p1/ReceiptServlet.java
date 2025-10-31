package p1;

import java.io.IOException;
import java.sql.*;
import java.awt.Color;
import java.text.SimpleDateFormat;
import java.util.Date;

import com.lowagie.text.Document;
import com.lowagie.text.Element;
import com.lowagie.text.Font;
import com.lowagie.text.FontFactory;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.lowagie.text.pdf.PdfPCell;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/receipt")
public class ReceiptServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String txnId = request.getParameter("txnId");
        String type = request.getParameter("type"); // "fee" or "salary"

        if (txnId == null || txnId.trim().isEmpty()) {
            sendError(response, "Transaction ID is required");
            return;
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "inline; filename=invoice_" + txnId + ".pdf");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/reiyan", "root", "system");

            // Use Rectangle instead of PageSize for A4 size
            Document doc = new Document(new Rectangle(595, 842)); // A4 size in points
            PdfWriter.getInstance(doc, response.getOutputStream());
            doc.open();

            // ====== INVOICE HEADER ======
            PdfPTable headerTable = new PdfPTable(2);
            headerTable.setWidthPercentage(100);
            headerTable.setWidths(new float[]{60, 40});

            // Left side - Company Info
            PdfPCell companyCell = new PdfPCell();
            companyCell.setBorder(PdfPCell.NO_BORDER);
            
            Font companyFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18, new Color(0, 51, 102));
            Font addressFont = FontFactory.getFont(FontFactory.HELVETICA, 10, new Color(102, 102, 102));
            Font contactFont = FontFactory.getFont(FontFactory.HELVETICA, 9, new Color(102, 102, 102));
            
            Paragraph company = new Paragraph("REIYAN INSTITUTE OF TECHNOLOGY", companyFont);
            Paragraph address = new Paragraph("Lilong Chingkham Makha Nasikthong\nThoubal District Manipur -795130", addressFont);
            Paragraph contact = new Paragraph("Phone: +91-8131009007 | Email: info@reiyan.edu.in\nWebsite: www.reiyan.edu.in", contactFont);
            
            companyCell.addElement(company);
            companyCell.addElement(address);
            companyCell.addElement(contact);
            headerTable.addCell(companyCell);

            // Right side - Invoice Title
            PdfPCell invoiceCell = new PdfPCell();
            invoiceCell.setBorder(PdfPCell.NO_BORDER);
            invoiceCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
            
            Font invoiceFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20, new Color(220, 53, 69));
            Font invoiceNoFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, Color.BLACK);
            
            Paragraph invoiceTitle = new Paragraph("INVOICE", invoiceFont);
            invoiceTitle.setAlignment(Element.ALIGN_RIGHT);
            
            Paragraph invoiceNo = new Paragraph("INV-" + txnId, invoiceNoFont);
            invoiceNo.setAlignment(Element.ALIGN_RIGHT);
            
            SimpleDateFormat sdf = new SimpleDateFormat("dd MMMM, yyyy");
            Paragraph date = new Paragraph("Date: " + sdf.format(new Date()), contactFont);
            date.setAlignment(Element.ALIGN_RIGHT);
            
            invoiceCell.addElement(invoiceTitle);
            invoiceCell.addElement(invoiceNo);
            invoiceCell.addElement(date);
            headerTable.addCell(invoiceCell);

            doc.add(headerTable);
            doc.add(new Paragraph(" "));

            // ====== DIVIDER LINE ======
            PdfPTable divider = new PdfPTable(1);
            divider.setWidthPercentage(100);
            PdfPCell lineCell = new PdfPCell();
            lineCell.setFixedHeight(2);
            lineCell.setBackgroundColor(new Color(0, 51, 102));
            lineCell.setBorder(PdfPCell.NO_BORDER);
            divider.addCell(lineCell);
            doc.add(divider);
            doc.add(new Paragraph(" "));

            if ("salary".equals(type)) {
                generateSalaryInvoice(doc, con, txnId);
            } else {
                generateFeeInvoice(doc, con, txnId);
            }

            // ====== FOOTER ======
            doc.add(new Paragraph(" "));
            
            PdfPTable footerTable = new PdfPTable(1);
            footerTable.setWidthPercentage(100);
            
            Font footerFont = FontFactory.getFont(FontFactory.HELVETICA, 9, new Color(102, 102, 102));
            Font thankYouFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 11, new Color(0, 51, 102));
            
            PdfPCell footerCell = new PdfPCell();
            footerCell.setBorder(PdfPCell.NO_BORDER);
            footerCell.addElement(new Paragraph("This is a computer-generated invoice. No signature required.", footerFont));
            footerCell.addElement(new Paragraph(" "));
            footerCell.addElement(new Paragraph("Thank you !", thankYouFont));
            footerCell.addElement(new Paragraph(" "));
            footerCell.addElement(new Paragraph("Authorized Signature: ________________________", footerFont));
            footerCell.addElement(new Paragraph(" "));
            footerCell.addElement(new Paragraph("Reiyan Institute of Technology", FontFactory.getFont(FontFactory.HELVETICA_BOLD, 9, Color.BLACK)));
            footerCell.addElement(new Paragraph("GSTIN: 12ABCDE1234F1Z0 | PAN: ABCDE1234F", footerFont));
            
            footerTable.addCell(footerCell);
            doc.add(footerTable);

            doc.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            sendError(response, "Error generating invoice: " + e.getMessage());
        }
    }

    private void generateSalaryInvoice(Document doc, Connection con, String txnId) throws Exception {
        PreparedStatement ps = con.prepareStatement(
            "SELECT s.*, t.name AS teacher_name, t.designation, t.email, t.phone " +
            "FROM salaries s " +
            "JOIN teachers t ON s.teacher_id = t.id " +
            "WHERE s.id=?"
        );
        ps.setInt(1, Integer.parseInt(txnId));
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            // Bill To section
            Font sectionFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, new Color(0, 51, 102));
            Paragraph billTo = new Paragraph("BILL TO:", sectionFont);
            doc.add(billTo);
            
            Font infoFont = FontFactory.getFont(FontFactory.HELVETICA, 11, Color.BLACK);
            
            StringBuilder teacherInfoBuilder = new StringBuilder();
            String teacherName = rs.getString("teacher_name");
            if (teacherName != null && !teacherName.trim().isEmpty()) {
                teacherInfoBuilder.append(teacherName).append("\n");
            } else {
                teacherInfoBuilder.append("Teacher ID: ").append(rs.getString("teacher_id")).append("\n");
            }
            
            if (rs.getString("designation") != null) {
                teacherInfoBuilder.append(rs.getString("designation")).append("\n");
            }
            
            // Add contact info if available
            if (rs.getString("email") != null) {
                teacherInfoBuilder.append("Email: ").append(rs.getString("email")).append("\n");
            }
            if (rs.getString("phone") != null) {
                teacherInfoBuilder.append("Phone: ").append(rs.getString("phone")).append("\n");
            }
            
            teacherInfoBuilder.append("Employee ID: ").append(rs.getString("teacher_id"));
            
            Paragraph teacherInfo = new Paragraph(teacherInfoBuilder.toString(), infoFont);
            teacherInfo.setSpacingBefore(5);
            doc.add(teacherInfo);
            doc.add(new Paragraph(" "));

            // Invoice Details Table
            PdfPTable invoiceTable = new PdfPTable(4);
            invoiceTable.setWidthPercentage(100);
            invoiceTable.setWidths(new float[]{50, 20, 15, 15});

            // Table Header
            addTableHeader(invoiceTable, new String[]{"Description", "Period", "Amount", "Status"});

            // Table Data
            Font dataFont = FontFactory.getFont(FontFactory.HELVETICA, 10, Color.BLACK);
            
            PdfPCell dataCell = new PdfPCell(new Phrase("Salary Payment - " + 
                getSafeString(rs.getString("month")) + " " + rs.getInt("year"), dataFont));
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            dataCell = new PdfPCell(new Phrase(getSafeString(rs.getString("month")) + " " + rs.getInt("year"), dataFont));
            dataCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            dataCell = new PdfPCell(new Phrase("₹ " + String.format("%,.2f", rs.getDouble("amount")), dataFont));
            dataCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            String status = getSafeString(rs.getString("status"));
            dataCell = new PdfPCell(new Phrase(status, dataFont));
            dataCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            dataCell.setPadding(6);
            dataCell.setBackgroundColor("Paid".equalsIgnoreCase(status) ? 
                new Color(212, 237, 218) : new Color(248, 215, 218));
            invoiceTable.addCell(dataCell);

            doc.add(invoiceTable);
            doc.add(new Paragraph(" "));

            // Total Amount
            addTotalAmount(doc, rs.getDouble("amount"));
        } else {
            throw new Exception("Salary record not found for ID: " + txnId);
        }
        rs.close();
        ps.close();
    }

    private void generateFeeInvoice(Document doc, Connection con, String txnId) throws Exception {
        // First, let's check what information we have in the transactions table
        String transactionQuery = "SELECT t.*, s.name AS student_name, s.course, s.semester, s.father, s.email, s.phone " +
                                 "FROM transactions t " +
                                 "LEFT JOIN students s ON t.student_id = s.student_id " +
                                 "WHERE t.id=?";
        
        PreparedStatement ps = con.prepareStatement(transactionQuery);
        ps.setInt(1, Integer.parseInt(txnId));
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            // Bill To section
            Font sectionFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, new Color(0, 51, 102));
            Paragraph billTo = new Paragraph("BILL TO:", sectionFont);
            doc.add(billTo);
            
            Font infoFont = FontFactory.getFont(FontFactory.HELVETICA, 11, Color.BLACK);
            
            StringBuilder studentInfoBuilder = new StringBuilder();
            
            // Student Name - handle null case
            String studentName = rs.getString("student_name");
            if (studentName != null && !studentName.trim().isEmpty()) {
                studentInfoBuilder.append(studentName).append("\n");
            } else {
                // If name is null, try to get from description or use student ID
                String description = rs.getString("description");
                if (description != null && description.toLowerCase().contains("fee")) {
                    studentInfoBuilder.append("Student - ").append(rs.getString("student_id")).append("\n");
                } else {
                    studentInfoBuilder.append("Student ID: ").append(rs.getString("student_id")).append("\n");
                }
            }
            
            // Course information
            if (rs.getString("course") != null) {
                studentInfoBuilder.append("Course: ").append(rs.getString("course")).append("\n");
            }
            
            // Semester information
            if (rs.getString("semester") != null && !rs.getString("semester").trim().isEmpty()) {
                studentInfoBuilder.append("Semester: ").append(rs.getString("semester")).append("\n");
            }
            
            // Father's name if available
            if (rs.getString("father") != null && !rs.getString("father").trim().isEmpty()) {
                studentInfoBuilder.append("Father: ").append(rs.getString("father")).append("\n");
            }
            
            // Contact information
            if (rs.getString("email") != null) {
                studentInfoBuilder.append("Email: ").append(rs.getString("email")).append("\n");
            }
            if (rs.getString("phone") != null) {
                studentInfoBuilder.append("Phone: ").append(rs.getString("phone")).append("\n");
            }
            
            studentInfoBuilder.append("Student ID: ").append(getSafeString(rs.getString("student_id")));
            
            Paragraph studentInfo = new Paragraph(studentInfoBuilder.toString(), infoFont);
            studentInfo.setSpacingBefore(5);
            doc.add(studentInfo);
            doc.add(new Paragraph(" "));

            // Invoice Details Table
            PdfPTable invoiceTable = new PdfPTable(4);
            invoiceTable.setWidthPercentage(100);
            invoiceTable.setWidths(new float[]{50, 20, 15, 15});

            // Table Header
            addTableHeader(invoiceTable, new String[]{"Description", "Date", "Amount", "Payment Mode"});

            // Table Data
            Font dataFont = FontFactory.getFont(FontFactory.HELVETICA, 10, Color.BLACK);
            
            String description = rs.getString("description");
            if (description == null || description.trim().isEmpty()) {
                description = "Fee Payment";
            }
            
            PdfPCell dataCell = new PdfPCell(new Phrase(description, dataFont));
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            Timestamp createdAt = rs.getTimestamp("created_at");
            String dateStr = (createdAt != null) ? 
                new SimpleDateFormat("dd MMM yyyy").format(createdAt) : "N/A";
                
            dataCell = new PdfPCell(new Phrase(dateStr, dataFont));
            dataCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            dataCell = new PdfPCell(new Phrase("₹ " + String.format("%,.2f", rs.getDouble("amount")), dataFont));
            dataCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            String paymentMode = getSafeString(rs.getString("payment_mode"));
            if (paymentMode.isEmpty()) {
                paymentMode = "Cash";
            }
            
            dataCell = new PdfPCell(new Phrase(paymentMode, dataFont));
            dataCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            dataCell.setPadding(6);
            invoiceTable.addCell(dataCell);

            doc.add(invoiceTable);
            doc.add(new Paragraph(" "));

            // Total Amount
            addTotalAmount(doc, rs.getDouble("amount"));
        } else {
            throw new Exception("Transaction record not found for ID: " + txnId);
        }
        rs.close();
        ps.close();
    }

    private void addTableHeader(PdfPTable table, String[] headers) {
        Font headerFont = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 11, Color.WHITE);
        for (String header : headers) {
            PdfPCell headerCell = new PdfPCell(new Phrase(header, headerFont));
            headerCell.setBackgroundColor(new Color(0, 51, 102));
            headerCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            headerCell.setPadding(8);
            table.addCell(headerCell);
        }
    }

    private void addTotalAmount(Document doc, double amount) throws Exception {
        PdfPTable totalTable = new PdfPTable(2);
        totalTable.setWidthPercentage(40);
        totalTable.setHorizontalAlignment(Element.ALIGN_RIGHT);
        totalTable.setWidths(new float[]{60, 40});

        PdfPCell totalLabelCell = new PdfPCell(new Phrase("TOTAL AMOUNT:", 
            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, Color.BLACK)));
        totalLabelCell.setBorder(PdfPCell.NO_BORDER);
        totalLabelCell.setPadding(6);
        totalTable.addCell(totalLabelCell);

        PdfPCell totalValueCell = new PdfPCell(new Phrase("₹ " + String.format("%,.2f", amount), 
            FontFactory.getFont(FontFactory.HELVETICA_BOLD, 12, new Color(220, 53, 69))));
        totalValueCell.setBorder(PdfPCell.NO_BORDER);
        totalValueCell.setHorizontalAlignment(Element.ALIGN_RIGHT);
        totalValueCell.setPadding(6);
        totalTable.addCell(totalValueCell);

        doc.add(totalTable);
    }

    private String getSafeString(String value) {
        return (value == null) ? "" : value.trim();
    }

    private void sendError(HttpServletResponse response, String message) throws IOException {
        response.setContentType("text/html");
        response.getWriter().println("<html><body>");
        response.getWriter().println("<h3>Error Generating Invoice</h3>");
        response.getWriter().println("<p>" + message + "</p>");
        response.getWriter().println("<a href='javascript:history.back()'>Go Back</a>");
        response.getWriter().println("</body></html>");
    }
}