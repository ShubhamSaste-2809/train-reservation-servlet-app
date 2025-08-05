<%@ page import="java.sql.*,com.railway.DBConnect" %>
<%
    String idStr = request.getParameter("id");
    if (idStr == null) {
        response.sendRedirect("TrainList.jsp");
        return;
    }
    int id = Integer.parseInt(idStr);

    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

    String name = "";
    String source = "";
    String destination = "";
    String date = "";
    int seats = 0;

    try {
        con = DBConnect.getConnection();
        ps = con.prepareStatement("SELECT * FROM trains WHERE id = ?");
        ps.setInt(1, id);
        rs = ps.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            source = rs.getString("source");
            destination = rs.getString("destination");
            date = rs.getDate("date").toString();
            seats = rs.getInt("seats");
        } else {
            response.sendRedirect("TrainList.jsp?error=Train not found");
            return;
        }
    } catch(Exception e) {
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    } finally {
        if(rs!=null) try { rs.close(); } catch(Exception e) {}
        if(ps!=null) try { ps.close(); } catch(Exception e) {}
        if(con!=null) try { con.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Train</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f8ff;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
        }
        .container {
            background: white;
            margin-top: 60px;
            padding: 30px 40px;
            border-radius: 10px;
            box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
            width: 400px;
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        label {
            display: block;
            margin-bottom: 6px;
            font-weight: 600;
            color: #555;
        }
        input[type="text"],
        input[type="date"],
        input[type="number"] {
            width: 100%;
            padding: 10px 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
            box-sizing: border-box;
            transition: border-color 0.3s ease;
        }
        input[type="text"]:focus,
        input[type="date"]:focus,
        input[type="number"]:focus {
            border-color: #007BFF;
            outline: none;
        }
        input[type="submit"] {
            width: 100%;
            background-color: #007BFF;
            color: white;
            border: none;
            padding: 14px;
            font-size: 16px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s ease;
        }
        input[type="submit"]:hover {
            background-color: #0056b3;
        }
        a {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #007BFF;
            font-weight: 600;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Edit Train</h2>
        <form action="${pageContext.request.contextPath}/UpdateTrainServlet" method="post">
            <input type="hidden" name="id" value="<%= id %>" />
            
            <label for="name">Train Name:</label>
            <input type="text" id="name" name="name" value="<%= name %>" required />
            
            <label for="source">Source:</label>
            <input type="text" id="source" name="source" value="<%= source %>" required />
            
            <label for="destination">Destination:</label>
            <input type="text" id="destination" name="destination" value="<%= destination %>" required />
            
            <label for="date">Date:</label>
            <input type="date" id="date" name="date" value="<%= date %>" required />
            
            <label for="seats">Seats:</label>
            <input type="number" id="seats" name="seats" value="<%= seats %>" required />
            
            <input type="submit" value="Update Train" />
        </form>
        <a href="admin_dashboard.jsp">Back to admin dashboard</a>
    </div>
</body>
</html>

