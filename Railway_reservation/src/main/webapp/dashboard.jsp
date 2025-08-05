<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page import="java.sql.Connection,java.sql.DriverManager,java.sql.PreparedStatement,java.sql.ResultSet" %>
<%
    Integer userId = (Integer) session.getAttribute("userid");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String userEmail = (String) session.getAttribute("userEmail");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>User Dashboard - Railway Reservation System</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: url('images/railway.jpg') no-repeat center center fixed;
            background-size: cover;
            position: relative;
            min-height: 100vh;
            color: #fff;
        }

        .navbar {
            background-color: #007BFF;
            color: white;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar h1 {
            margin: 0;
            font-size: 22px;
        }
        .navbar a {
            color: white;
            text-decoration: none;
            font-weight: bold;
            font-size: 16px;
        }

        .container {
            max-width: 800px;
            margin: 40px auto;
            background: rgba(255, 255, 255, 0.85);
            padding: 40px 50px;
            border-radius: 10px;
            box-shadow: 0 6px 16px rgba(0,0,0,0.1);
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }

        .welcome {
            text-align: center;
            margin-bottom: 30px;
            color: #444;
            font-size: 18px;
        }

        form {
            display: flex;
            flex-direction: column;
            max-width: 500px;
            margin: 0 auto 40px auto;
        }

        label {
            font-weight: bold;
            margin-bottom: 5px;
            color: #555;
        }

        input[type="text"] {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 15px;
        }

        input[type="submit"] {
            background-color: #28a745;
            color: white;
            border: none;
            padding: 12px;
            font-size: 16px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }

        .section {
            margin-top: 40px;
        }

        .section-title {
            font-size: 20px;
            color: #333;
            border-bottom: 2px solid #007BFF;
            padding-bottom: 6px;
            margin-bottom: 20px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
            text-align: center;
        }

        .links {
            display: flex;
            justify-content: center;
            gap: 30px;
            margin-bottom: 40px;
        }

        .links a {
            background-color: #007BFF;
            color: white;
            padding: 14px 25px;
            border-radius: 8px;
            font-weight: bold;
            text-decoration: none;
            transition: background-color 0.3s ease;
        }

        .links a:hover {
            background-color: #0056b3;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
            color: #333;
        }

        th, td {
            padding: 10px;
            border: 1px solid #ccc;
        }

        th {
            background-color: #f0f0f0;
        }

        .footer {
            text-align: center;
            margin-top: 60px;
            color: #999;
            font-size: 14px;
        }
 
    </style>
</head>
<body>

    <div class="navbar">
    <h1>Railway Reservation System</h1>
    <div>
        <a href="index.jsp" style="margin-right: 20px;">Home</a>
        <a href="logout.jsp">Logout</a>
    </div>
</div>

    <div class="container">
        <h2>User Dashboard</h2>

        <div class="welcome">
            Welcome, <strong><%= (userEmail != null) ? userEmail : "User" %></strong>!
        </div>

        <!-- Search Train Form -->
        <div class="section">
            <div class="section-title">Search for Trains</div>
            <form action="search.jsp" method="get">

                <label for="source">Source Station:</label>
                <input type="text" id="source" name="source" placeholder="e.g. Delhi" required>

                <label for="destination">Destination Station:</label>
                <input type="text" id="destination" name="destination" placeholder="e.g. Mumbai" required>

                <input type="submit" value="Search Trains">
            </form>
        </div>

        <!-- View Trains Only -->
        <div class="section">
            <div class="section-title">Available Trains</div>
            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/railway", "root", "root");
                    PreparedStatement ps = con.prepareStatement("SELECT * FROM trains ORDER BY date ASC");
                    ResultSet rs = ps.executeQuery();
            %>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Source</th>
                    <th>Destination</th>
                    <th>Date</th>
                    <th>Seats</th>
                    <th>Fare</th>
                </tr>
            <%
                while (rs.next()) {
            %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("source") %></td>
                    <td><%= rs.getString("destination") %></td>
                    <td><%= rs.getDate("date") %></td>
                    <td><%= rs.getInt("seats") %></td>
                    <td><%= rs.getInt("Fare") %></td>
                </tr>
            <%
                }
                rs.close();
                ps.close();
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='6'>Error loading trains.</td></tr>");
                e.printStackTrace();
            }
            %>
            </table>
        </div>

        <!-- Placeholder for Bookings -->
        <div class="section">
            <div class="section-title">Upcoming Bookings</div>
            <p style="text-align:center; color:#666;">You have no upcoming bookings yet.</p>
        </div>

        <div class="footer">
            &copy; 2025 Railway Reservation System
        </div>
    </div>

</body>
</html>
