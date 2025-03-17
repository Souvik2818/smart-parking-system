package com.parking.model;

import java.io.Serializable;
import java.util.UUID;

import javax.persistence.*;

@Entity
@Table(name = "parking_slot")
public class ParkingSlot implements Serializable {

    @Id
    @Column(name = "slot_id",length=100)
    private String slot_id=UUID.randomUUID().toString().toUpperCase();
    

    @Column(name = "slot_number", unique=true, nullable = false) // Removed unique = true if not needed
    private String slotNumber;

    @Column(name = "location", nullable = false) 
    private String location;

  
    @Column(name = "status", nullable = false)
    private String status;

    // Default constructor
    public ParkingSlot() {}

    // Parameterized constructor
    public ParkingSlot(String slotNumber, String location, String status) {
        this.slotNumber = slotNumber;
        this.location = location;
        this.status = status;
    }

    // Getters and Setters
    public String getSlotId() {
        return slot_id;
    }

    public void setSlotId(String slotId) {
        this.slot_id = slotId;
    }

    public String getSlotNumber() {
        return slotNumber;
    }

    public void setSlotNumber(String slotNumber) {
        this.slotNumber = slotNumber;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "ParkingSlot{" +
                "slotId=" + slot_id +
                ", slotNumber='" + slotNumber + '\'' +
                ", location='" + location + '\'' +
                ", status=" + status +
                '}';
    }
}
