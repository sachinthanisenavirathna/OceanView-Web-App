package com.oceanview.dao;

import com.oceanview.model.User;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class UserDAOTest {

    /**
     * TEST 1: Provide correct credentials.
     * Expected Result: The system should return a valid User object.
     */
    @Test
    public void testValidAdminLogin() { 
        System.out.println("Running Test: Valid Admin Login");
        UserDAO dao = new UserDAO();
        
        // We know 'admin' and 'admin123' exist because we created them in MySQL
        User result = dao.authenticate("admin", "admin123");
        
        // Assertions (This is what the automated test checks!)
        assertNotNull(result, "Login failed: User object should not be null.");
        assertEquals("admin", result.getUsername(), "Username should match.");
        assertEquals("Admin", result.getRole(), "Role should be Admin.");
    }

    /**
     * TEST 2: Provide incorrect credentials.
     * Expected Result: The system should reject the login and return null.
     */
    @Test
    public void testInvalidLogin() {
        System.out.println("Running Test: Invalid Login");
        UserDAO dao = new UserDAO();
        
        // Sending a deliberately wrong password
        User result = dao.authenticate("admin", "wrongpassword123");
        
        // Assertion
        assertNull(result, "Login must fail: User object should be null for wrong passwords.");
    }
}