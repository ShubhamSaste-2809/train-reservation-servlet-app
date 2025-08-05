package com.railway;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/DeleteTrainServlet")
public class DeleteTrainServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Session check
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminId") == null) {
            response.sendRedirect("adminLogin.jsp?error=unauthorized");
            return;
        }

        // ✅ Validate train ID
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect("admin_dashboard.jsp?error=Missing+train+ID");
            return;
        }

        try {
            int trainId = Integer.parseInt(idStr.trim());

            Connection con = DBConnect.getConnection();
            PreparedStatement ps = con.prepareStatement("DELETE FROM trains WHERE id = ?");
            ps.setInt(1, trainId);

            int deleted = ps.executeUpdate();

            ps.close();
            con.close();

            if (deleted > 0) {
                response.sendRedirect("admin_dashboard.jsp?msg=Train+deleted+successfully");
            } else {
                response.sendRedirect("admin_dashboard.jsp?error=Train+not+found");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("admin_dashboard.jsp?error=Invalid+train+ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin_dashboard.jsp?error=Error+deleting+train");
        }
    }
}
