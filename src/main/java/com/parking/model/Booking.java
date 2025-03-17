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
    @JoinColumn(name = "USER_ID", nullable = false)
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
}
