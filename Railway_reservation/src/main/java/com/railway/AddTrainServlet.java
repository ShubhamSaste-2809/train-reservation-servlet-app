package com.railway;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AddTrainServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String date = request.getParameter("date"); // format: yyyy-MM-dd
        int seats = Integer.parseInt(request.getParameter("seats"));

        try (Connection con = DBConnect.getConnection()) {
            String sql = "INSERT INTO trains (name, source, destination, date, seats) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, name);
            ps.setString(2, source);
            ps.setString(3, destination);
            ps.setDate(4, java.sql.Date.valueOf(date));
            ps.setInt(5, seats);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("admin_dashboard.jsp?msg=Train added successfully.");
            } else {
                response.sendRedirect("admin_dashboard.jsp?error=Failed to add train.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Something went wrong.");
        }
    }
}
