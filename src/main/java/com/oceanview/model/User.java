package com.oceanview.model;

public class User {
    private int id;
    private String username;
    private String role; // e.g., "Admin", "Receptionist"

    public User(int id, String username, String role) {
        this.id = id;
        this.username = username;
        this.role = role;
    }

    public String getUsername() { return username; }
    public String getRole() { return role; }
}