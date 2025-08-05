<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Administrator Login - Railway Reservation</title>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" integrity="sha512-pkNxzD1hF4v5FNv+I8l6kj8i9pVEkN8ms6L5H5cxQyNsn5b2U5mDA1BL6B0OZyQQFyT9dBAZpM4U4xH9+JrcaQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #667eea, #764ba2);
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        color: #fff;
    }

    .login-container {
        background: rgba(255, 255, 255, 0.95);
        padding: 40px 50px;
        border-radius: 12px;
        text-align: center;
        max-width: 400px;
        width: 100%;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        color: #333;
        animation: slideDown 0.7s ease;
    }

    @keyframes slideDown {
        from {
            opacity: 0;
            transform: translateY(-40px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .login-container h2 {
        margin-bottom: 25px;
        color: #222;
    }

    .login-container input[type="text"],
    .login-container input[type="password"] {
        width: 100%;
        padding: 12px 15px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 16px;
    }

    .login-container button {
        width: 100%;
        background: linear-gradient(135deg, #ff416c, #ff4b2b);
        border: none;
        padding: 12px;
        color: white;
        font-size: 16px;
        font-weight: bold;
        border-radius: 6px;
        cursor: pointer;
        margin-top: 15px;
        transition: background 0.3s ease;
    }

    .login-container button:hover {
        background: linear-gradient(135deg, #ff4b2b, #ff416c);
    }

    .back-link {
        display: block;
        margin-top: 20px;
        color: #555;
        text-decoration: none;
        font-size: 14px;
    }

    .back-link:hover {
        text-decoration: underline;
    }
</style>
</head>
<body>

    <div class="login-container">
        <h2><i class="fas fa-user-shield"></i> Admin Login</h2>

        <form action="AdminLoginServlet" method="post">
            <input type="text" name="username" placeholder="Username" required />
            <input type="password" name="password" placeholder="Password" required />
            <button type="submit">Login</button>
        </form>

        <a class="back-link" href="index.jsp"><i class="fas fa-arrow-left"></i> Back to Home</a>
    </div>

</body>
</html>
