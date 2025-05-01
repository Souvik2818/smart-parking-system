package com.parking.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.parking.model.ParkingSlot;



@Repository

public interface ParkingSlotRepository extends JpaRepository<ParkingSlot,String>{

	 

	List<ParkingSlot> findByStatus(String status);
	
	
	
}
