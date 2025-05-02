package com.parking.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.ParkingSlot;
import com.parking.model.User;
import com.parking.repository.ParkingSlotRepository;
import com.parking.request.ParkingSlotPojo;
import com.parking.request.UserinfoClientPojo;
import com.parking.service.ParkingService;


@Service
public class ParkingSlotImpl implements ParkingService {
	
	@Autowired
	private ParkingSlotRepository parkingRepo;

public ParkingSlot saveParkingData(ParkingSlotPojo parkingPojo) {
		
		try {
			ParkingSlot ParkingData = new ParkingSlot();
			BeanUtils.copyProperties(parkingPojo, ParkingData);
			return parkingRepo.save(ParkingData);
			
		}catch (Exception e) {
        e.printStackTrace();
          return null;
		}
	}

@Override
public List<ParkingSlot> findAllParkingSlot() {
	try {
		return parkingRepo.findAll();
		
	}catch (Exception e) {

      return null;
	}

}

@Override
public ParkingSlot getParkingSlotById(ParkingSlotPojo ParkingPojo) {
	
	try {
		
		Optional<ParkingSlot> parkingOpt = parkingRepo.findById(ParkingPojo.getSlot_ids());
		if (parkingOpt.isPresent()) {
			
			return parkingOpt.get();
			
		} else {
			
			return null ;
		}
		
	}catch (Exception e) {
		
		return null ;
	}
	
}

public ParkingSlot updateParkingSlot(ParkingSlotPojo ParkingPojo) {
	try {
		Optional<ParkingSlot> parkingOpt = parkingRepo.findById(ParkingPojo.getSlot_ids());
		if (parkingOpt.isPresent()) {
			ParkingSlot parkingInstance = parkingOpt.get();
			parkingInstance.setSlotNumber(ParkingPojo.getSlotNumber());
			parkingInstance.setLocation(ParkingPojo.getLocation());
			parkingInstance.setStatus(ParkingPojo.getStatus());
			parkingInstance.setVehicleCategory(ParkingPojo.getVehicleCategory());
			parkingInstance.setVehicleType(ParkingPojo.getVehicleType());
			parkingInstance.setPrice(ParkingPojo.getPrice());
			parkingInstance	= parkingRepo.save(parkingInstance);
			return parkingInstance;
		} else {
		return null;
		}
		
	}catch (Exception e) {

      return null;
	}
}

public boolean deleteParkingSlot(ParkingSlotPojo ParkingPojo) {
	
	try {
		Optional<ParkingSlot> parkingOpt = parkingRepo.findById(ParkingPojo.getSlot_ids());
		
		if (parkingOpt.isPresent()) {
			ParkingSlot parkingInstance = parkingOpt.get();
			parkingRepo.delete(parkingInstance);
			return true;
		} else {
			return false ;
		}
		
	}catch (Exception e) {

		return false ;		}
}

public List<ParkingSlot> vacantSlot() {
    return parkingRepo.findByStatus("Vacant");
}
}



	


