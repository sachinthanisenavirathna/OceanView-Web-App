<%@page import="com.oceanview.model.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // SECURITY: Must be logged in AND must be an Admin
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"Admin".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect("dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ocean View Resort - Manage Users</title>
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
        .form-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); max-width: 500px; margin: 0 auto; margin-top: 40px;}
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; color: #333; }
        .form-group input, .form-group select { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; }
        .btn-submit { background-color: #3498db; color: white; border: none; padding: 12px 20px; border-radius: 5px; font-size: 16px; font-weight: bold; cursor: pointer; width: 100%; }
        .btn-submit:hover { background-color: #2980b9; }
        
        .alert { padding: 15px; margin-bottom: 20px; border-radius: 5px; font-weight: bold; text-align: center;}
        .alert-error { background-color: #fadbd8; color: #c0392b; border: 1px solid #e74c3c; }
        .alert-success { background-color: #d5f5e3; color: #27ae60; border: 1px solid #2ecc71; }
    </style>
</head>
<body>

    <div class="sidebar">
        <div class="brand">Ocean View</div>
        <ul class="nav-links">
            <li><a href="dashboard.jsp">Dashboard</a></li>
            <li><a href="new_reservation.jsp">New Reservation</a></li>
            <li><a href="view_bookings.jsp">View Bookings</a></li>
            <li><a href="reports.jsp">Reports</a></li>
            <li><a href="manage_users.jsp">Manage Users</a></li>
            <li class="logout-btn"><a href="index.jsp">Log Out</a></li>
        </ul>
    </div>

    <div class="main-content">
        <h2 style="text-align: center;">Admin Control: Create New User</h2>
        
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

            <form action="UserManagementServlet" method="POST">
                <div class="form-group">
                    <label>New Username</label>
                    <input type="text" name="newUsername" required>
                </div>
                <div class="form-group">
                    <label>New Password</label>
                    <input type="password" name="newPassword" required>
                </div>
                <div class="form-group">
                    <label>Assign Role</label>
                    <select name="userRole">
                        <option value="Receptionist">Receptionist</option>
                        <option value="Admin">Admin</option>
                    </select>
                </div>
                <button type="submit" class="btn-submit">Create Account</button>
            </form>
        </div>
    </div>

</body>
</html>