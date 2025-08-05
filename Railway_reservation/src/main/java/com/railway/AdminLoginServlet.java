package com.railway;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        long start = System.currentTimeMillis();

        try {
            // Debug: Print input
            System.out.println("Admin login attempt: " + username);

            // Connect to DB
            Connection con = DBConnect.getConnection();
            if (con == null) {
                System.out.println("DB Connection failed!");
                response.sendRedirect("adminLogin.jsp?error=connection");
                return;
            }

            // Prepare SQL
            String sql = "SELECT id FROM administrators WHERE username = ? AND password = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, username);
            ps.setString(2, password);

            // Execute query
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                int adminId = rs.getInt("id");

                // Set session
                HttpSession session = request.getSession();
                session.setAttribute("adminId", adminId);
                session.setAttribute("adminUsername", username);

                // Redirect to dashboard
                response.sendRedirect("admin_dashboard.jsp");
                System.out.println("Admin login successful. ID: " + adminId);
            } else {
                System.out.println("Invalid admin credentials.");
                response.sendRedirect("adminLogin.jsp?error=invalid");
            }

            con.close();

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("adminLogin.jsp?error=sql");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("adminLogin.jsp?error=unknown");
        }

        long end = System.currentTimeMillis();
        System.out.println("Admin login time: " + (end - start) + "ms");
    }
}
