<%@ page import="java.sql.*, java.util.*" %>
<%@ page session="true" %>
<%
    String adminUser = (String) session.getAttribute("adminUsername");
    if (adminUser == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - Railway</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f7f9;
        }

        .header {
            background-color: #4A90E2;
            padding: 20px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h2 {
            margin: 0;
            padding: 20px;
        }

        .tabs {
            display: flex;
            background: #ffffff;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .tab {
            padding: 15px 30px;
            cursor: pointer;
            border-bottom: 3px solid transparent;
        }

        .tab.active {
            border-bottom: 3px solid #4A90E2;
            font-weight: bold;
            background-color: #f0f8ff;
        }

        .content {
            padding: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #fff;
        }

        table, th, td {
            border: 1px solid #ddd;
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #f5f5f5;
        }

        .action-btn {
            padding: 6px 12px;
            margin: 0 4px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .edit-btn {
            background-color: #ffc107;
            color: white;
        }

        .delete-btn {
            background-color: #dc3545;
            color: white;
        }

        .form-container {
            background: #fff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            max-width: 600px;
        }

        .form-container input, .form-container button {
            width: 100%;
            margin: 10px 0;
            padding: 12px;
            font-size: 16px;
        }

        .form-container button {
            background-color: #28a745;
            border: none;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        .logout-btn {
            background-color: #ff4b2b;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            color: white;
            font-weight: bold;
        }
        .header {
    position: relative;
    padding: 10px;
    background-color: #333;
    color: white;
     display: flex;
    justify-content: space-between;
    align-items: center;
    
}

.header-buttons {
    position: absolute;
    top: 25x;
    right: 10px;
    display: flex;
    gap: 10px;
}

.btn {
    padding: 8px 15px;
    background-color: #007BFF;
    color: white;
    text-decoration: none;
    border-radius: 5px;
    font-weight: bold;
    transition: background-color 0.3s;
}

.btn:hover {
    background-color: #0056b3;
}
        
    </style>
</head>
<body>

    <div class="header">
    <h2>Welcome, <%= adminUser %></h2>
    <div class="header-buttons">
        <a href="<%= request.getContextPath() %>/index.jsp" class="btn">Home</a>
        <a href="logout.jsp" class="btn">Logout</a>
    </div>
</div>

    <div class="tabs">
        <div class="tab active" onclick="showTab('view')">View Trains</div>
        <div class="tab" onclick="showTab('add')">Add Train</div>
    </div>

    <div class="content">

        <!-- View Trains -->
        <div id="view" class="tab-content">
            <h3>Train List</h3>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Source</th>
                    <th>Destination</th>
                    <th>Date</th>
                    <th>Seats</th>
                    <th>Actions</th>
                </tr>
                <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/railway", "root", "root");
                        PreparedStatement ps = con.prepareStatement("SELECT * FROM trains");
                        ResultSet rs = ps.executeQuery();

                        while (rs.next()) {
                %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("source") %></td>
                        <td><%= rs.getString("destination") %></td>
                        <td><%= rs.getDate("date") %></td>
                        <td><%= rs.getInt("seats") %></td>
                        <td>
                            <form action="editTrain.jsp" method="get" style="display:inline;">
                                <input type="hidden" name="id" value="<%= rs.getInt("id") %>" />
                                <button class="action-btn edit-btn" type="submit">Edit</button>
                            </form>
                            <form action="DeleteTrainServlet" method="get" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this train?');">
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>" />
    <button class="action-btn delete-btn" type="submit">Delete</button>
</form>

                        </td>
                    </tr>
                <%
                        }
                        rs.close();
                        ps.close();
                        con.close();
                    } catch (Exception e) {
                        out.println("<tr><td colspan='7'>Error loading trains.</td></tr>");
                        e.printStackTrace();
                    }
                %>
            </table>
        </div>

        <!-- Add Train -->
        <div id="add" class="tab-content" style="display:none;">
            <h3>Add New Train</h3>
            <div class="form-container">
                <form action="${pageContext.request.contextPath}/AddTrainServlet" method="post">
                    <input type="text" name="name" placeholder="Train Name" required />
                    <input type="text" name="source" placeholder="Source Station" required />
                    <input type="text" name="destination" placeholder="Destination Station" required />
                    <input type="date" name="date" required />
                    <input type="number" name="seats" placeholder="Available Seats" min="0" required />
                    <button type="submit">Add Train</button>
                </form>
            </div>
        </div>

    </div>

    <script>
        function showTab(tabId) {
            const tabs = document.querySelectorAll('.tab');
            const contents = document.querySelectorAll('.tab-content');

            tabs.forEach(tab => tab.classList.remove('active'));
            contents.forEach(content => content.style.display = 'none');

            document.getElementById(tabId).style.display = 'block';
            event.target.classList.add('active');
        }
    </script>

</body>
</html>
