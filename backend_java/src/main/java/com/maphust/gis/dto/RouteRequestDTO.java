package com.maphust.gis.dto;

public class RouteRequestDTO {
    private double startLat;
    private double startLon;
    private double endLat;
    private double endLon;

    // Explicit Getters and Setters to avoid Lombok compilation issues
    public double getStartLat() { return startLat; }
    public void setStartLat(double startLat) { this.startLat = startLat; }

    public double getStartLon() { return startLon; }
    public void setStartLon(double startLon) { this.startLon = startLon; }

    public double getEndLat() { return endLat; }
    public void setEndLat(double endLat) { this.endLat = endLat; }

    public double getEndLon() { return endLon; }
    public void setEndLon(double endLon) { this.endLon = endLon; }
}
