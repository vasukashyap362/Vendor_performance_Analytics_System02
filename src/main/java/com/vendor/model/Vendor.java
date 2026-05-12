package com.vendor.model;

import java.sql.Timestamp;

public class Vendor {
    private int id;
    private String name;
    private double rating;
    private double qualityScore;
    private int deliveryTime;
    private double returnRate;
    private double performanceScore;
    private String status;
    private Timestamp createdAt;
    
    // Constructors
    public Vendor() {}
    
    public Vendor(int id, String name, double rating, double qualityScore, 
                  int deliveryTime, double returnRate, double performanceScore, 
                  String status, Timestamp createdAt) {
        this.id = id;
        this.name = name;
        this.rating = rating;
        this.qualityScore = qualityScore;
        this.deliveryTime = deliveryTime;
        this.returnRate = returnRate;
        this.performanceScore = performanceScore;
        this.status = status;
        this.createdAt = createdAt;
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public double getRating() {
        return rating;
    }
    
    public void setRating(double rating) {
        this.rating = rating;
    }
    
    public double getQualityScore() {
        return qualityScore;
    }
    
    public void setQualityScore(double qualityScore) {
        this.qualityScore = qualityScore;
    }
    
    public int getDeliveryTime() {
        return deliveryTime;
    }
    
    public void setDeliveryTime(int deliveryTime) {
        this.deliveryTime = deliveryTime;
    }
    
    public double getReturnRate() {
        return returnRate;
    }
    
    public void setReturnRate(double returnRate) {
        this.returnRate = returnRate;
    }
    
    public double getPerformanceScore() {
        return performanceScore;
    }
    
    public void setPerformanceScore(double performanceScore) {
        this.performanceScore = performanceScore;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public Timestamp getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
    
    // Calculate performance score based on metrics
    public void calculatePerformanceScore() {
        // Formula: (rating * 20 + qualityScore * 0.3 - deliveryTime * 0.5 - returnRate * 10)
        this.performanceScore = (rating * 20 + qualityScore * 0.3 - deliveryTime * 0.5 - returnRate * 10);
        
        // Determine status based on performance score
        if (performanceScore >= 80) {
            this.status = "Good";
        } else if (performanceScore >= 60) {
            this.status = "Average";
        } else {
            this.status = "Poor";
        }
    }
}