package com.parking.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.Booking;
import com.parking.model.ParkingSlot;
import com.parking.model.User;
import com.parking.repository.BookingRepository;
import com.parking.repository.ParkingSlotRepository;
import com.parking.repository.UserRepository;
import com.parking.service.BookingService;

@Service
public class BookingServiceImpl implements BookingService {

	 @Autowired
	    private BookingRepository bookingRepository;

	    @Autowired
	    private ParkingSlotRepository parkingSlotRepository;

	    @Autowired
	    private UserRepository userRepository;

	   
	    public BookingServiceImpl() {
	    }

	    @Override
	    public Booking createBooking(String userId, String slotId,String bookingTime, String checkInTime, String checkOutTime, String status) {
	        try {
	            User user = userRepository.findById(userId)
	                    .orElseThrow(() -> new RuntimeException("User not found"));
	            ParkingSlot slot = parkingSlotRepository.findById(slotId)
	                    .orElseThrow(() -> new RuntimeException("Parking slot not found"));

	            Booking booking = new Booking();
	            booking.setUser(user);
	            booking.setParkingSlot(slot);
	            booking.setBookingTime(status);
	            booking.setCheckInTime(checkInTime);
	            booking.setCheckOutTime(checkOutTime);
	            booking.setStatus(status);

	            return bookingRepository.save(booking);
	        } catch (Exception e) {
	            return null;
	        }
	    }

	    @Override
	    public List<Booking> getAllBookings() {
	        return bookingRepository.findAll();
	    }

	    @Override
	    public Booking getBookingById(String id) {
	        return bookingRepository.findById(id).orElse(null);
	    }

	    @Override
	    public Booking updateBooking(String id, String userId, String slotId,String bookingTime, String checkInTime, String checkOutTime, String status) {
	        try {
	            Optional<Booking> existingBookingOpt = bookingRepository.findById(id);
	            if (existingBookingOpt.isPresent()) {
	                Booking existingBooking = existingBookingOpt.get();

	                User user = userRepository.findById(userId)
	                        .orElseThrow(() -> new RuntimeException("User not found"));
	                ParkingSlot slot = parkingSlotRepository.findById(slotId)
	                        .orElseThrow(() -> new RuntimeException("Parking slot not found"));

	                existingBooking.setUser(user);
	                existingBooking.setParkingSlot(slot);
	                existingBooking.setBookingTime(bookingTime);
	                existingBooking.setCheckInTime(checkInTime);
	                existingBooking.setCheckOutTime(checkOutTime);
	                existingBooking.setStatus(status);

	                return bookingRepository.save(existingBooking);
	            }
	        } catch (Exception e) {
	            return null;
	        }
	        return null;
	    }

	    @Override
	    public boolean deleteBooking(String id ) {
	        try {
	            Optional<Booking> bookingOpt = bookingRepository.findById(id);
	            if (bookingOpt.isPresent()) {
	                bookingRepository.delete(bookingOpt.get());
	                return true;
	            }
	        } catch (Exception e) {
	            return false;
	        }
	        return false;
	    }
}
