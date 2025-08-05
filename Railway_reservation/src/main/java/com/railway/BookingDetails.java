package com.railway;

import java.io.Serializable;

public class BookingDetails implements Serializable {
    public int trainId, age, seats;
    public String passengerName, gender;
    public double totalFare;

    public BookingDetails(int trainId, String passengerName, int age, String gender, int seats, double totalFare) {
        this.trainId = trainId;
        this.passengerName = passengerName;
        this.age = age;
        this.gender = gender;
        this.seats = seats;
        this.totalFare = totalFare;
    }

    // Optionally add getters/setters if needed
}

