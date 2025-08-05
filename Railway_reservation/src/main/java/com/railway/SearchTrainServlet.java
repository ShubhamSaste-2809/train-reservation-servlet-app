package com.railway;

import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;
import java.util.*;

public class SearchTrainServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");

        List<Train> trainList = new ArrayList<>();

        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(
            		 "SELECT * FROM trains WHERE LOWER(source)=LOWER(?) AND LOWER(destination)=LOWER(?)")) {

            ps.setString(1, source);
            ps.setString(2, destination);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Train train = new Train();
                train.setId(rs.getInt("id"));
                train.setName(rs.getString("name"));
                train.setSource(rs.getString("source"));
                train.setDestination(rs.getString("destination"));
                train.setDate(rs.getDate("date"));
                train.setSeats(rs.getInt("seats"));
                trainList.add(train);
            }

            rs.close();
            request.setAttribute("trainList", trainList);
            RequestDispatcher rd = request.getRequestDispatcher("book.jsp"); 
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Error fetching train data: " + e.getMessage());
            RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
            rd.forward(request, response);
        }
    }
}
