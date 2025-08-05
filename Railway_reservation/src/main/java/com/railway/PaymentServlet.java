package com.railway;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class PaymentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Integer userId = (Integer) session.getAttribute("userid");
        BookingDetails b = (BookingDetails) session.getAttribute("tempBooking");

        if (userId == null || b == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        try (Connection con = DBConnect.getConnection()) {
            // Insert booking
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings (user_id, train_id, passenger_name, age, gender, seats, fare, booking_date) VALUES (?, ?, ?, ?, ?, ?, ?, NOW())"
            );
            ps.setInt(1, userId);
            ps.setInt(2, b.trainId);
            ps.setString(3, b.passengerName);
            ps.setInt(4, b.age);
            ps.setString(5, b.gender);
            ps.setInt(6, b.seats);
            ps.setDouble(7, b.totalFare);
            ps.executeUpdate();

            // Update seat count
            PreparedStatement update = con.prepareStatement("UPDATE trains SET seats = seats - ? WHERE id = ?");
            update.setInt(1, b.seats);
            update.setInt(2, b.trainId);
            update.executeUpdate();

            // Clean up
            session.removeAttribute("tempBooking");

            // Redirect to confirmation
            res.sendRedirect("confirmation.jsp?message=Booking+successful");
        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("error.jsp?msg=Booking+failed");
        }
    }
}

