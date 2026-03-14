package com.oceanview.controller;

import com.oceanview.dao.UserDAO;
import com.oceanview.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Get the data from the web form (index.jsp)
        String user = request.getParameter("username");
        String pass = request.getParameter("password");
        
        // 2. Check the database using the exact same DAO from your Desktop app!
        UserDAO dao = new UserDAO();
        User loggedInUser = dao.authenticate(user, pass); 
        
       if (loggedInUser != null) {
            // SUCCESS! Save the user in the session
            HttpSession session = request.getSession();
            session.setAttribute("currentUser", loggedInUser);
            
            // --- NEW: TRAFFIC COP ROUTING ---
            if ("Admin".equalsIgnoreCase(loggedInUser.getRole())) {
                // Admins go to the Management Dashboard
                response.sendRedirect("dashboard.jsp");
            } else {
                // Receptionists go to the Front Desk Workspace
                response.sendRedirect("receptionist_dashboard.jsp");
            }
            
        } else {
            // FAILED! Send them back to the login page
            response.sendRedirect("index.jsp?error=Invalid Username or Password");
        }
    }
}