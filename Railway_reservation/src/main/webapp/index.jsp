<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Online Railway Reservation</title>

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
<style>
    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: url('images/rail.jpg') no-repeat center center fixed;
        background-size: cover;
        min-height: 100vh;
        color: #333;
    }

    .navbar {
        background-color: rgba(0, 0, 0, 0.8);
        padding: 1rem 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        color: white;
    }

    .navbar h2 {
        font-size: 24px;
    }

    .nav-links a {
        color: white;
        text-decoration: none;
        margin: 0 15px;
        font-weight: bold;
        transition: color 0.3s ease;
    }

    .nav-links a:hover {
        color: #ffcc00;
    }

    .container {
        display: flex;
        justify-content: center;
        align-items: center;
        height: calc(100vh - 70px);
        padding: 20px;
    }

    .content-box {
        background: rgba(255, 255, 255, 0.95);
        padding: 50px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
        max-width: 600px;
        animation: fadeInUp 1s ease forwards;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    h1 {
        font-size: 32px;
        margin-bottom: 15px;
        color: #1e1e1e;
    }

    p.slogan {
        font-size: 18px;
        margin-bottom: 30px;
        color: #555;
    }

    .button-group {
        display: flex;
        justify-content: center;
        flex-wrap: wrap;
        gap: 20px;
    }

    .button-group a {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        padding: 14px 24px;
        text-decoration: none;
        font-size: 16px;
        font-weight: bold;
        color: white;
        border-radius: 8px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        transition: all 0.3s ease;
        background: linear-gradient(135deg, #00b4db, #0083b0);
    }

    .button-group a.admin {
        background: linear-gradient(135deg, #ff416c, #ff4b2b);
    }

    .button-group a i {
        margin-right: 10px;
    }

    .button-group a:hover {
        transform: translateY(-3px);
        box-shadow: 0 10px 20px rgba(0, 0, 0, 0.3);
    }

    @media (max-width: 600px) {
        .content-box {
            padding: 30px 20px;
        }

        h1 {
            font-size: 24px;
        }

        .button-group {
            flex-direction: column;
        }
    }
</style>
</head>
<body>

    <div class="navbar">
        <h2>Railway Reservation</h2>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="search.jsp">Trains</a>
            <a href="book.jsp">Book Tickets</a>
            <a href="contact.jsp">Contact</a>
        </div>
    </div>

    <div class="container">
        <div class="content-box">
            <h1>Welcome Aboard!</h1>
            <p class="slogan">Your journey begins here book trains easily and quickly.</p>
            <div class="button-group">
                <a href="login.jsp"><i class="fas fa-sign-in-alt"></i></i>User Login</a>
                <a href="register.jsp"><i class="fas fa-user-plus"></i>Register</a>
                <a href="adminLogin.jsp" class="admin"><i class="fas fa-user-shield"></i>Administrator Login</a>
            </div>
        </div>
    </div>

</body>
</html>
