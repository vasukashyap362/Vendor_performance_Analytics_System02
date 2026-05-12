package com.vendor.dao;

import com.vendor.model.Vendor;
import com.vendor.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VendorDAO {
    
    // Get all vendors
    public List<Vendor> getAllVendors() {
        List<Vendor> vendors = new ArrayList<>();
        String query = "SELECT * FROM vendors ORDER BY performance_score DESC";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            while (rs.next()) {
                Vendor vendor = extractVendorFromResultSet(rs);
                vendors.add(vendor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vendors;
    }
    
    // Get vendor by ID
    public Vendor getVendorById(int id) {
        String query = "SELECT * FROM vendors WHERE id = ?";
        Vendor vendor = null;
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                vendor = extractVendorFromResultSet(rs);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vendor;
    }
    
    // Add new vendor
    public boolean addVendor(Vendor vendor) {
        String query = "INSERT INTO vendors (name, rating, quality_score, delivery_time, return_rate, performance_score, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            // Calculate performance score before inserting
            vendor.calculatePerformanceScore();
            
            pstmt.setString(1, vendor.getName());
            pstmt.setDouble(2, vendor.getRating());
            pstmt.setDouble(3, vendor.getQualityScore());
            pstmt.setInt(4, vendor.getDeliveryTime());
            pstmt.setDouble(5, vendor.getReturnRate());
            pstmt.setDouble(6, vendor.getPerformanceScore());
            pstmt.setString(7, vendor.getStatus());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Update vendor
    public boolean updateVendor(Vendor vendor) {
        String query = "UPDATE vendors SET name = ?, rating = ?, quality_score = ?, delivery_time = ?, return_rate = ?, performance_score = ?, status = ? WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            // Calculate performance score before updating
            vendor.calculatePerformanceScore();
            
            pstmt.setString(1, vendor.getName());
            pstmt.setDouble(2, vendor.getRating());
            pstmt.setDouble(3, vendor.getQualityScore());
            pstmt.setInt(4, vendor.getDeliveryTime());
            pstmt.setDouble(5, vendor.getReturnRate());
            pstmt.setDouble(6, vendor.getPerformanceScore());
            pstmt.setString(7, vendor.getStatus());
            pstmt.setInt(8, vendor.getId());
            
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Delete vendor
    public boolean deleteVendor(int id) {
        String query = "DELETE FROM vendors WHERE id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, id);
            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    // Get top N vendors
    public List<Vendor> getTopVendors(int limit) {
        List<Vendor> vendors = new ArrayList<>();
        String query = "SELECT * FROM vendors ORDER BY performance_score DESC LIMIT ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setInt(1, limit);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Vendor vendor = extractVendorFromResultSet(rs);
                vendors.add(vendor);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vendors;
    }
    
    // Get vendors by minimum rating
    public List<Vendor> getVendorsByMinRating(double minRating) {
        List<Vendor> vendors = new ArrayList<>();
        String query = "SELECT * FROM vendors WHERE rating >= ? ORDER BY performance_score DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setDouble(1, minRating);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Vendor vendor = extractVendorFromResultSet(rs);
                vendors.add(vendor);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vendors;
    }
    
    // Search vendors by name
    public List<Vendor> searchVendors(String searchTerm) {
        List<Vendor> vendors = new ArrayList<>();
        String query = "SELECT * FROM vendors WHERE name LIKE ? ORDER BY performance_score DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            
            pstmt.setString(1, "%" + searchTerm + "%");
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Vendor vendor = extractVendorFromResultSet(rs);
                vendors.add(vendor);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return vendors;
    }
    
    // Get dashboard statistics
    public DashboardStats getDashboardStats() {
        DashboardStats stats = new DashboardStats();
        String query = "SELECT COUNT(*) as total, MAX(performance_score) as max_score, AVG(performance_score) as avg_score, MIN(performance_score) as min_score FROM vendors";
        
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            
            if (rs.next()) {
                stats.totalVendors = rs.getInt("total");
                stats.maxScore = rs.getDouble("max_score");
                stats.avgScore = rs.getDouble("avg_score");
                stats.minScore = rs.getDouble("min_score");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }
    
    // Helper method to extract Vendor from ResultSet
    private Vendor extractVendorFromResultSet(ResultSet rs) throws SQLException {
        Vendor vendor = new Vendor();
        vendor.setId(rs.getInt("id"));
        vendor.setName(rs.getString("name"));
        vendor.setRating(rs.getDouble("rating"));
        vendor.setQualityScore(rs.getDouble("quality_score"));
        vendor.setDeliveryTime(rs.getInt("delivery_time"));
        vendor.setReturnRate(rs.getDouble("return_rate"));
        vendor.setPerformanceScore(rs.getDouble("performance_score"));
        vendor.setStatus(rs.getString("status"));
        vendor.setCreatedAt(rs.getTimestamp("created_at"));
        return vendor;
    }
    
    // Inner class for dashboard statistics
    public static class DashboardStats {
        public int totalVendors;
        public double maxScore;
        public double avgScore;
        public double minScore;
    }
}