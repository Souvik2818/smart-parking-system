package com.parking.request;

public class ParkingSlotPojo {
	
	 private String slot_ids;
	 private String slotNumber;
	 private String location;
	 private String status;
	 private String vehicleCategory;
	 private String vehicleType;
	 private String price;
	 private String slotImage;
	 
	 
	 
	
	public String getSlotImage() {
		return slotImage;
	}
	public void setSlotImage(String slotImage) {
		this.slotImage = slotImage;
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
	public String getPrice() {
		return price;
	}
	public void setPrice(String price) {
		this.price = price;
	}
	public String getSlot_ids() {
		return slot_ids;
	}
	public void setSlot_ids(String slot_ids) {
		this.slot_ids = slot_ids;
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
