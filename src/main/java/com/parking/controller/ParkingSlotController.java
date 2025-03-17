package com.parking.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.parking.model.ParkingSlot;
import com.parking.service.ParkingSlotService;

@RestController
@RequestMapping("/parking")

public class ParkingSlotController {

	@Autowired
    private ParkingSlotService parkingSlotService;

    @GetMapping("/getAllslots")
    public List<ParkingSlot> getAllSlots() {
        return parkingSlotService.getAllSlots();
    }

    
    @GetMapping("/slots/{id}")
    public Optional<ParkingSlot> getSlotById(@PathVariable String id) {
        return parkingSlotService.getSlotById(id);
    }

    @PostMapping("/slots")
    public ParkingSlot createSlot(@RequestBody ParkingSlot slot) {
        return parkingSlotService.saveSlot(slot);
    }

    @DeleteMapping("/Deleteslots/{id}")
    public void deleteSlot(@PathVariable String id) {
        parkingSlotService.deleteSlot(id);
    }

}
