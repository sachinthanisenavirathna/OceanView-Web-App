<%@page import="com.oceanview.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Safely grab the user from the session just for the sidebar logic
    User sidebarUser = (User) session.getAttribute("currentUser");
    String role = (sidebarUser != null) ? sidebarUser.getRole() : "";
%>

<div class="sidebar">
    <div class="brand">Ocean View</div>
    <ul class="nav-links">
        
        <% if ("Admin".equalsIgnoreCase(role)) { %>
            <li><a href="dashboard.jsp">Dashboard</a></li>
        <% } else { %>
            <li><a href="receptionist_dashboard.jsp">Front Desk</a></li>
        <% } %>

        <li><a href="new_reservation.jsp">New Reservation</a></li>
        <li><a href="view_bookings.jsp">View Bookings</a></li>
        
        <% if ("Admin".equalsIgnoreCase(role)) { %>
            <li><a href="reports.jsp">Reports</a></li>
            <li><a href="manage_users.jsp">Manage Users</a></li> 
        <% } %>
        
        <li class="logout-btn"><a href="index.jsp">Log Out</a></li>
    </ul>
</div>