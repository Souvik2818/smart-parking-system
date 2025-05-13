package com.parking.service;

public interface MailService {
    void sendBookingConfirmation(String toEmail, String subject, String guestName, String roomNo, String checkIn, String checkOut, Double paymentAmount);
}
