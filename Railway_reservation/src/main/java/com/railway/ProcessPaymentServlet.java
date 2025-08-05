package com.railway;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class ProcessPaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userid");

        // Get parameters from request
        String trainIdStr = request.getParameter("trainId");
        String trainName = request.getParameter("trainName");  // you might not use trainName here but keeping as per your original
        String source = request.getParameter("source");        // same for source
        String destination = request.getParameter("destination"); // same for destination
        String journeyDateStr = request.getParameter("journeyDate");

        String passengerName = request.getParameter("passengerName");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String seatsStr = request.getParameter("seats");
        String totalFareStr = request.getParameter("totalFare");

        // Parse numeric and date values
        int trainId = Integer.parseInt(trainIdStr);
        int age = Integer.parseInt(ageStr);
        int seats = Integer.parseInt(seatsStr);
        double totalFare = Double.parseDouble(totalFareStr);
        java.sql.Date journeyDate = null;
        if (journeyDateStr != null && !journeyDateStr.isEmpty()) {
            journeyDate = java.sql.Date.valueOf(journeyDateStr);
        }

        // Fake payment validation
        String cardNumber = request.getParameter("cardNumber");
        String expiryDate = request.getParameter("expiryDate");
        String cvv = request.getParameter("cvv");

        if (cardNumber == null || cardNumber.length() != 16 || cvv == null || cvv.length() != 3) {
            request.setAttribute("errorMessage", "Invalid payment details.");
            RequestDispatcher rd = request.getRequestDispatcher("payment.jsp");
            rd.forward(request, response);
            return;
        }

        try (Connection con = DBConnect.getConnection()) {

            // Double check seat availability (avoid race conditions)
            PreparedStatement trainStmt = con.prepareStatement("SELECT seats FROM trains WHERE id = ?");
            trainStmt.setInt(1, trainId);
            ResultSet rs = trainStmt.executeQuery();

            if (!rs.next()) {
                request.setAttribute("errorMessage", "Train not found.");
                RequestDispatcher rd = request.getRequestDispatcher("payment.jsp");
                rd.forward(request, response);
                return;
            }

            int availableSeats = rs.getInt("seats");
            rs.close();
            trainStmt.close();

            if (seats > availableSeats) {
                request.setAttribute("errorMessage", "Sorry, only " + availableSeats + " seats available.");
                RequestDispatcher rd = request.getRequestDispatcher("payment.jsp");
                rd.forward(request, response);
                return;
            }

            // Insert booking record
            PreparedStatement bookingStmt = con.prepareStatement(
                "INSERT INTO bookings (user_id, train_id, passenger_name, age, gender, seats, fare, booking_date) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP)"
            );

            bookingStmt.setInt(1, userId);
            bookingStmt.setInt(2, trainId);
            bookingStmt.setString(3, passengerName);
            bookingStmt.setInt(4, age);
            bookingStmt.setString(5, gender);
            bookingStmt.setInt(6, seats);
            bookingStmt.setDouble(7, totalFare);

            int inserted = bookingStmt.executeUpdate();
            bookingStmt.close();

            if (inserted > 0) {
                // Update train seats
                PreparedStatement updateStmt = con.prepareStatement("UPDATE trains SET seats = seats - ? WHERE id = ?");
                updateStmt.setInt(1, seats);
                updateStmt.setInt(2, trainId);
                updateStmt.executeUpdate();
                updateStmt.close();

                // Set booking details as request attributes for confirmation.jsp
                request.setAttribute("passengerName", passengerName);
                request.setAttribute("gender", gender);
                request.setAttribute("age", age);
                request.setAttribute("seats", seats);
                request.setAttribute("trainName", trainName);
                request.setAttribute("source", source);
                request.setAttribute("destination", destination);
                request.setAttribute("journeyDate", journeyDate);
                request.setAttribute("totalFare", totalFare);

                // Forward to confirmation.jsp
                RequestDispatcher rd = request.getRequestDispatcher("confirmation.jsp");
                rd.forward(request, response);
            } else {
                request.setAttribute("errorMessage", "Booking failed after payment.");
                RequestDispatcher rd = request.getRequestDispatcher("payment.jsp");
                rd.forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("payment.jsp");
            rd.forward(request, response);
        }
    }
}
