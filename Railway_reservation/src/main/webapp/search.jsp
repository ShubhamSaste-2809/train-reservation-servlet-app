<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*, java.util.*, com.railway.Train" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
    Integer userId = (Integer) session.getAttribute("userid");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String src = request.getParameter("source");
    String dst = request.getParameter("destination");
    

    List<Train> results = new ArrayList<>();
    if (src != null && dst != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/railway","root","root")) {
                PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM trains WHERE LOWER(TRIM(source)) = LOWER(TRIM(?)) AND LOWER(TRIM(destination)) = LOWER(TRIM(?)) ORDER BY date ASC");
                ps.setString(1, src);
                ps.setString(2, dst);
                ResultSet rs = ps.executeQuery();
                while (rs.next()) {
                    Train t = new Train();
                    t.setId(rs.getInt("id"));
                    t.setName(rs.getString("name"));
                    t.setSource(rs.getString("source"));
                    t.setDestination(rs.getString("destination"));
                    t.setDate(rs.getDate("date"));
                    t.setSeats(rs.getInt("seats"));
                    t.setFare(rs.getDouble("fare"));
                    results.add(t);
                }
                out.println("<p>DEBUG: Found " + results.size() + " trains</p>");
                rs.close();
                ps.close();
            }
        } catch(Exception e){ 
            e.printStackTrace(new java.io.PrintWriter(out));
        }
    }
%>
<!-- HTML form and table code as before -->

<html>
<head>
<meta charset="UTF-8">
  <style>
  * {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
  }

  body {
  font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  background:  linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)),
    url('images/rail-1.png') no-repeat center center fixed;
  background-size: cover;
  padding: 40px;
  color: #333;
}

  h2 {
    color: white;
    margin-bottom: 20px;
  }

  form {
  background: rgba(255, 255, 255, 0.85); /* semi-transparent white */
  padding: 20px 25px;
  border-radius: 8px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  align-items: center;
}


  label {
    flex: 1;
    min-width: 150px;
    font-weight: 500;
  }

  input {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #ccc;
    border-radius: 4px;
    font-size: 14px;
    margin-top: 6px;
  }

  button[type="submit"] {
    background-color: #007bff;
    color: white;
    padding: 10px 18px;
    font-size: 14px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background 0.3s ease;
  }

  button[type="submit"]:hover {
    background-color: #0056b3;
  }

  table {
  width: 100%;
  margin-top: 30px;
  border-collapse: collapse;
  background: rgba(255, 255, 255, 0.85); /* semi-transparent white */
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
  border-radius: 8px;
  overflow: hidden;
}


  th, td {
    padding: 14px 16px;
    text-align: center;
    border-bottom: 1px solid #eaeaea;
  }

  th {
    background-color: #007bff;
    color: white;
    font-weight: 600;
    text-transform: uppercase;
    font-size: 13px;
  }

  td {
    font-size: 14px;
    color: #333;
  }

  tr:hover {
    background-color: #f1f8ff;
  }

  .btn {
    padding: 8px 14px;
    background-color: #28a745;
    color: white;
    font-size: 14px;
    text-decoration: none;
    border-radius: 4px;
    transition: background 0.3s ease;
  }

  .btn:hover {
    background-color: #218838;
  }

  a {
    color: white;
    text-decoration: none;
    transition: color 0.2s ease;
  }

  a:hover {
    color: #0056b3;
  }

  p {
    margin-top: 20px;
    font-size: 15px;
  }

  @media (max-width: 768px) {
    form {
      flex-direction: column;
      gap: 15px;
    }

    label {
      width: 100%;
    }

    input {
      width: 100%;
    }

    table {
      font-size: 13px;
    }

    th, td {
      padding: 10px;
    }

    .btn {
      padding: 6px 10px;
      font-size: 13px;
    }
  }
</style>

</head>
<body>
  <h2>Search Trains</h2>
  <form method="get" action="search.jsp">
    <label>From:
      <input name="source" value="<%= src==null?"":src %>" required>
    </label>
    <label>To:
      <input name="destination" value="<%= dst==null?"":dst %>" required>
    </label>
    <button type="submit">Search</button>
  </form>

  <% if (src != null && dst != null) { %>
    <% if (results.isEmpty()) { %>
      <p>No trains found from <strong><%= src %></strong> to <strong><%= dst %></strong>.</p>
    <% } else { %>
      <table>
        <tr>
          <th>ID</th><th>Name</th><th>Date</th><th>Seats</th><th>Fare</th><th>Book</th>
        </tr>
        <% for (Train t : results) { %>
          <tr>
            <td><%= t.getId() %></td>
            <td><%= t.getName() %></td>
            <td><%= new SimpleDateFormat("dd MMM yyyy").format(t.getDate()) %></td>
            <td><%= t.getSeats() %></td>
            <td>₹<%= String.format("%.2f", t.getFare()) %></td>
            <td><a class="btn" href="book.jsp?trainId=<%= t.getId() %>">Book Now</a></td>
          </tr>
        <% } %>
      </table>
    <% } %>
  <% } %>

  <p><a href="dashboard.jsp">Back to Dashboard</a></p>
</body>
</html>
