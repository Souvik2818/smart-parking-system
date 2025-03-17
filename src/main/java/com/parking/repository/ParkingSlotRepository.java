package com.parking.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.parking.model.ParkingSlot;

@Repository

public interface ParkingSlotRepository extends JpaRepository<ParkingSlot,String>{

	
	
	
}
