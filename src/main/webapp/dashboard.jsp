<%@page import="com.oceanview.model.User"%>
<%@page import="com.oceanview.dao.ReservationDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // 1. SECURITY CHECK: Make sure the user is actually logged in!
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("index.jsp?error=Please log in first.");
        return;
    }

    // 2. FETCH REAL DATA: Get the stats from your database
    ReservationDAO dao = new ReservationDAO();
    int totalBookings = dao.getTotalBookingsCount();
    int totalRooms = 50;
    int roomsAvailable = totalRooms - totalBookings;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ocean View Resort - Dashboard</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            background-color: #f4f7f6;
            display: flex;
            height: 100vh;
        }
        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background-color: #0f2d4b;
            color: white;
            display: flex;
            flex-direction: column;
        }
        .brand {
            padding: 20px;
            font-size: 22px;
            font-weight: bold;
            text-align: center;
            border-bottom: 1px solid #1a426b;
        }
        .nav-links {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .nav-links li {
            border-bottom: 1px solid #1a426b;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 15px 20px;
            transition: background 0.3s;
        }
        .nav-links a:hover {
            background-color: #1a426b;
        }
        .logout-btn {
            margin-top: auto;
            background-color: #e74c3c;
            text-align: center;
        }
        .logout-btn:hover {
            background-color: #c0392b;
        }
        
        /* Main Content Styles */
        .main-content {
            flex-grow: 1;
            padding: 30px;
            overflow-y: auto;
        }
        .header {
            margin-bottom: 30px;
            color: #333;
        }
        
        /* Dashboard Cards */
        .cards-container {
            display: flex;
            gap: 20px;
        }
        .card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.05);
            flex: 1;
            text-align: center;
            border-top: 5px solid;
        }
        .card h3 {
            margin: 0;
            color: #777;
            font-size: 16px;
        }
        .card .number {
            font-size: 36px;
            font-weight: bold;
            margin: 10px 0 0 0;
            color: #333;
        }
        .card-green { border-color: #2ecc71; }
        .card-blue { border-color: #3498db; }
        .card-purple { border-color: #9b59b6; }
    </style>
</head>
<body>

<jsp:include page="sidebar.jsp" />

    <div class="main-content">
        <div class="header">
            <h2>Front Desk Dashboard - Welcome, <%= currentUser.getUsername() %> (<%= currentUser.getRole() %>)</h2>
        </div>

        <div class="cards-container">
            <div class="card card-green">
                <h3>Total Bookings</h3>
                <div class="number"><%= totalBookings %></div>
            </div>
            
            <div class="card card-blue">
                <h3>Rooms Available</h3>
                <div class="number"><%= roomsAvailable %></div>
            </div>
            
            <div class="card card-purple">
                <h3>System Status</h3>
                <div class="number">Online</div>
            </div>
        </div>
    </div>

</body>
</html>