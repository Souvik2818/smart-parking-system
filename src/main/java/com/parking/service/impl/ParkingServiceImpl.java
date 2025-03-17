package com.parking.service.impl;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.parking.model.ParkingSlot;
import com.parking.repository.ParkingSlotRepository;
import com.parking.service.ParkingSlotService;
@Service
public class ParkingServiceImpl implements  ParkingSlotService  {


@Autowired
private ParkingSlotRepository parkingSlotRepository;

public List<ParkingSlot> getAllSlots() {
    return parkingSlotRepository.findAll();
}

public Optional<ParkingSlot> getSlotById(String id) {
    return parkingSlotRepository.findById(id);
}

public ParkingSlot saveSlot(ParkingSlot slot) {
    return parkingSlotRepository.save(slot);
}

public void deleteSlot(String id) {
    parkingSlotRepository.deleteById(id);
}
   

   

}
