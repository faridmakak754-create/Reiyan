package p1;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;


@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    String url = "jdbc:mysql://localhost:3306/reiyan";
    String dbUsername = "root";
    String dbPassword = "system";

    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet res = null;

    public void init() {
    	try
		{
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("Driver load success");
		}
		catch(Exception e)
		{
			System.out.println("Driver load failed");
		}
		
		//connection 
		try
		{
			con=DriverManager.getConnection(url,dbUsername,dbPassword);
			System.out.println("Connection success");
		}
		catch(Exception e)
		{
			System.out.println("Connection failed");
		}
	}

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        /*if(username.equals("Farid") && password.equals("321"))
		{
			HttpSession session=request.getSession();
			session.setAttribute("username", username);
			session.setAttribute("password", password);
			
			RequestDispatcher rd=request.getRequestDispatcher("Datafetch");
			rd.forward(request, response);
		}
		else
		{
			response.sendRedirect("index.html");
		}*/
    
        
       try {
        pstmt = con.prepareStatement("SELECT * FROM ADMIN WHERE username=? AND password=?");
        pstmt.setString(1, username);
        pstmt.setString(2, password);
        res = pstmt.executeQuery();

        if (res.next()) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("password", password);

           RequestDispatcher rd = request.getRequestDispatcher("Datafetch");
           rd.forward(request, response);
            
           
        } else {
            response.sendRedirect("index.jsp");
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.getWriter().println("Login failed: " + e.getMessage());
    }
		

       
    }
}
