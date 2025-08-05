<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String msg = request.getParameter("message");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Booking Confirmation</title>

  <style>
    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-image: linear-gradient(rgba(255,255,255,0.4), rgba(255,255,255,0.4)), url('images/rail-1.png');
      background-size: cover;
      background-position: center;
      margin: 0;
      padding: 0;
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
    }

    .container {
      background-color: rgba(0, 0, 0, 0.75);
      color: #fff;
      padding: 40px;
      border-radius: 12px;
      max-width: 600px;
      width: 90%;
      text-align: center;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.4);
    }

    .success-icon {
      font-size: 48px;
      color: #28a745;
      margin-bottom: 10px;
      animation: pop 0.4s ease-in-out;
    }

    @keyframes pop {
      0% { transform: scale(0.5); opacity: 0; }
      100% { transform: scale(1); opacity: 1; }
    }

    h2 {
      font-size: 28px;
      margin-bottom: 10px;
      color: #28a745;
    }

    p {
      font-size: 16px;
      margin-bottom: 30px;
    }

    a {
      display: inline-block;
      margin: 10px 8px;
      padding: 10px 18px;
      font-size: 15px;
      background-color: #007bff;
      color: white;
      text-decoration: none;
      border-radius: 6px;
      cursor: pointer;
      transition: background 0.3s ease;
    }

    a:hover {
      background-color: #0056b3;
    }
  </style>
</head>
<body>

<div class="container">
  <div class="success-icon">✔</div>
  <h2>Booking Confirmed!</h2>
  <p><%= (msg != null ? msg : "Your ticket has been successfully booked.") %></p>
  <%
    String passengerName = (String) request.getAttribute("passengerName");
    String trainName = (String) request.getAttribute("trainName");
    String source = (String) request.getAttribute("source");
    String destination = (String) request.getAttribute("destination");
    String journeyDate = String.valueOf(request.getAttribute("journeyDate"));
    String gender = (String) request.getAttribute("gender");
    String age = String.valueOf(request.getAttribute("age"));
    String seats = String.valueOf(request.getAttribute("seatsRequested"));
    String totalFare = String.valueOf(request.getAttribute("totalFare"));
  %>

  <h3>Booking Details</h3>
  <p><strong>Passenger Name:</strong> <%= passengerName %></p>
  <p><strong>Gender:</strong> <%= gender %></p>
  <p><strong>Age:</strong> <%= age %></p>
  <p><strong>Train Name:</strong> <%= trainName %></p>
  <p><strong>Route:</strong> <%= source %> → <%= destination %></p>
  <p><strong>Journey Date:</strong> <%= journeyDate %></p>
  <p><strong>Seats Booked:</strong> <%= seats %></p>
  <p><strong>Total Fare:</strong> ₹<%= totalFare %></p>

  <!-- Buttons -->
  <a href="dashboard.jsp">Go to Dashboard</a>
  <a href="search.jsp">Book Another Ticket</a>
</div>

</body>
</html>
