package com.parking.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.ParkingSlot;
import com.parking.repository.ParkingSlotRepository;
import com.parking.service.impl.ParkingServiceImpl;



public interface ParkingSlotService  {
	
	 public List<ParkingSlot> getAllSlots() ;

	    public Optional<ParkingSlot> getSlotById(String id) ;

	    public ParkingSlot saveSlot(ParkingSlot slot);

	    public void deleteSlot(String id) ;
	       

}
