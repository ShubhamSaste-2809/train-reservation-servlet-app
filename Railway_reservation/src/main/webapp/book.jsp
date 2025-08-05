<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.text.SimpleDateFormat" %>
<%@ page import="com.railway.Train" %>
<%
    Integer userId = (Integer) session.getAttribute("userid");
    if (userId == null) response.sendRedirect("login.jsp");

    String trainIdStr = request.getParameter("trainId");
    Train tr = null;
    String err = null, msg = request.getParameter("message");

    if (trainIdStr != null) {
        try {
            int tid = Integer.parseInt(trainIdStr);
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/railway","root","root")) {
                PreparedStatement ps = con.prepareStatement(
                  "SELECT * FROM trains WHERE id=?");
                ps.setInt(1, tid);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    tr = new Train();
                    tr.setId(rs.getInt("id"));
                    tr.setName(rs.getString("name"));
                    tr.setSource(rs.getString("source"));
                    tr.setDestination(rs.getString("destination"));
                    tr.setDate(rs.getDate("date"));
                    tr.setSeats(rs.getInt("seats"));
                    tr.setFare(rs.getDouble("fare"));
                } else err = "Invalid train selected.";
            }
        } catch(Exception e){ e.printStackTrace(); err="Error loading train."; }
    } else err = "No train selected.";

%>
<html>
<head>
<meta charset="UTF-8">
  <style>
  body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-image: url('images/rail3.jpg');
    background-size: cover;
    background-repeat: no-repeat;
    background-attachment: fixed;
    background-position: center;
    position: relative;
    min-height: 100vh;
  }

  /* Overlay for better readability */
  body::before {
    content: '';
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background: rgba(0, 0, 0, 0.5);
    z-index: -1;
  }

  .box {
    max-width: 550px;
    margin: 60px auto;
    padding: 30px;
    background-color: rgba(255, 255, 255, 0.95);
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.3);
  }

  h2 {
    color: #007bff;
    margin-bottom: 20px;
  }

  label {
    font-weight: bold;
    margin-top: 10px;
  }

  input, select {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    margin-bottom: 15px;
    border-radius: 5px;
    border: 1px solid #ccc;
  }

  .fare {
    font-weight: bold;
    font-size: 1.1em;
    color: #28a745;
    margin-bottom: 20px;
  }

  .btn {
    width: 100%;
    padding: 12px;
    background: #28a745;
    color: #fff;
    border: none;
    font-size: 16px;
    border-radius: 5px;
    cursor: pointer;
    transition: background 0.3s ease;
  }

  .btn:hover {
    background: #218838;
  }

  .error {
    color: #dc3545;
    font-weight: bold;
  }

  .success {
    color: #28a745;
    font-weight: bold;
  }

  a {
    display: inline-block;
    margin-top: 15px;
    color: #007bff;
    text-decoration: none;
  }

  a:hover {
    text-decoration: underline;
  }
</style>

  <script>
  function uf() {
    let fp = <%= (tr!=null?tr.getFare():0) %>;
    let s = parseInt(document.getElementById("seats").value||0);
    document.getElementById("tf").innerText = "Total Fare: ₹" + (fp*s).toFixed(2);
  }
  window.onload=uf;
  </script>
</head>
<body>
  <div class="box">
    <h2>Book Ticket</h2>
    <% if (err!=null) { %>
      <p class="error"><%= err %></p>
      <p><a href="search.jsp">← Back to Search</a></p>
    <% } else { %>
      <% if (msg != null) { %><p class="success"><%= msg %></p><% } %>
      <p><strong><%= tr.getName() %></strong><br>
        <%= tr.getSource() %> → <%= tr.getDestination() %> |
        Date: <%= new SimpleDateFormat("dd MMM yyyy").format(tr.getDate()) %><br>
        Available Seats: <%= tr.getSeats() %><br>
        Fare per seat: ₹<%= String.format("%.2f", tr.getFare()) %></p>

      <form action="BookTicketServlet" method="post">
        <input type="hidden" name="trainId" value="<%= tr.getId() %>">
        <label>Passenger Name<input name="passengerName" required></label>
        <label>Age<input name="age" type="number" min="1" required></label>
        <label>Gender<select name="gender" required>
          <option>Male</option><option>Female</option><option>Other</option>
        </select></label>
        <label>Seats<input id="seats" name="seats" type="number" min="1" max="<%= tr.getSeats() %>" oninput="uf()" required></label>
        <p class="fare" id="tf">Total Fare: ₹0.00</p>
        <button class="btn" type="submit">Confirm Booking</button>
      </form>
      <p><a href="search.jsp?source=<%= tr.getSource() %>&destination=<%= tr.getDestination() %>"> Back to Search</a></p>
    <% } %>
  </div>
</body>
</html>
