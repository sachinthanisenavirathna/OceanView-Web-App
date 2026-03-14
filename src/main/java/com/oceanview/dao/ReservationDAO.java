package com.oceanview.dao;

import com.oceanview.model.Reservation;
import com.oceanview.util.DBConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Date; // Important: Use java.sql.Date for databases

public class ReservationDAO {

    public boolean addReservation(Reservation reservation) {
        String sql = "INSERT INTO reservations (reservation_id, guest_name, address, contact_number, room_type, check_in, check_out, total_cost) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getInstance().getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, reservation.getReservationId());
            stmt.setString(2, reservation.getGuestName());
            stmt.setString(3, reservation.getAddress());
            stmt.setString(4, reservation.getContactNumber());
            stmt.setString(5, reservation.getRoomType());
            stmt.setDate(6, Date.valueOf(reservation.getCheckInDate()));
            stmt.setDate(7, Date.valueOf(reservation.getCheckOutDate()));
            stmt.setDouble(8, reservation.getTotalCost());
            
            int rowsInserted = stmt.executeUpdate();
            return rowsInserted > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    

    // NEW METHOD: Fetch all bookings
    public java.util.List<Reservation> getAllReservations() {
        java.util.List<Reservation> list = new java.util.ArrayList<>();
        String sql = "SELECT * FROM reservations";

        try (Connection conn = DBConnection.getInstance().getConnection();
             java.sql.Statement stmt = conn.createStatement();
             java.sql.ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Reservation r = new Reservation(
                    rs.getString("reservation_id"),
                    rs.getString("guest_name"),
                    rs.getString("address"),
                    rs.getString("contact_number"),
                    rs.getString("room_type"),
                    rs.getDate("check_in").toLocalDate(),
                    rs.getDate("check_out").toLocalDate()
                );
                list.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    
    // ================= NEW: Dashboard Reports =================
    public int getTotalBookingsCount() {
        int count = 0;
        String sql = "SELECT COUNT(*) FROM reservations";
        try (java.sql.Connection conn = com.oceanview.util.DBConnection.getInstance().getConnection();
             java.sql.Statement stmt = conn.createStatement();
             java.sql.ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                count = rs.getInt(1); // Gets the total number of rows
            }
        } catch (java.sql.SQLException e) {
            e.printStackTrace();
        }
        return count;
    }
}


