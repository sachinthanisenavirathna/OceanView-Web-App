<%@page import="com.oceanview.model.User"%>
<%@page import="com.oceanview.dao.ReservationDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // SECURITY CHECK: Must be logged in
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?error=Please log in first.");
        return;
    }

    // Fetch basic stats for the front desk
    ReservationDAO dao = new ReservationDAO();
    int totalBookings = dao.getTotalBookingsCount();
    int roomsAvailable = 50 - totalBookings;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Front Desk - Ocean View Resort</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; background-color: #f4f7f6; display: flex; height: 100vh; }
        
        /* Sidebar Styles */
        .sidebar { width: 250px; background-color: #0f2d4b; color: white; display: flex; flex-direction: column; }
        .brand { padding: 20px; font-size: 22px; font-weight: bold; text-align: center; border-bottom: 1px solid #1a426b; }
        .nav-links { list-style: none; padding: 0; margin: 0; }
        .nav-links li { border-bottom: 1px solid #1a426b; }
        .nav-links a { color: white; text-decoration: none; display: block; padding: 15px 20px; transition: background 0.3s; }
        .nav-links a:hover { background-color: #1a426b; }
        .logout-btn { margin-top: auto; background-color: #e74c3c; text-align: center; }
        
        /* Main Content */
        .main-content { flex-grow: 1; padding: 40px; overflow-y: auto; }
        .welcome-banner { background: linear-gradient(135deg, #3498db, #2980b9); color: white; padding: 30px; border-radius: 10px; margin-bottom: 30px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .welcome-banner h1 { margin: 0 0 10px 0; font-size: 28px; }
        .welcome-banner p { margin: 0; font-size: 16px; opacity: 0.9; }
        
        /* Overview Cards */
        .cards-container { display: flex; gap: 20px; margin-bottom: 30px; }
        .card { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); flex: 1; text-align: center; border-left: 5px solid; }
        .card h3 { margin: 0; color: #777; font-size: 16px; text-transform: uppercase; }
        .card .number { font-size: 36px; font-weight: bold; margin: 10px 0 0 0; color: #333; }
        .card-green { border-color: #2ecc71; }
        .card-blue { border-color: #3498db; }
        
        /* Quick Actions Panel */
        .quick-actions { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); }
        .quick-actions h2 { margin-top: 0; color: #0f2d4b; border-bottom: 2px solid #eee; padding-bottom: 10px; }
        .action-buttons { display: flex; gap: 20px; margin-top: 20px; }
        .btn-action { flex: 1; padding: 20px; text-align: center; background-color: #f8f9fa; border: 2px solid #e9ecef; border-radius: 8px; text-decoration: none; color: #333; font-weight: bold; font-size: 18px; transition: all 0.3s; }
        .btn-action:hover { background-color: #e9ecef; transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .btn-action span { display: block; font-size: 30px; margin-bottom: 10px; }
    </style>
</head>
<body>

<jsp:include page="sidebar.jsp" />

    <div class="main-content">
        
        <div class="welcome-banner">
            <h1>Welcome to the Front Desk, <%= currentUser.getUsername() %>!</h1>
            <p>Have a great shift. Here is the current status of the resort.</p>
        </div>

        <div class="cards-container">
            <div class="card card-blue">
                <h3>Rooms Available Today</h3>
                <div class="number"><%= roomsAvailable %></div>
            </div>
            <div class="card card-green">
                <h3>Total Active Bookings</h3>
                <div class="number"><%= totalBookings %></div>
            </div>
        </div>
        
        <div class="quick-actions">
            <h2>⚡ Quick Actions</h2>
            <div class="action-buttons">
                <a href="new_reservation.jsp" class="btn-action">
                    <span>📅</span>
                    Create New Reservation
                </a>
                <a href="view_bookings.jsp" class="btn-action">
                    <span>📋</span>
                    View All Bookings
                </a>
            </div>
        </div>

    </div>

</body>
</html>