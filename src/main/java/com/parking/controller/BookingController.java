package com.parking.controller;

import java.util.List;
import java.util.Objects;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;

import com.parking.model.Booking;
import com.parking.request.BookingRequestPojo;
import com.parking.service.BookingService;

@Controller
public class BookingController {

	 @Autowired
	    private BookingService bookingService;

	 @PostMapping("/createBooking")
	 public ResponseEntity<?> createBooking(@RequestBody BookingRequestPojo booking) {
	     if (booking == null || booking.getUserId() == null || booking.getSlotId() == null || 
	         booking.getCheckInTime() == null || booking.getCheckOutTime() == null || booking.getStatus() == null) {
	         return new ResponseEntity<>("Invalid input: missing required fields", HttpStatus.BAD_REQUEST);
	     }

	     Booking bookingInstance = bookingService.createBooking(
	         booking.getUserId(), 
	         booking.getSlotId(),
	         booking.getBookingTime(),
	         booking.getCheckInTime(), 
	         booking.getCheckOutTime(), 
	         booking.getStatus()
	     );

	     if (Objects.nonNull(bookingInstance)) {
	         return new ResponseEntity<>(bookingInstance, HttpStatus.OK);
	     } else {
	         return new ResponseEntity<>("Booking could not be saved", HttpStatus.BAD_REQUEST);
	     }
	 }


	    @RequestMapping("/getAllBookings")
	    public ResponseEntity<?> getAllBookings() {
	        List<Booking> bookings = bookingService.getAllBookings();
	        if (Objects.nonNull(bookings)) {
	            return new ResponseEntity<>(bookings, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<>("No bookings available", HttpStatus.BAD_REQUEST);
	        }
	    }

	    @RequestMapping(value = "/getBookingById_Ajax", method = RequestMethod.GET)
	    public ResponseEntity<?> getBooking(@RequestParam("id") String id) {
	        BookingRequestPojo bookingData = new BookingRequestPojo();
	        bookingData.setSlotId(id);
	        Booking bookingInstance = bookingService.getBookingById(id);
	        
	        if (Objects.nonNull(bookingInstance)) {
	            return new ResponseEntity<>(bookingInstance, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<>("Not found", HttpStatus.BAD_REQUEST);
	        }
	    }

	    @RequestMapping(value = "/updateBooking_Ajax", method = RequestMethod.PUT)
	    public ResponseEntity<?> updateBooking(@RequestParam("id") String id, @RequestBody BookingRequestPojo bookingData) throws Exception {
	        bookingData.setSlotId(id);
	        Booking bookingInstance = bookingService.updateBooking(
	            id, 
	            bookingData.getUserId(), 
	            bookingData.getSlotId(), 
	            bookingData.getBookingTime(),
	            bookingData.getCheckInTime(), 
	            bookingData.getCheckOutTime(), 
	            bookingData.getStatus()
	        );

	        if (Objects.nonNull(bookingInstance)) {
	            return new ResponseEntity<>(bookingInstance, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<>("Update failed", HttpStatus.BAD_REQUEST);
	        }
	    }

	    @RequestMapping(value = "/deleteBooking_Ajax", method = RequestMethod.GET)
	    public ResponseEntity<?> deleteBooking(@RequestParam("id") String id) {
	       
	        
	        if (bookingService.deleteBooking(id)) {
	            return new ResponseEntity<>(true, HttpStatus.OK);
	        } else {
	            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No booking available with this ID");
	        }
	    }
}
