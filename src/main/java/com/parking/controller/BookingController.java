package com.parking.controller;

import java.io.IOException;
import java.util.List;
import java.util.Objects;

import javax.servlet.http.HttpServletResponse;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;

import com.lowagie.text.DocumentException;
import com.parking.model.Booking;
import com.parking.request.BookingRequestPojo;
import com.parking.service.BookingService;
import com.parking.service.InvoiceGenerator;
import com.parking.service.impl.InvoiceGeneratorImpl;


@Controller
public class BookingController {

	@RequestMapping("/bookNow")
	public String showBookNowPage() {
	    return "user/bookNow"; 
	}
	
	 @RequestMapping("/manageBooking")
	    public String manageBookingModal() {
	        return "admin/Managebooking";  // Return the JSP page for managing bookings
	    }
	 @RequestMapping("/updateBooking")
	    public String updateBookingModal() {
	        return "admin/modal/updateBooking";  // Return the JSP page for managing bookings
	    }
	 
	 @RequestMapping("/addBooking")
	    public String addBookingModal() {
	        return "admin/modal/addBooking";  // Return the JSP page for managing bookings
	    }
	 
	 
	 @RequestMapping("/bookingHistory")
	    public String addBookingHistoryModal() {
	        return "user/bookingHistory";  // Return the JSP page for managing bookings
	    }



	 @Autowired
	    private BookingService bookingService;

	 @RequestMapping(value="/createBooking" ,method=RequestMethod.POST)
	 public ResponseEntity<?> createBooking(@RequestBody BookingRequestPojo booking) {
	    System.out.print(booking.getSlotId());
	    System.out.print(booking.getUserId());
	    
	    Booking bookinginstance = bookingService.createBooking(booking);

	     if (Objects.nonNull(bookinginstance)) {
	         return new ResponseEntity<Booking>(bookinginstance, HttpStatus.OK);
	     } else {
	         return new ResponseEntity<String>("Booking could not be saved", HttpStatus.BAD_REQUEST);
	     }
	 }

	    @RequestMapping("/getAllBookings")
	    public ResponseEntity<?> getAllBookings() {
	        List<Booking> slots = bookingService.getAllBookings();
	        if (Objects.nonNull(slots)) {
	            return new ResponseEntity<List<Booking>>(slots, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<String>("No slots available", HttpStatus.BAD_REQUEST);
	        }
	    }

	    @RequestMapping(value = "/getBookingById_Ajax", method = RequestMethod.GET)
	    public ResponseEntity<?> getBooking(@RequestParam("id") String id) {
	    	
	        BookingRequestPojo bookingData = new BookingRequestPojo();
	        bookingData.setId(id);
	        Booking bookingInstance = bookingService.getBookingById(bookingData);
	        
	        if (Objects.nonNull(bookingInstance)) {
	            return new ResponseEntity<Booking>(bookingInstance, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<String>("Not found", HttpStatus.BAD_REQUEST);
	        }
	    }
	    
	    
	    @RequestMapping(value = "/getBookingByuserId_Ajax", method = RequestMethod.GET)
	    public ResponseEntity<?> getBookingByUserWise(@RequestParam("id") String id) {
	    	
	        BookingRequestPojo bookingData = new BookingRequestPojo();
	        bookingData.setId(id);
	        List<Booking>  bookingInstance = bookingService.getUserWiseBookingData(bookingData);
	        if (Objects.nonNull(bookingInstance)) {
	            return new ResponseEntity<List<Booking>>(bookingInstance, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<String>("Not found", HttpStatus.BAD_REQUEST);
	        }
	    }

	    @RequestMapping(value = "/updateBooking_Ajax", method = RequestMethod.PUT)
	    public ResponseEntity<?> updateBooking(@RequestParam("id") String id, @RequestBody BookingRequestPojo bookingData) throws Exception {
	        
	    	bookingData.setId(id);
	    	System.out.print(bookingData.getUserId());
	    	System.out.print(bookingData.getSlotId());
	     	     Booking bookinginstance = bookingService.updateBooking(bookingData);

	        if (Objects.nonNull(bookinginstance)) {
	            return new ResponseEntity<Booking>(bookinginstance, HttpStatus.OK);
	        } else {
	            return new ResponseEntity<String>("Update failed", HttpStatus.BAD_REQUEST);
	        }
	    }

	    @RequestMapping(value = "/deleteBooking_Ajax", method = RequestMethod.GET)
	    public ResponseEntity<?> deleteBooking(@RequestParam("id") String id) {
	       
	    	BookingRequestPojo bookingData = new BookingRequestPojo();
	    	bookingData.setId(id);
	        
	        if (bookingService.deleteBooking(bookingData)) {
	            return new ResponseEntity<Boolean>(true, HttpStatus.OK);
	        } else {
	            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No booking available with this ID");
	        }
	    }
	    @Autowired
	    private InvoiceGenerator invoiceGenerator;
	    @RequestMapping(value = "/admin/bookings/invoice/{id}", method = RequestMethod.GET)
		public void generateInvoice(@PathVariable String id, HttpServletResponse response) throws IOException, DocumentException {

			BookingRequestPojo bookingData = new BookingRequestPojo();
			bookingData.setId(id);

			Booking booking = bookingService.getBookingById(bookingData);

			response.setContentType("application/pdf");
			response.setHeader("Content-Disposition", "attachment; filename=invoice_" + id + ".pdf");

			InvoiceGenerator invoiceGenerator = new InvoiceGeneratorImpl();

			invoiceGenerator.generate(response, booking);
		}
}
