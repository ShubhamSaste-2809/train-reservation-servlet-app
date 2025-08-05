package com.railway;

import java.sql.Date; 

public class Train {
    private int id;
    private String name;
    private String source;
    private String destination;
   
    private Date date;       
    private int seats;      
    private double fare; 
    

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getSource() { return source; }
    public void setSource(String source) { this.source = source; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    
    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    public int getSeats() { return seats; }
    public void setSeats(int seats) { this.seats = seats; }
    
    public double getFare() {
        return fare;
    }

    public void setFare(double fare) {
        this.fare = fare;
    }


}


