package com.oceanview.controller;

import com.oceanview.dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "UserManagementServlet", urlPatterns = {"/UserManagementServlet"})
public class UserManagementServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String newUsername = request.getParameter("newUsername");
        String newPassword = request.getParameter("newPassword");
        String userRole = request.getParameter("userRole");

        // Validate that fields are not empty
        if (newUsername == null || newUsername.trim().isEmpty() || newPassword == null || newPassword.trim().isEmpty()) {
            response.sendRedirect("manage_users.jsp?error=Username and Password cannot be empty!");
            return;
        }

        UserDAO dao = new UserDAO();
        
        // Calls the method we built in your DAO earlier
        if (dao.addUser(newUsername, newPassword, userRole)) {
            response.sendRedirect("manage_users.jsp?success=Success! User '" + newUsername + "' created as a " + userRole + ".");
        } else {
            response.sendRedirect("manage_users.jsp?error=Failed to create user. The username might already exist in the database.");
        }
    }
}