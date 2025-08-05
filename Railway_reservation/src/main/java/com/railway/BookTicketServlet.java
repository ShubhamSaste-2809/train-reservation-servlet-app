package com.railway;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class BookTicketServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userid");

        // Get form inputs
        String trainIdStr = request.getParameter("trainId");
        String passengerName = request.getParameter("passengerName");
        String gender = request.getParameter("gender");
        String ageStr = request.getParameter("age");
        String seatsStr = request.getParameter("seats");

        // Input validation
        if (trainIdStr == null || passengerName == null || gender == null || ageStr == null || seatsStr == null ||
                trainIdStr.isEmpty() || passengerName.isEmpty() || gender.isEmpty() || ageStr.isEmpty() || seatsStr.isEmpty()) {
            request.setAttribute("errorMessage", "All booking fields are required.");
            RequestDispatcher rd = request.getRequestDispatcher("book.jsp");
            rd.forward(request, response);
            return;
        }

        int trainId = Integer.parseInt(trainIdStr);
        int age = Integer.parseInt(ageStr);
        int seatsRequested = Integer.parseInt(seatsStr);

        try (Connection con = DBConnect.getConnection()) {

            // Step 1: Get seat availability and fare + train info
            PreparedStatement trainStmt = con.prepareStatement(
                "SELECT name, source, destination, date, seats, fare FROM trains WHERE id = ?");
            trainStmt.setInt(1, trainId);
            ResultSet rs = trainStmt.executeQuery();

            if (!rs.next()) {
                request.setAttribute("errorMessage", "Train not found.");
                RequestDispatcher rd = request.getRequestDispatcher("book.jsp?trainId=" + trainId);
                rd.forward(request, response);
                return;
            }

            int availableSeats = rs.getInt("seats");
            double farePerSeat = rs.getDouble("fare");
            String trainName = rs.getString("name");
            String source = rs.getString("source");
            String destination = rs.getString("destination");
            java.sql.Date journeyDate = rs.getDate("date");
            rs.close();
            trainStmt.close();

            if (seatsRequested > availableSeats) {
                request.setAttribute("errorMessage", "Only " + availableSeats + " seats available.");
                RequestDispatcher rd = request.getRequestDispatcher("book.jsp?trainId=" + trainId);
                rd.forward(request, response);
                return;
            }

            double totalFare = farePerSeat * seatsRequested;

            // Forward all booking info to payment.jsp via request attributes
            request.setAttribute("trainId", trainId);
            request.setAttribute("trainName", trainName);
            request.setAttribute("source", source);
            request.setAttribute("destination", destination);
            request.setAttribute("journeyDate", journeyDate);
            request.setAttribute("availableSeats", availableSeats);
            request.setAttribute("farePerSeat", farePerSeat);
            request.setAttribute("passengerName", passengerName);
            request.setAttribute("age", age);
            request.setAttribute("gender", gender);
            request.setAttribute("seatsRequested", seatsRequested);
            request.setAttribute("totalFare", totalFare);

            RequestDispatcher rd = request.getRequestDispatcher("payment.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("book.jsp?trainId=" + trainIdStr);
            rd.forward(request, response);
        }
    }
}
