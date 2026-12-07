package com.parking.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.Booking;
import com.parking.model.ParkingSlot;
import com.parking.model.User;
import com.parking.repository.BookingRepository;
import com.parking.repository.ParkingSlotRepository;
import com.parking.repository.UserRepository;
import com.parking.request.BookingRequestPojo;
import com.parking.service.BookingService;
import com.parking.service.MailService;


@Service
public  class BookingServiceImpl implements BookingService {

	 @Autowired
	    private BookingRepository bookingRepository;

	    @Autowired
	    private ParkingSlotRepository parkingSlotRepository;

	    @Autowired
	    private UserRepository userRepository;
	    @Autowired
		private MailService mailService;

	   
	    public BookingServiceImpl() {
	    }
	    
	    @Override
	    public Booking createBooking(BookingRequestPojo bookingPojo) {
	        try {
	            Booking bookingData = new Booking();
	            BeanUtils.copyProperties(bookingPojo, bookingData);

	            // Fetch User
	            User user = null;
	            if (bookingPojo.getUserId() != null) {
	                user = userRepository.findById(bookingPojo.getUserId())
	                        .orElseThrow(() -> new RuntimeException("User not found"));
	                bookingData.setUser(user);
	            }

	            // Fetch Parking Slot
	            ParkingSlot slot1 = parkingSlotRepository.findById(bookingPojo.getSlotId())
	                    .orElseThrow(() -> new RuntimeException("Slot not found"));
	            bookingData.setParkingSlot(slot1);
	            bookingData.setSlotNumber(slot1.getSlotNumber());

	            // Update slot status
	            slot1.setStatus("Occupied");

	            // Send confirmation email
	            if (user != null) {
	                mailService.sendBookingConfirmation(
	                        user.getEmail(),
	                        "Booking Confirmed",
	                        user.getUserName(),
	                        slot1.getSlotNumber(),
	                        bookingData.getCheckInTime(),
	                        bookingData.getCheckOutTime(),
	                        bookingData.getPaymentAmount()
	                );
	            }

	            return bookingRepository.save(bookingData);
	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return null;
	    }
	    public List<Booking> getAllBookings(){
	    	
	    	try {
	    		return bookingRepository.findAll();
	    	}
	    	catch(Exception e) {
	    		return null;
	    	}
	    }

	 public Booking getBookingById(BookingRequestPojo Bookingpojo) {
		 
		 try {
			 Optional<Booking> bookingOpt = bookingRepository.findById(Bookingpojo.getId());
			 if (bookingOpt.isPresent()) {
				 return bookingOpt.get();
				 
			 } else {
				 
				 return null;
			 }
		 } catch (Exception e) {
			 
			 return null;
		 }
	 }

	  
	 public Booking updateBooking(BookingRequestPojo Bookingpojo) {
			try {
				Optional<Booking> bookingOpt = bookingRepository.findById(Bookingpojo.getId());
				if (bookingOpt.isPresent()) {
					Booking bookingInstance = bookingOpt.get();
					System.out.println(Bookingpojo.getSlotId());
					System.out.println(Bookingpojo.getUserId());
					//Fetch User and Slot entities from DB before setting them
					if(Bookingpojo.getUserId()!=null) {
						User user = userRepository.findById(Bookingpojo.getUserId())
								.orElseThrow(() -> new RuntimeException("User not found"));
						bookingInstance.setUser(user);
					}
					
					ParkingSlot slot = parkingSlotRepository.findById(Bookingpojo.getSlotId())
							.orElseThrow(() -> new RuntimeException("Slot not found"));
					
					//Set User and Slot in bookingInstance
				;
					bookingInstance.setParkingSlot(slot);
				
					bookingInstance.setBookingTime(Bookingpojo.getBookingTime());
					bookingInstance.setCheckInTime(Bookingpojo.getCheckInTime());
					bookingInstance.setCheckOutTime(Bookingpojo.getCheckOutTime());
					bookingInstance.setStatus(Bookingpojo.getStatus());
					bookingInstance.setVehicleNumber(Bookingpojo.getVehicleNumber());
					bookingInstance.setVehicleCategory(Bookingpojo.getVehicleCategory());
					bookingInstance.setVehicleType(Bookingpojo.getVehicleType());
					bookingInstance.setBookingType(Bookingpojo.getBookingType());
					bookingInstance.setPaymentAmount(Bookingpojo.getPaymentAmount());
					bookingInstance.setPaymentMode(Bookingpojo.getPaymentMode());
					bookingInstance.setSlotNumber(Bookingpojo.getSlotNumber());
					
					System.out.println(bookingInstance);
					bookingInstance = bookingRepository.save(bookingInstance);
					return bookingInstance;
				} else {
					return null;
				}
			}catch (Exception e) {
				
				e.printStackTrace();
				return null;
			}
		}
	    @Override
	    public boolean deleteBooking(BookingRequestPojo Bookingpojo ) {
	        try {
	            Optional<Booking> bookingOpt = bookingRepository.findById(Bookingpojo.getId());
	            
	            if (bookingOpt.isPresent()) {
	    			Booking bookingInstance = bookingOpt.get();
	    			ParkingSlot slot =bookingInstance.getParkingSlot();

	    			
					
						ParkingSlot slotinfo = parkingSlotRepository.findById(slot.getSlot_id())
								.orElseThrow(() -> new RuntimeException("Slot not found"));
						

	    			slotinfo.setStatus("Vacant");

	    			bookingRepository.delete(bookingInstance);
	    			return true;
	    		} else {
	    			return false ;
	    		}
	        }catch (Exception e) {
	        	return false;   }
	        }

		@Override
		public List<Booking> getUserWiseBookingData(BookingRequestPojo Bookingpojo) {
			 try {
				  List<Booking> bookinglist= bookingRepository.findByUser_Id(Bookingpojo.getId());
				 
				  return bookinglist;
				 
			 } catch (Exception e) {
				 
				 return null;
			 }
		}
}