package com.parking.service;

import java.util.List;

import com.parking.model.Booking;
import com.parking.request.BookingRequestPojo;



public interface BookingService {

	Booking createBooking(String userId, String slotId, String bookingTime ,String checkInTime, String checkOutTime, String status);

    List<Booking> getAllBookings();

    Booking getBookingById(String id);

    Booking updateBooking(String id, String userId, String slotId, String bookingTime,String checkInTime, String checkOutTime, String status);

    boolean deleteBooking(String id);
}
