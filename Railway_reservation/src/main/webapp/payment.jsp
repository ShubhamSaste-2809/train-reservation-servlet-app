<%@ page contentType="text/html; charset=UTF-8" %>
<%
    Integer userId = (Integer) session.getAttribute("userid");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Integer trainId = (Integer) request.getAttribute("trainId");
    String trainName = (String) request.getAttribute("trainName");
    String source = (String) request.getAttribute("source");
    String destination = (String) request.getAttribute("destination");
    java.sql.Date journeyDate = (java.sql.Date) request.getAttribute("journeyDate");
    Integer availableSeats = (Integer) request.getAttribute("availableSeats");
    Double farePerSeat = (Double) request.getAttribute("farePerSeat");
    String passengerName = (String) request.getAttribute("passengerName");
    Integer age = (Integer) request.getAttribute("age");
    String gender = (String) request.getAttribute("gender");
    Integer seatsRequested = (Integer) request.getAttribute("seatsRequested");
    Double totalFare = (Double) request.getAttribute("totalFare");
%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Payment</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <!-- Bootstrap CSS CDN -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome for icons -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <style>
    body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background-image: url('images/rail4.jpg'); 
    background-size: cover;
    background-repeat: no-repeat;
    background-attachment: fixed;
    background-position: center;
    position: relative;
    min-height: 100vh;
  }
  body::before {
    content: '';
    position: fixed;
    top: 0; left: 0; right: 0; bottom: 0;
    background: rgba(0, 0, 0, 0.5); /* Adjust opacity here */
    z-index: -1;
  }
      .payment-container {
    max-width: 700px;
    margin: 40px auto;
    background-color: rgba(255, 255, 255, 0.95); /* Slight transparency */
    border-radius: 12px;
    padding: 30px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.3);
  }
     .form-control:focus {
    box-shadow: 0 0 0 0.2rem rgba(13,110,253,.25);
  }
  </style>
</head>
<body>

<div class="payment-container">
  <h2 class="mb-4 text-primary"><i class="fas fa-train"></i> Train Ticket Payment</h2>

  <div class="mb-4">
    <h5 class="text-secondary">Booking Summary</h5>
    <ul class="list-group">
      <li class="list-group-item"><strong>Train:</strong> <%= trainName %></li>
      <li class="list-group-item"><strong>Route:</strong> <%= source %> → <%= destination %></li>
      <li class="list-group-item"><strong>Date:</strong> 
        <%= journeyDate != null ? new java.text.SimpleDateFormat("dd MMM yyyy").format(journeyDate) : "N/A" %>
      </li>
      <li class="list-group-item"><strong>Passenger:</strong> <%= passengerName %> (<%= gender %>, Age <%= age %>)</li>
      <li class="list-group-item"><strong>Seats:</strong> <%= seatsRequested %></li>
      <li class="list-group-item"><strong>Total Fare:</strong> ₹<%= String.format("%.2f", totalFare) %></li>
    </ul>
  </div>

  <form action="ProcessPaymentServlet" method="post">
    <!-- Hidden Fields -->
    <input type="hidden" name="trainId" value="<%= trainId %>">
    <input type="hidden" name="trainName" value="<%= trainName %>">
    <input type="hidden" name="source" value="<%= source %>">
    <input type="hidden" name="destination" value="<%= destination %>">
    <input type="hidden" name="journeyDate" value="<%= journeyDate != null ? journeyDate.toString() : "" %>">
    <input type="hidden" name="passengerName" value="<%= passengerName %>">
    <input type="hidden" name="age" value="<%= age %>">
    <input type="hidden" name="gender" value="<%= gender %>">
    <input type="hidden" name="seats" value="<%= seatsRequested %>">
    <input type="hidden" name="totalFare" value="<%= totalFare %>">

    <!-- Payment Section -->
    <h5 class="mb-3 text-secondary"><i class="fas fa-credit-card"></i> Enter Payment Details</h5>

    <div class="mb-3">
      <label for="cardNumber" class="form-label">Card Number</label>
      <input type="text" name="cardNumber" class="form-control" maxlength="16" pattern="\d{16}" required placeholder="1234 5678 9012 3456">
    </div>

    <div class="row">
      <div class="col-md-6 mb-3">
        <label for="expiryDate" class="form-label">Expiry Date</label>
        <input type="month" name="expiryDate" class="form-control" required>
      </div>
      <div class="col-md-6 mb-3">
        <label for="cvv" class="form-label">CVV</label>
        <input type="password" name="cvv" class="form-control" maxlength="3" pattern="\d{3}" required placeholder="123">
      </div>
    </div>

    <div class="d-grid gap-2">
      <button type="submit" class="btn btn-success btn-lg"><i class="fas fa-lock"></i> Pay ₹<%= String.format("%.2f", totalFare) %></button>
    </div>
  </form>

  <div class="mt-4">
    <a href="book.jsp?trainId=<%= trainId %>" class="btn btn-outline-secondary"><i class="fas fa-arrow-left"></i> Back to Booking</a>
  </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
