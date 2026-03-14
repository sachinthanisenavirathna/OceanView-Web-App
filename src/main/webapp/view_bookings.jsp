<%@page import="com.oceanview.model.User"%>
<%@page import="com.oceanview.dao.ReservationDAO"%>
<%@page import="com.oceanview.model.Reservation"%>
<%@page import="com.oceanview.util.CurrencyService"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Security
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?error=Please log in first.");
        return;
    }

    // Fetch Bookings & LIVE Currency Rate!
    ReservationDAO dao = new ReservationDAO();
    List<Reservation> bookings = dao.getAllReservations();
    double liveRate = CurrencyService.getLiveUSDtoLKR(); // Calling your Web Service!
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ocean View Resort - View Bookings</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; background-color: #f4f7f6; display: flex; height: 100vh; }
        .sidebar { width: 250px; background-color: #0f2d4b; color: white; display: flex; flex-direction: column; }
        .brand { padding: 20px; font-size: 22px; font-weight: bold; text-align: center; border-bottom: 1px solid #1a426b; }
        .nav-links { list-style: none; padding: 0; margin: 0; }
        .nav-links li { border-bottom: 1px solid #1a426b; }
        .nav-links a { color: white; text-decoration: none; display: block; padding: 15px 20px; transition: background 0.3s; }
        .nav-links a:hover { background-color: #1a426b; }
        .logout-btn { margin-top: auto; background-color: #e74c3c; text-align: center; }
        
        .main-content { flex-grow: 1; padding: 30px; overflow-y: auto; }
        .table-container { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { padding: 12px 15px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #0f2d4b; color: white; font-weight: bold; }
        tr:hover { background-color: #f5f5f5; }
        .badge { background-color: #3498db; color: white; padding: 5px 10px; border-radius: 20px; font-size: 12px; font-weight: bold; }
        
        .rate-banner { background-color: #d1ecf1; color: #0c5460; padding: 10px; border-radius: 5px; margin-bottom: 20px; font-weight: bold; }
    </style>
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <div class="main-content">
        <h2>All Reservations</h2>
        
        <div class="rate-banner">
            💱 Live Exchange Rate: 1 USD = <%= String.format("%.2f", liveRate) %> LKR
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Guest Name</th>
                        <th>Room</th>
                        <th>Check-In</th>
                        <th>Total (USD)</th>
                        <th>Total (LKR)</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        if (bookings != null && !bookings.isEmpty()) {
                            for (Reservation r : bookings) { 
                    %>
                        <tr>
                            <td><strong><%= r.getReservationId() %></strong></td>
                            <td><%= r.getGuestName() %></td>
                            <td><%= r.getRoomType() %></td>
                            <td><%= r.getCheckInDate() %></td>
                            <td>$<%= String.format("%.2f", r.getTotalCost()) %></td>
                            <td><strong>Rs. <%= String.format("%.2f", r.getTotalCost() * liveRate) %></strong></td>
                            <td><span class="badge">Confirmed</span></td>
                        </tr>
                    <%      } 
                        } else { 
                    %>
                        <tr><td colspan="7" style="text-align: center; padding: 20px;">No bookings found.</td></tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>