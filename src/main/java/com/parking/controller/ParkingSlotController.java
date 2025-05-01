package com.parking.controller;

import java.util.List;
import java.util.Objects;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.server.ResponseStatusException;

import com.parking.model.ParkingSlot;
import com.parking.model.User;
import com.parking.repository.ParkingSlotRepository;
import com.parking.request.ParkingSlotPojo;
import com.parking.request.UserinfoClientPojo;
import com.parking.service.ParkingService;
import com.parking.service.UserService;


@Controller

public class ParkingSlotController {
	
	@Autowired
	private ParkingSlotRepository parkingRepo;

	
	@RequestMapping("/manageSlot")
	public String showManageSlotPage() {
	    return "admin/Manageslot"; 
	}

	@RequestMapping("/addSlot")
	public String addSlotModal() {
		return "admin/modal/addSlot";
	}

	@RequestMapping("/updateSlot")
	public String updateSlotModal() {
		return "admin/modal/updateSlot";
	}
	
	@RequestMapping("/viewSlots")
	public String showViewSlotsPage() {
	    return "user/viewSlots"; 
	}
	
	 @RequestMapping(value = "/vacant", method = RequestMethod.GET)
	    public List<ParkingSlot> getVacantSlots() {
	        return parkingService.vacantSlot();
	    }
	
	@Autowired
	private ParkingService parkingService;
	
	@RequestMapping(value = "/createParking", method = RequestMethod.POST)
	public ResponseEntity<?> createParking(@RequestBody ParkingSlotPojo Parking) {
		
	  ParkingSlot parkinginstance = parkingService.saveParkingData(Parking);
		if (Objects.nonNull(parkinginstance)) {
			return new ResponseEntity<ParkingSlot>(parkinginstance, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}
	}
	
	@RequestMapping("/getAllParking")
	@ResponseBody
	public ResponseEntity<?> getAllParkingSlot() {
		List<ParkingSlot> parking = parkingService.findAllParkingSlot();
		if (Objects.nonNull(parking)) {
			return new ResponseEntity<List<ParkingSlot>>(parking, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}
	}
	
	@RequestMapping(value = "/getParkingById_Ajax", method = RequestMethod.GET)
	public ResponseEntity<?> getParking(@RequestParam("id") String id) {
		
		ParkingSlotPojo clientData = new ParkingSlotPojo();
		clientData.setSlot_ids(id);
		ParkingSlot parkinginstance = parkingService.getParkingSlotById(clientData);
		if (Objects.nonNull(parkinginstance)) {
			return new ResponseEntity<ParkingSlot>(parkinginstance, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}

	}

	
	@RequestMapping(value = "/updateParking_Ajax", method = RequestMethod.PUT)
	public ResponseEntity<?> updateParking(@RequestParam("id") String id, @RequestBody ParkingSlotPojo clientData) throws Exception {


		clientData.setSlot_ids(id);
		ParkingSlot parkinginstance = parkingService.updateParkingSlot(clientData);
		
		if (Objects.nonNull(parkinginstance)) {
			return new ResponseEntity<ParkingSlot>(parkinginstance, HttpStatus.OK);
		} else {
			return new ResponseEntity<String>("Not save", HttpStatus.BAD_REQUEST);
		}
	}

	@RequestMapping(value = "/deleteParking_Ajax", method = RequestMethod.GET)
	public ResponseEntity<?> deleteParkingSlot(@RequestParam("id") String id) {

		ParkingSlotPojo clientData = new ParkingSlotPojo();
		clientData.setSlot_ids(id);
		if (parkingService.deleteParkingSlot(clientData)) {
			return new ResponseEntity<Boolean>(true, HttpStatus.OK);
		} else {
			throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No Parking availabe in this ID");
		}
		
	}
}


