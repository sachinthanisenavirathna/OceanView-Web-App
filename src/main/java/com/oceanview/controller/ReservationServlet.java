package com.oceanview.controller;

import com.oceanview.dao.ReservationDAO;
import com.oceanview.model.Reservation;
import com.oceanview.util.CurrencyService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;

@WebServlet(name = "ReservationServlet", urlPatterns = {"/ReservationServlet"})
public class ReservationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // 1. Get Form Data
            String guestName = request.getParameter("guestName");
            String address = request.getParameter("address");
            String contact = request.getParameter("contact");
            String roomType = request.getParameter("roomType");
            
            // 2. Validate Dates (Task B Requirement)
            LocalDate checkIn = LocalDate.parse(request.getParameter("checkIn"));
            LocalDate checkOut = LocalDate.parse(request.getParameter("checkOut"));

            if (checkOut.isBefore(checkIn) || checkOut.isEqual(checkIn)) {
                response.sendRedirect("new_reservation.jsp?error=Check-out date must be AFTER Check-in date!");
                return;
            }

            // Generate a random ID for the web version (since we don't have the Swing UI generator)
            String resId = "RES-" + (int)(Math.random() * 100000);

            // 3. Create Model Object
            Reservation reservation = new Reservation(resId, guestName, address, contact, roomType, checkIn, checkOut);

            // 4. Save to Database
            ReservationDAO dao = new ReservationDAO();
            if (dao.addReservation(reservation)) {
                
                // 5. CALL WEB SERVICE (Task B Requirement i)
                double exchangeRate = CurrencyService.getLiveUSDtoLKR();
                double costInLKR = reservation.getTotalCost() * exchangeRate;
                
                String successMsg = "Booking Confirmed! \n"
                        + "Reservation ID: " + resId + "\n"
                        + "Total Cost (USD): $" + reservation.getTotalCost() + "\n"
                        + "Live LKR Rate: " + exchangeRate + "\n"
                        + "Total Cost (LKR): Rs. " + String.format("%.2f", costInLKR);
                
                // URL Encode the newlines for the redirect
                successMsg = java.net.URLEncoder.encode(successMsg, "UTF-8");
                response.sendRedirect("new_reservation.jsp?success=" + successMsg);
                
            } else {
                response.sendRedirect("new_reservation.jsp?error=Database Error. Failed to save booking.");
            }

        } catch (DateTimeParseException ex) {
            response.sendRedirect("new_reservation.jsp?error=Invalid Date Format.");
        }
    }
}