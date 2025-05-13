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
    

    @Column(name = "slot_number", unique=true, nullable = false) 
    private String slotNumber;

    @Column(name = "location", nullable = false) 
    private String location;

  
    @Column(name = "status", nullable = false)
    private String status;
    
    @Column(name = "vehicle_category", nullable = false)
    private String vehicleCategory;
    
    @Column(name = "vehicle_type", nullable = false)
    private String vehicleType;
    
    @Column(name = "price", nullable = false)
    private String price;
    
    @Column(name = "slot_image")
    private String slotImage;

    public String getPrice() {
		return price;
	}

	

	public String getSlotImage() {
		return slotImage;
	}



	public void setSlotImage(String slotImage) {
		this.slotImage = slotImage;
	}



	public void setPrice(String price) {
		this.price = price;
	}

	

	public String getSlot_id() {
		return slot_id;
	}

	public void setSlot_id(String slot_id) {
		this.slot_id = slot_id;
	}

	

	// Default constructor
    public ParkingSlot() {}

 

    // Getters and Setters
    
    
    public String getSlotId() {
        return slot_id;
    }

    public String getVehicleCategory() {
		return vehicleCategory;
	}

	public void setVehicleCategory(String vehicleCategory) {
		this.vehicleCategory = vehicleCategory;
	}

	public String getVehicleType() {
		return vehicleType;
	}

	public void setVehicleType(String vehicleType) {
		this.vehicleType = vehicleType;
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

    
}
