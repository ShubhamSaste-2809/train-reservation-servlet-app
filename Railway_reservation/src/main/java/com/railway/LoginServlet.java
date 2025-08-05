package com.railway;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        long start = System.currentTimeMillis(); // Start timing (optional)

        try (Connection con = DBConnect.getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "SELECT id FROM users WHERE email = ? AND password = ?"
            );
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                
                int userId = rs.getInt("id");
                HttpSession session = request.getSession();
                session.setAttribute("userid", userId);
                session.setAttribute("userEmail", email); // Optional
                response.sendRedirect("dashboard.jsp");
            } else {
               
                response.sendRedirect("login.jsp?error=true");
            }

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=db");
        } catch (Exception e1) {
			// TODO Auto-generated catch block
			e1.printStackTrace();
		}

        long end = System.currentTimeMillis(); // End timing
        System.out.println("Login processing time: " + (end - start) + "ms");
    }
}
