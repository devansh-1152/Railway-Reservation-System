package com.net.bean;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.concurrent.TimeUnit;

public class TrainBean {
    private int trainId;
    private String trainName;
    private String trainNumber;
    private String fromStation;
    private String toStation;
    private String departureTime;
    private String arrivalTime;
    private String duration;
    public String getDuration() {
		return duration;
	}

	public void setDuration(String duration) {
		this.duration = duration;
	}

	public int getAvailableSeats() {
		return availableSeats;
	}

	public void setAvailableSeats(int availableSeats) {
		this.availableSeats = availableSeats;
	}

	public double getPrice() {
		return price;
	}

	public void setPrice(double price) {
		this.price = price;
	}

	private int availableSeats;
    private double price;
    private int sleeperSeats;
    private int acSeats;
    private int chairCarSeats;
    private String status;
    private int waitingList;

    // Default constructor
    public TrainBean() {
        this.status = "Available";
        this.waitingList = 0;
    }

    // Getters and Setters
    public int getTrainId() {
        return trainId;
    }

    public void setTrainId(int trainId) {
        this.trainId = trainId;
    }

    public String getTrainName() {
        return trainName;
    }

    public void setTrainName(String trainName) {
        this.trainName = trainName;
    }

    public String getTrainNumber() {
        return trainNumber;
    }

    public void setTrainNumber(String trainNumber) {
        this.trainNumber = trainNumber;
    }

    public String getFromStation() {
        return fromStation;
    }

    public void setFromStation(String fromStation) {
        this.fromStation = fromStation;
    }

    public String getToStation() {
        return toStation;
    }

    public void setToStation(String toStation) {
        this.toStation = toStation;
    }

    public String getDepartureTime() {
        return departureTime;
    }

    public void setDepartureTime(String departureTime) {
        this.departureTime = departureTime;
    }

    public String getArrivalTime() {
        return arrivalTime;
    }

    public void setArrivalTime(String arrivalTime) {
        this.arrivalTime = arrivalTime;
    }

    public int getSleeperSeats() {
        return sleeperSeats;
    }

    public void setSleeperSeats(int sleeperSeats) {
        this.sleeperSeats = sleeperSeats;
    }

    public int getAcSeats() {
        return acSeats;
    }

    public void setAcSeats(int acSeats) {
        this.acSeats = acSeats;
    }

    public int getChairCarSeats() {
        return chairCarSeats;
    }

    public void setChairCarSeats(int chairCarSeats) {
        this.chairCarSeats = chairCarSeats;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getWaitingList() {
        return waitingList;
    }

    public void setWaitingList(int waitingList) {
        this.waitingList = waitingList;
    }

    // Calculate travel duration
    public String getTravelDuration() {
        try {
            SimpleDateFormat format = new SimpleDateFormat("HH:mm");
            Date departure = format.parse(departureTime);
            Date arrival = format.parse(arrivalTime);
            
            long diff = arrival.getTime() - departure.getTime();
            long hours = TimeUnit.MILLISECONDS.toHours(diff);
            long minutes = TimeUnit.MILLISECONDS.toMinutes(diff) % 60;
            
            return hours + "h " + minutes + "m";
        } catch (Exception e) {
            return "N/A";
        }
    }

    // Helper method to check seat availability
    public boolean hasAvailableSeats(String travelClass) {
        switch (travelClass.toLowerCase()) {
            case "sleeper":
                return sleeperSeats > 0;
            case "ac":
                return acSeats > 0;
            case "chair car":
                return chairCarSeats > 0;
            default:
                return false;
        }
    }

    // Method to update status based on seat availability
    public void updateStatus() {
        if (sleeperSeats <= 0 && acSeats <= 0 && chairCarSeats <= 0) {
            status = "Full";
        } else if (waitingList > 0) {
            status = "Waiting";
        } else {
            status = "Available";
        }
    }
}