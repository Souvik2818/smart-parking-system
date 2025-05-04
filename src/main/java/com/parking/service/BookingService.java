package com.parking.service;

import java.util.List;

import com.parking.model.Booking;
import com.parking.request.BookingRequestPojo;



public interface BookingService {

	Booking createBooking(BookingRequestPojo Bookingpojo);

    List<Booking> getAllBookings();

    Booking getBookingById(BookingRequestPojo Bookingpojo);
    
    List<Booking> getUserWiseBookingData(BookingRequestPojo Bookingpojo);

    Booking updateBooking(BookingRequestPojo Bookingpojo);

    boolean deleteBooking(BookingRequestPojo Bookingpojo);

	
}
