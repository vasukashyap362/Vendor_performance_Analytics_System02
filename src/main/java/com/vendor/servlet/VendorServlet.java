package com.vendor.servlet;

import com.google.gson.Gson;
import com.vendor.dao.VendorDAO;
import com.vendor.model.Vendor;
import com.vendor.dao.VendorDAO.DashboardStats;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/vendors/*")
public class VendorServlet extends HttpServlet {
    
    private VendorDAO vendorDAO;
    private Gson gson;
    
    @Override
    public void init() throws ServletException {
        vendorDAO = new VendorDAO();
        gson = new Gson();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String pathInfo = request.getPathInfo();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        
        try {
            if (pathInfo == null || pathInfo.equals("/")) {
                
                String searchTerm = request.getParameter("search");
                String topN = request.getParameter("topN");
                String minRating = request.getParameter("minRating");
                
                List<Vendor> vendors;
                
                if (searchTerm != null && !searchTerm.isEmpty()) {
                    vendors = vendorDAO.searchVendors(searchTerm);
                } else if (topN != null && !topN.isEmpty()) {
                    int limit = Integer.parseInt(topN);
                    vendors = vendorDAO.getTopVendors(limit);
                } else if (minRating != null && !minRating.isEmpty()) {
                    double rating = Double.parseDouble(minRating);
                    vendors = vendorDAO.getVendorsByMinRating(rating);
                } else {
                    vendors = vendorDAO.getAllVendors();
                }
                
                out.print(gson.toJson(vendors));
                
            } else if (pathInfo.equals("/stats")) {
                
                DashboardStats stats = vendorDAO.getDashboardStats();
                out.print(gson.toJson(stats));
                
            } else {
                
                int id = Integer.parseInt(pathInfo.substring(1));
                Vendor vendor = vendorDAO.getVendorById(id);
                
                if (vendor != null) {
                    out.print(gson.toJson(vendor));
                } else {
                    response.setStatus(HttpServletResponse.SC_NOT_FOUND);
                    out.print("{\"error\":\"Vendor not found\"}");
                }
            }
            
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        
        try {
            String name = request.getParameter("name");
            double rating = Double.parseDouble(request.getParameter("rating"));
            double qualityScore = Double.parseDouble(request.getParameter("qualityScore"));
            int deliveryTime = Integer.parseInt(request.getParameter("deliveryTime"));
            
            // --- VALIDATION FOR DELIVERY TIME ---
            if (deliveryTime < 1 || deliveryTime > 10) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"message\":\"Invalid Delivery Time! Must be between 1 and 10 days.\"}");
                return;
            }
            
            double returnRate = Double.parseDouble(request.getParameter("returnRate"));
            
            // --- VALIDATION FOR RETURN RATE ---
            if (returnRate < 0.0 || returnRate > 20.0) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"message\":\"Invalid Return Rate! Must be between 0 and 20%.\"}");
                return;
            }
            
            Vendor vendor = new Vendor();
            vendor.setName(name);
            vendor.setRating(rating);
            vendor.setQualityScore(qualityScore);
            vendor.setDeliveryTime(deliveryTime);
            vendor.setReturnRate(returnRate);
            
            boolean success = vendorDAO.addVendor(vendor);
            
            if (success) {
                response.setStatus(HttpServletResponse.SC_CREATED);
                out.print("{\"success\":true,\"message\":\"Vendor added successfully\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"success\":false,\"message\":\"Failed to add vendor\"}");
            }
            
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }
    
    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        
        try {
            String pathInfo = request.getPathInfo();
            
            if (pathInfo == null || pathInfo.equals("/")) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"message\":\"Vendor ID required\"}");
                return;
            }
            
            int id = Integer.parseInt(pathInfo.substring(1));
            
            String name = request.getParameter("name");
            double rating = Double.parseDouble(request.getParameter("rating"));
            double qualityScore = Double.parseDouble(request.getParameter("qualityScore"));
            int deliveryTime = Integer.parseInt(request.getParameter("deliveryTime"));
            
            // --- VALIDATION FOR DELIVERY TIME ---
            if (deliveryTime < 1 || deliveryTime > 10) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"message\":\"Invalid Delivery Time! Must be between 1 and 10 days.\"}");
                return;
            }
            
            double returnRate = Double.parseDouble(request.getParameter("returnRate"));
            
            // --- VALIDATION FOR RETURN RATE ---
            if (returnRate < 0.0 || returnRate > 20.0) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"message\":\"Invalid Return Rate! Must be between 0 and 20%.\"}");
                return;
            }
            
            Vendor vendor = new Vendor();
            vendor.setId(id);
            vendor.setName(name);
            vendor.setRating(rating);
            vendor.setQualityScore(qualityScore);
            vendor.setDeliveryTime(deliveryTime);
            vendor.setReturnRate(returnRate);
            
            boolean success = vendorDAO.updateVendor(vendor);
            
            if (success) {
                out.print("{\"success\":true,\"message\":\"Vendor updated successfully\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"success\":false,\"message\":\"Failed to update vendor\"}");
            }
            
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }
    
    @Override
    protected void doDelete(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        PrintWriter out = response.getWriter();
        
        try {
            String pathInfo = request.getPathInfo();
            
            if (pathInfo == null || pathInfo.equals("/")) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.print("{\"success\":false,\"message\":\"Vendor ID required\"}");
                return;
            }
            
            int id = Integer.parseInt(pathInfo.substring(1));
            boolean success = vendorDAO.deleteVendor(id);
            
            if (success) {
                out.print("{\"success\":true,\"message\":\"Vendor deleted successfully\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.print("{\"success\":false,\"message\":\"Failed to delete vendor\"}");
            }
            
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.print("{\"success\":false,\"message\":\"" + e.getMessage() + "\"}");
        }
    }
}