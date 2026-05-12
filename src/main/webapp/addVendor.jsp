<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if user is logged in
    if (session.getAttribute("loggedIn") == null || !(Boolean)session.getAttribute("loggedIn")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Vendor - Vendor Analytics</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: #f5f7fa;
        }
        
        .navbar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 15px 0;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        
        .navbar-brand {
            color: white !important;
            font-weight: 700;
            font-size: 22px;
        }
        
        .navbar .btn-back {
            background: rgba(255, 255, 255, 0.2);
            border: 2px solid white;
            color: white;
            padding: 8px 20px;
            border-radius: 8px;
            font-weight: 500;
            text-decoration: none;
            transition: all 0.3s ease;
        }
        
        .navbar .btn-back:hover {
            background: white;
            color: #667eea;
        }
        
        .container {
            max-width: 800px;
            padding: 40px 20px;
        }
        
        .form-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
            padding: 40px;
        }
        
        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .form-header h2 {
            color: #667eea;
            font-weight: 700;
            margin-bottom: 10px;
        }
        
        .form-header p {
            color: #6c757d;
            font-size: 14px;
        }
        
        .form-label {
            font-weight: 600;
            color: #495057;
            margin-bottom: 8px;
        }
        
        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 10px;
            padding: 12px 15px;
            font-size: 14px;
            transition: all 0.3s ease;
        }
        
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        
        .input-group-text {
            background: #f8f9fa;
            border: 2px solid #e9ecef;
            border-right: none;
            border-radius: 10px 0 0 10px;
            color: #667eea;
            font-weight: 500;
        }
        
        .input-group .form-control {
            border-left: none;
            border-radius: 0 10px 10px 0;
        }
        
        .btn-submit {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            color: white;
            font-weight: 600;
            font-size: 16px;
            margin-top: 20px;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
        }
        
        .info-box {
            background: #e7f3ff;
            border-left: 4px solid #3b82f6;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 13px;
            color: #495057;
        }
        
        .info-box i {
            color: #3b82f6;
            margin-right: 8px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="container-fluid px-4">
            <span class="navbar-brand"><i class="fas fa-chart-line"></i> Vendor Performance Analytics</span>
            <a href="dashboard.jsp" class="btn-back"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
        </div>
    </nav>
    
    <div class="container">
        <div class="form-card">
            <div class="form-header">
                <h2><i class="fas fa-plus-circle"></i> Add New Vendor</h2>
                <p>Enter vendor details to add to the system</p>
            </div>
            
            <div class="info-box">
                <i class="fas fa-info-circle"></i>
                <strong>Note:</strong> Performance score and status will be calculated automatically based on the metrics you provide.
            </div>
            
            <form id="addVendorForm">
                <div class="row">
                    <div class="col-md-12 mb-3">
                        <label for="name" class="form-label">Vendor Name <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-building"></i></span>
                            <input type="text" class="form-control" id="name" name="name" 
                                   placeholder="Enter vendor name" required>
                        </div>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="rating" class="form-label">Rating (1-5) <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-star"></i></span>
                            <input type="number" class="form-control" id="rating" name="rating" 
                                   placeholder="e.g., 4.5" min="1" max="5" step="0.1" required>
                        </div>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="qualityScore" class="form-label">Quality Score (0-100) <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-certificate"></i></span>
                            <input type="number" class="form-control" id="qualityScore" name="qualityScore" 
                                   placeholder="e.g., 85.5" min="0" max="100" step="0.1" required>
                        </div>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="deliveryTime" class="form-label">Delivery Time (days) <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-truck"></i></span>
                            <input type="number" name="deliveryTime" class="form-control" min="1" max="10" title="Delivery time must be between 1 and 10 days" required>
                        </div>
                    </div>
                    
                    <div class="col-md-6 mb-3">
                        <label for="returnRate" class="form-label">Return Rate (%) <span class="text-danger">*</span></label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-undo"></i></span>
                            <input type="number" class="form-control" id="returnRate" name="returnRate" 
       placeholder="e.g., 2.5" min="0" max="20" step="0.1" title="Return rate must be between 0 and 20%" required>
                        </div>
                    </div>
                </div>
                
                <button type="submit" class="btn btn-submit">
                    <i class="fas fa-save"></i> Add Vendor
                </button>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.getElementById('addVendorForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            // Get form data
            const formData = new FormData(this);
            const params = new URLSearchParams(formData);
            
            // Validate inputs
            const rating = parseFloat(formData.get('rating'));
            const qualityScore = parseFloat(formData.get('qualityScore'));
            const returnRate = parseFloat(formData.get('returnRate'));
            
            if (rating < 1 || rating > 5) {
                alert('Rating must be between 1 and 5');
                return;
            }
            
            if (qualityScore < 0 || qualityScore > 100) {
                alert('Quality Score must be between 0 and 100');
                return;
            }
            
if (returnRate < 0 || returnRate > 20) {
    alert('Return Rate must be between 0 and 20%'); 
    return;
}
            
            // Submit form
            fetch('vendors/', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                },
                body: params
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert('Vendor added successfully!');
                    window.location.href = 'dashboard.jsp';
                } else {
                    alert('Failed to add vendor: ' + data.message);
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Error adding vendor. Please try again.');
            });
        });
    </script>
</body>
</html>