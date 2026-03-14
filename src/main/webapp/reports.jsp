<%@page import="com.oceanview.model.User"%>
<%@page import="com.oceanview.dao.ReservationDAO"%>
<%@page import="com.oceanview.model.Reservation"%>
<%@page import="com.oceanview.util.CurrencyService"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) { response.sendRedirect("index.jsp"); return; }
    if (!"Admin".equalsIgnoreCase(currentUser.getRole())) { response.sendRedirect("receptionist_dashboard.jsp"); return; }

    ReservationDAO dao = new ReservationDAO();
    List<Reservation> bookings = dao.getAllReservations();
    double liveRate = CurrencyService.getLiveUSDtoLKR(); // Call Web Service
    
    double totalRevenueUSD = 0;
    int singleCount = 0;
    int doubleCount = 0;
    int suiteCount = 0;

    if (bookings != null) {
        for (Reservation r : bookings) {
            totalRevenueUSD += r.getTotalCost();
            if (r.getRoomType() != null) {
                if (r.getRoomType().contains("Single")) singleCount++;
                else if (r.getRoomType().contains("Double")) doubleCount++;
                else if (r.getRoomType().contains("Suite")) suiteCount++;
            }
        }
    }
    
    // Calculate total LKR revenue
    double totalRevenueLKR = totalRevenueUSD * liveRate;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ocean View Resort - Reports</title>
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
        .report-container { background: white; padding: 40px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); max-width: 800px; margin: 0 auto; }
        .report-header { text-align: center; border-bottom: 2px solid #0f2d4b; padding-bottom: 20px; margin-bottom: 30px; }
        .report-header h1 { margin: 0; color: #0f2d4b; }
        .section-title { font-size: 18px; color: #333; border-bottom: 1px solid #eee; padding-bottom: 10px; margin-top: 30px; }
        .stat-row { display: flex; justify-content: space-between; padding: 15px 0; border-bottom: 1px dashed #eee; font-size: 16px; }
        .stat-row strong { color: #0f2d4b; }
        .highlight-lkr { font-size: 20px; color: #27ae60; font-weight: bold; }
        
        .btn-print { background-color: #2ecc71; color: white; border: none; padding: 10px 20px; border-radius: 5px; font-size: 16px; font-weight: bold; cursor: pointer; float: right; margin-bottom: 20px; }
        .btn-print:hover { background-color: #27ae60; }
        @media print { .sidebar, .btn-print { display: none; } .main-content { padding: 0; } .report-container { box-shadow: none; max-width: 100%; } }
    </style>
</head>
<body>

    <jsp:include page="sidebar.jsp" />

    <div class="main-content">
        <button class="btn-print" onclick="window.print()">🖨️ Print Report</button>
        
        <div class="report-container">
            <div class="report-header">
                <h1>OCEAN VIEW RESORT</h1>
                <p>System Management Report</p>
                <p style="color: #888; font-size: 12px;">Live Exchange Rate Applied: 1 USD = <%= String.format("%.2f", liveRate) %> LKR</p>
            </div>
            
            <h3 class="section-title">1. FINANCIAL SUMMARY</h3>
            <div class="stat-row">
                <span>Total Revenue (USD):</span>
                <strong>$<%= String.format("%.2f", totalRevenueUSD) %></strong>
            </div>
            <div class="stat-row" style="background-color: #f8f9fa; padding: 20px 10px;">
                <span>Total Revenue (LKR):</span>
                <span class="highlight-lkr">Rs. <%= String.format("%.2f", totalRevenueLKR) %></span>
            </div>
            
            <h3 class="section-title">2. OCCUPANCY & POPULARITY</h3>
            <div class="stat-row"><span>Total Active Bookings:</span><strong><%= bookings != null ? bookings.size() : 0 %></strong></div>
            <div class="stat-row"><span>Single Rooms Booked:</span><strong><%= singleCount %></strong></div>
            <div class="stat-row"><span>Double Rooms Booked:</span><strong><%= doubleCount %></strong></div>
            <div class="stat-row"><span>Suites Booked:</span><strong><%= suiteCount %></strong></div>
            
            <div style="text-align: center; margin-top: 50px; color: #999; font-size: 12px;">
                <p>--- End of Report ---</p>
            </div>
        </div>
    </div>

</body>
</html>