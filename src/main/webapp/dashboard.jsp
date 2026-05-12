<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if user is logged in
    if (session.getAttribute("loggedIn") == null || !(Boolean)session.getAttribute("loggedIn")) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Vendor Analytics</title>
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
        
        .navbar .btn-logout {
            background: rgba(255, 255, 255, 0.2);
            border: 2px solid white;
            color: white;
            padding: 8px 20px;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        
        .navbar .btn-logout:hover {
            background: white;
            color: #667eea;
        }
        
        .container-fluid {
            padding: 30px;
        }
        
        .stats-row {
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 25px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border-left: 4px solid;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }
        
        .stat-card.purple { border-left-color: #667eea; }
        .stat-card.green { border-left-color: #10b981; }
        .stat-card.orange { border-left-color: #f59e0b; }
        .stat-card.red { border-left-color: #ef4444; }
        
        .stat-card .icon {
            width: 50px;
            height: 50px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: white;
            margin-bottom: 15px;
        }
        
        .stat-card.purple .icon { background: #667eea; }
        .stat-card.green .icon { background: #10b981; }
        .stat-card.orange .icon { background: #f59e0b; }
        .stat-card.red .icon { background: #ef4444; }
        
        .stat-card h6 {
            color: #6c757d;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 5px;
        }
        
        .stat-card h3 {
            color: #212529;
            font-size: 28px;
            font-weight: 700;
            margin: 0;
        }
        
        .card {
            background: white;
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            border: none;
            margin-bottom: 30px;
        }
        
        .card-header {
            background: white;
            border-bottom: 2px solid #f1f3f5;
            padding: 20px 25px;
            border-radius: 15px 15px 0 0 !important;
        }
        
        .card-header h5 {
            margin: 0;
            font-weight: 600;
            color: #212529;
        }
        
        .card-body {
            padding: 25px;
        }
        
        .filter-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .form-control, .form-select {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 10px 15px;
            transition: border-color 0.3s ease;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 0.2rem rgba(102, 126, 234, 0.25);
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 8px;
            padding: 10px 25px;
            font-weight: 500;
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
        
        .btn-success {
            background: #10b981;
            border: none;
            border-radius: 8px;
            padding: 10px 25px;
            font-weight: 500;
        }
        
        .table {
            margin: 0;
        }
        
        .table thead th {
            background: #f8f9fa;
            border-bottom: 2px solid #dee2e6;
            color: #495057;
            font-weight: 600;
            padding: 15px;
        }
        
        .table tbody td {
            padding: 15px;
            vertical-align: middle;
        }
        
        .badge {
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 500;
            font-size: 12px;
        }
        
        .badge.bg-success { background: #10b981 !important; }
        .badge.bg-warning { background: #f59e0b !important; }
        .badge.bg-danger { background: #ef4444 !important; }
        
        .btn-sm {
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 13px;
        }
        
        .btn-edit {
            background: #3b82f6;
            border: none;
            color: white;
        }
        
        .btn-delete {
            background: #ef4444;
            border: none;
            color: white;
        }
        
        .search-box {
            position: relative;
            margin-bottom: 20px;
        }
        
        .search-box input {
            padding-left: 45px;
        }
        
        .search-box i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #6c757d;
        }
        
        .chart-container {
            position: relative;
            height: 300px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <div class="container-fluid px-4">
            <span class="navbar-brand"><i class="fas fa-chart-line"></i> Vendor Performance Analytics</span>
            <div>
                <span class="text-white me-3"><i class="fas fa-user"></i> <%= username %></span>
                <a href="logout" class="btn btn-logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </div>
    </nav>
    
    <div class="container-fluid">
        <div class="row stats-row">
            <div class="col-md-3">
                <div class="stat-card purple">
                    <div class="icon"><i class="fas fa-users"></i></div>
                    <h6>Total Vendors</h6>
                    <h3 id="totalVendors">0</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card green">
                    <div class="icon"><i class="fas fa-trophy"></i></div>
                    <h6>Top Performance</h6>
                    <h3 id="topScore">0</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card orange">
                    <div class="icon"><i class="fas fa-chart-bar"></i></div>
                    <h6>Average Score</h6>
                    <h3 id="avgScore">0</h3>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card red">
                    <div class="icon"><i class="fas fa-arrow-down"></i></div>
                    <h6>Lowest Score</h6>
                    <h3 id="minScore">0</h3>
                </div>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header">
                <h5><i class="fas fa-filter"></i> Filters</h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3">
                        <label class="form-label">Top N Vendors</label>
                        <select class="form-select" id="topNFilter">
                            <option value="">All</option>
                            <option value="3">Top 3</option>
                            <option value="5">Top 5</option>
                            <option value="10">Top 10</option>
                        </select>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label">Minimum Rating</label>
                        <input type="number" class="form-control" id="minRatingFilter" 
                               placeholder="e.g., 4.0" min="0" max="5" step="0.1">
                    </div>
                    <div class="col-md-3 d-flex align-items-end">
                        <button class="btn btn-primary w-100" onclick="applyFilters()">
                            <i class="fas fa-check"></i> Apply Filters
                        </button>
                    </div>
                    <div class="col-md-3 d-flex align-items-end">
                        <button class="btn btn-success w-100" onclick="window.location.href='addVendor.jsp'">
                            <i class="fas fa-plus"></i> Add Vendor
                        </button>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="row">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <h5><i class="fas fa-chart-bar"></i> Performance Analysis</h5>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="performanceChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header">
                        <h5><i class="fas fa-chart-pie"></i> Status Distribution</h5>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="statusChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h5><i class="fas fa-table"></i> Vendor List</h5>
            </div>
            <div class="card-body">
                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" class="form-control" id="searchInput" 
                           placeholder="Search vendors by name..." onkeyup="searchVendors()">
                </div>
                
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Vendor Name</th>
                                <th>Rating</th>
                                <th>Quality Score</th>
                                <th>Delivery Time</th>
                                <th>Return Rate</th>
                                <th>Performance Score</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="vendorTableBody">
                            <tr>
                                <td colspan="9" class="text-center">Loading...</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.3.0/dist/chart.umd.min.js"></script>
    <script>
        let allVendors = [];
        let performanceChart = null;
        let statusChart = null;
        
        // Load dashboard data on page load
        window.onload = function() {
            loadDashboardStats();
            loadVendors();
        };
        
        // Load dashboard statistics
        function loadDashboardStats() {
            fetch('vendors/stats')
                .then(response => response.json())
                .then(data => {
                    document.getElementById('totalVendors').textContent = data.totalVendors || 0;
                    document.getElementById('topScore').textContent = data.maxScore ? data.maxScore.toFixed(2) : '0';
                    document.getElementById('avgScore').textContent = data.avgScore ? data.avgScore.toFixed(2) : '0';
                    document.getElementById('minScore').textContent = data.minScore ? data.minScore.toFixed(2) : '0';
                })
                .catch(error => console.error('Error loading stats:', error));
        }
        
        // Load vendors
        function loadVendors(params = '') {
            fetch('vendors/' + params)
                .then(response => response.json())
                .then(data => {
                    allVendors = data;
                    displayVendors(data);
                    updateCharts(data);
                })
                .catch(error => {
                    console.error('Error loading vendors:', error);
                    document.getElementById('vendorTableBody').innerHTML = 
                        '<tr><td colspan="9" class="text-center text-danger">Error loading vendors</td></tr>';
                });
        }
        
        // Display vendors in table
        function displayVendors(vendors) {
            const tbody = document.getElementById('vendorTableBody');
            
            if (vendors.length === 0) {
                tbody.innerHTML = '<tr><td colspan="9" class="text-center">No vendors found</td></tr>';
                return;
            }
            
            let html = '';
            vendors.forEach(vendor => {
                let statusBadge = '';
                if (vendor.status === 'Good') {
                    statusBadge = '<span class="badge bg-success">Good</span>';
                } else if (vendor.status === 'Average') {
                    statusBadge = '<span class="badge bg-warning text-dark">Average</span>';
                } else {
                    statusBadge = '<span class="badge bg-danger">Poor</span>';
                }
                
                html += `
                    <tr>
                        <td>\${vendor.id}</td>
                        <td><strong>\${vendor.name}</strong></td>
                        <td>\${vendor.rating.toFixed(1)}</td>
                        <td>\${vendor.qualityScore.toFixed(2)}</td>
                        <td>\${vendor.deliveryTime} days</td>
                        <td>\${vendor.returnRate.toFixed(2)}%</td>
                        <td><strong>\${vendor.performanceScore.toFixed(2)}</strong></td>
                        <td>\${statusBadge}</td>
                        <td>
                            <button class="btn btn-edit btn-sm" onclick="editVendor(\${vendor.id})">
                                <i class="fas fa-edit"></i>
                            </button>
                            <button class="btn btn-delete btn-sm" onclick="deleteVendor(\${vendor.id})">
                                <i class="fas fa-trash"></i>
                            </button>
                        </td>
                    </tr>
                `;
            });
            tbody.innerHTML = html;
        }
        
        // Update charts
        function updateCharts(vendors) {
            if (vendors.length === 0) return;
            
            // Top 10 vendors for bar chart
            const topVendors = vendors.slice(0, 10);
            const vendorNames = topVendors.map(v => v.name);
            const performanceScores = topVendors.map(v => v.performanceScore);
            
            // Performance Chart
            const ctxPerformance = document.getElementById('performanceChart').getContext('2d');
            if (performanceChart) {
                performanceChart.destroy();
            }
            performanceChart = new Chart(ctxPerformance, {
                type: 'bar',
                data: {
                    labels: vendorNames,
                    datasets: [{
                        label: 'Performance Score',
                        data: performanceScores,
                        backgroundColor: 'rgba(102, 126, 234, 0.8)',
                        borderColor: 'rgba(102, 126, 234, 1)',
                        borderWidth: 2,
                        borderRadius: 8
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            display: false
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });
            
            // Status Distribution Chart
            const goodCount = vendors.filter(v => v.status === 'Good').length;
            const averageCount = vendors.filter(v => v.status === 'Average').length;
            const poorCount = vendors.filter(v => v.status === 'Poor').length;
            
            const ctxStatus = document.getElementById('statusChart').getContext('2d');
            if (statusChart) {
                statusChart.destroy();
            }
            statusChart = new Chart(ctxStatus, {
                type: 'pie',
                data: {
                    labels: ['Good', 'Average', 'Poor'],
                    datasets: [{
                        data: [goodCount, averageCount, poorCount],
                        backgroundColor: ['#10b981', '#f59e0b', '#ef4444'],
                        borderWidth: 2,
                        borderColor: '#fff'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom'
                        }
                    }
                }
            });
        }
        
        // Apply filters
        function applyFilters() {
            const topN = document.getElementById('topNFilter').value;
            const minRating = document.getElementById('minRatingFilter').value;
            
            let params = '?';
            if (topN) params += 'topN=' + topN;
            if (minRating) {
                if (topN) params += '&';
                params += 'minRating=' + minRating;
            }
            
            loadVendors(params);
        }
        
        // Search vendors
        function searchVendors() {
            const searchTerm = document.getElementById('searchInput').value.toLowerCase();
            
            if (searchTerm === '') {
                displayVendors(allVendors);
            } else {
                const filtered = allVendors.filter(vendor => 
                    vendor.name.toLowerCase().includes(searchTerm)
                );
                displayVendors(filtered);
            }
        }
        
        // Edit vendor
        function editVendor(id) {
            window.location.href = 'updateVendor.jsp?id=' + id;
        }
        
        // Delete vendor
        function deleteVendor(id) {
            if (confirm('Are you sure you want to delete this vendor?')) {
                fetch('vendors/' + id, {
                    method: 'DELETE'
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('Vendor deleted successfully!');
                        loadVendors();
                        loadDashboardStats();
                    } else {
                        alert('Failed to delete vendor: ' + data.message);
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Error deleting vendor');
                });
            }
        }
    </script>
</body>
</html>