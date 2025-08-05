package com.railway;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateTrainServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Admin session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("adminLogin.jsp?error=unauthorized");
            return;
        }

        // Read form parameters
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String date = request.getParameter("date");
        String seatsStr = request.getParameter("seats");

        // Validate parameters presence
        if (idStr == null || name == null || source == null || destination == null || date == null || seatsStr == null ||
            idStr.isEmpty() || name.isEmpty() || source.isEmpty() || destination.isEmpty() || date.isEmpty() || seatsStr.isEmpty()) {
            response.sendRedirect("admin_dashboard.jsp?error=Missing+form+parameters");
            return;
        }

        try {
            int id = Integer.parseInt(idStr.trim());
            int seats = Integer.parseInt(seatsStr.trim());

            // Validate seats positive (optional)
            if (seats < 0) {
                response.sendRedirect("admin_dashboard.jsp?error=Seats+cannot+be+negative");
                return;
            }

            // Parse date - expecting yyyy-MM-dd format from input type="date"
            java.sql.Date travelDate = java.sql.Date.valueOf(date.trim());

            // Get DB connection
            Connection con = DBConnect.getConnection();

            String sql = "UPDATE trains SET name = ?, source = ?, destination = ?, date = ?, seats = ? WHERE id = ?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name.trim());
            ps.setString(2, source.trim());
            ps.setString(3, destination.trim());
            ps.setDate(4, travelDate);
            ps.setInt(5, seats);
            ps.setInt(6, id);

            int updated = ps.executeUpdate();

            ps.close();
            con.close();

            if (updated > 0) {
                response.sendRedirect("admin_dashboard.jsp?msg=Train+updated+successfully");
            } else {
                // No train found with this ID
                response.sendRedirect("admin_dashboard.jsp?error=Train+not+found");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Invalid+number+format");
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Invalid+date+format");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Database+error");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Unexpected+error");
        }
    }
}
