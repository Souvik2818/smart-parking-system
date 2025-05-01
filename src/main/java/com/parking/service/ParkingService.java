package com.parking.service;

import java.util.List;

import com.parking.model.ParkingSlot;
import com.parking.model.User;
import com.parking.request.ParkingSlotPojo;
import com.parking.request.UserinfoClientPojo;

public interface ParkingService {

	ParkingSlot saveParkingData(ParkingSlotPojo ParkingPojo);
	List<ParkingSlot> findAllParkingSlot();
	ParkingSlot getParkingSlotById(ParkingSlotPojo ParkingPojo);
	ParkingSlot updateParkingSlot(ParkingSlotPojo ParkingPojo);
	boolean deleteParkingSlot(ParkingSlotPojo ParkingPojo);
	List<ParkingSlot> vacantSlot();
}
