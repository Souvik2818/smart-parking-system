package com.parking.model;

import java.io.Serializable;
import java.util.UUID;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;

@Entity
@Table(name = "Booking_Info")

public class Booking implements Serializable {


	@Id
    @Column(name = "BOOKING_ID", length = 100)
    private String bookingId = UUID.randomUUID().toString().toUpperCase();

    @ManyToOne
    @JoinColumn(name = "USER_ID", nullable = true)
    private User user;

    @ManyToOne
    @JoinColumn(name = "SLOT_ID", nullable = false)
    private ParkingSlot parkingSlot;

    @Column(name = "BOOKING_TIME", nullable = false)
    private String bookingTime;

    @Column(name = "CHECK_IN_TIME")
    private String checkInTime;

    @Column(name = "CHECK_OUT_TIME")
    private String checkOutTime;

    @Column(name = "STATUS", length = 20, nullable = false)
    @NotNull
    private String status;  // Booked, Cancelled, Completed (Stored as a String)
    
    @Column(name = "VEHICLE_NUMBER", length = 50)
    private String vehicleNumber;
    
    @Column(name = "VEHICLE_TYPE", length = 50)
    private String vehicleType;
    
    @Column(name = "PAYMENT_AMOUNT")
    private Double paymentAmount;
    
    @Column(name = "PAYMENT_MODE", length = 20)
    private String paymentMode;  
    
    @Column(name = "SLOT_NUMBER", length = 50)
    private String slotNumber;
    
    @Column(name = "BOOKING_TYPE", length = 50)
    private String bookingType;

    
    @Column(name = "VEHICLE_CATEGORY", length = 50)
    private String vehicleCategory;


    public String getBookingType() {
		return bookingType;
	}

	public void setBookingType(String bookingType) {
		this.bookingType = bookingType;
	}

	public String getSlotNumber() {
		return slotNumber;
	}

	public void setSlotNumber(String slotNumber) {
		this.slotNumber = slotNumber;
	}

	public String getVehicleNumber() {
		return vehicleNumber;
	}

	public void setVehicleNumber(String vehicleNumber) {
		this.vehicleNumber = vehicleNumber;
	}

	public String getVehicleType() {
		return vehicleType;
	}

	public void setVehicleType(String vehicleType) {
		this.vehicleType = vehicleType;
	}

	public Double getPaymentAmount() {
		return paymentAmount;
	}

	public void setPaymentAmount(Double paymentAmount) {
		this.paymentAmount = paymentAmount;
	}

	public String getPaymentMode() {
		return paymentMode;
	}

	public void setPaymentMode(String paymentMode) {
		this.paymentMode = paymentMode;
	}

	// Getters and Setters
    public String getBookingId() {
        return bookingId;
    }

    public void setBookingId(String bookingId) {
        this.bookingId = bookingId;
    }

    public User getUser() {
        return user;
    }

    public void setUser(User user) {
        this.user = user;
    }

    public ParkingSlot getParkingSlot() {
        return parkingSlot;
    }

    public void setParkingSlot(ParkingSlot parkingSlot) {
        this.parkingSlot = parkingSlot;
    }

    public String getBookingTime() {
        return bookingTime;
    }

    public void setBookingTime(String bookingTime) {
        this.bookingTime = bookingTime;
    }

    public String getCheckInTime() {
        return checkInTime;
    }

    public void setCheckInTime(String checkInTime) {
        this.checkInTime = checkInTime;
    }

    public String getCheckOutTime() {
        return checkOutTime;
    }

    public void setCheckOutTime(String checkOutTime) {
        this.checkOutTime = checkOutTime;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

	public String getVehicleCategory() {
		return vehicleCategory;
	}

	public void setVehicleCategory(String vehicleCategory) {
		this.vehicleCategory = vehicleCategory;
	}
    
    
}
