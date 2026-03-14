package com.oceanview.model;

import java.time.LocalDate;

public class Reservation {
    private String reservationId;
    private String guestName;
    private String address;
    private String contactNumber;
    private String roomType;
    private LocalDate checkInDate;
    private LocalDate checkOutDate;
    private double totalCost;

    public Reservation(String id, String name, String addr, String contact, String room, LocalDate in, LocalDate out) {
        this.reservationId = id;
        this.guestName = name;
        this.address = addr;
        this.contactNumber = contact;
        this.roomType = room;
        this.checkInDate = in;
        this.checkOutDate = out;
        this.totalCost = calculateCost(); // Auto-calculate on creation
    }

    private double calculateCost() {
        // Simple logic: extract price from string "Single - $50"
        double price = 0;
        if (roomType.contains("$50")) price = 50;
        else if (roomType.contains("$80")) price = 80;
        else if (roomType.contains("$150")) price = 150;
        
        long days = java.time.temporal.ChronoUnit.DAYS.between(checkInDate, checkOutDate);
        if (days < 1) days = 1; // Minimum 1 night
        
        return price * days;
    }

    // Getters
    public String getReservationId() { return reservationId; }
    public String getGuestName() { return guestName; }
    public String getAddress() { return address; }
    public String getContactNumber() { return contactNumber; }
    public String getRoomType() { return roomType; }
    public LocalDate getCheckInDate() { return checkInDate; }
    public LocalDate getCheckOutDate() { return checkOutDate; }
    public double getTotalCost() { return totalCost; }
}