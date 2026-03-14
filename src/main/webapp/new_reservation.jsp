<%@page import="com.oceanview.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Security Check
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?error=Please log in first.");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ocean View Resort - New Reservation</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; background-color: #f4f7f6; display: flex; height: 100vh; }
        /* Sidebar Styles (Same as Dashboard) */
        .sidebar { width: 250px; background-color: #0f2d4b; color: white; display: flex; flex-direction: column; }
        .brand { padding: 20px; font-size: 22px; font-weight: bold; text-align: center; border-bottom: 1px solid #1a426b; }
        .nav-links { list-style: none; padding: 0; margin: 0; }
        .nav-links li { border-bottom: 1px solid #1a426b; }
        .nav-links a { color: white; text-decoration: none; display: block; padding: 15px 20px; transition: background 0.3s; }
        .nav-links a:hover { background-color: #1a426b; }
        .logout-btn { margin-top: auto; background-color: #e74c3c; text-align: center; }
        
        /* Main Content & Form Styles */
        .main-content { flex-grow: 1; padding: 30px; overflow-y: auto; }
        .form-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); max-width: 600px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; color: #333; }
        .form-group input, .form-group select { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; }
        .btn-submit { background-color: #2ecc71; color: white; border: none; padding: 12px 20px; border-radius: 5px; font-size: 16px; font-weight: bold; cursor: pointer; width: 100%; margin-top: 10px; }
        .btn-submit:hover { background-color: #27ae60; }
        
        /* Message Boxes */
        .alert { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; }
        .alert-error { background-color: #fadbd8; color: #c0392b; border: 1px solid #e74c3c; }
        .alert-success { background-color: #d5f5e3; color: #27ae60; border: 1px solid #2ecc71; white-space: pre-line;}
    </style>
</head>
<body>

<jsp:include page="sidebar.jsp" />

    <div class="main-content">
        <h2>Create New Reservation</h2>
        
        <div class="form-container">
            <% 
                String error = request.getParameter("error");
                String success = request.getParameter("success");
                if(error != null) { 
            %>
                <div class="alert alert-error"><%= error %></div>
            <% } else if(success != null) { %>
                <div class="alert alert-success"><%= success %></div>
            <% } %>

            <form action="ReservationServlet" method="POST">
                <div class="form-group">
                    <label>Guest Name</label>
                    <input type="text" name="guestName" required>
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <input type="text" name="address" required>
                </div>
                <div class="form-group">
                    <label>Contact Number</label>
                    <input type="text" name="contact" required>
                </div>
                <div class="form-group">
                    <label>Room Type</label>
                    <select name="roomType">
                        <option value="Single - $50">Single - $50</option>
                        <option value="Double - $80">Double - $80</option>
                        <option value="Suite - $150">Suite - $150</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Check-In Date</label>
                    <input type="date" name="checkIn" required>
                </div>
                <div class="form-group">
                    <label>Check-Out Date</label>
                    <input type="date" name="checkOut" required>
                </div>
                <button type="submit" class="btn-submit">Save Booking</button>
            </form>
        </div>
    </div>

</body>
</html>