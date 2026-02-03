<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Attendance Report - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Attendance Reports</h1>
                    <button onclick="window.print()" class="btn btn-primary">Print Report</button>
                </div>
                
                <div class="report-filters">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="reportType">Report Type:</label>
                            <select id="reportType" class="form-control">
                                <option value="daily">Daily Report</option>
                                <option value="monthly">Monthly Report</option>
                                <option value="custom">Custom Date Range</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="startDate">Start Date:</label>
                            <input type="date" id="startDate" class="form-control">
                        </div>
                        <div class="form-group">
                            <label for="endDate">End Date:</label>
                            <input type="date" id="endDate" class="form-control">
                        </div>
                        <div class="form-group">
                            <button onclick="generateReport()" class="btn btn-primary">Generate</button>
                        </div>
                    </div>
                </div>
                
                <div class="report-summary">
                    <div class="summary-card">
                        <h3>Total Employees</h3>
                        <p class="summary-value">50</p>
                    </div>
                    <div class="summary-card">
                        <h3>Present</h3>
                        <p class="summary-value">45</p>
                    </div>
                    <div class="summary-card">
                        <h3>Absent</h3>
                        <p class="summary-value">3</p>
                    </div>
                    <div class="summary-card">
                        <h3>On Leave</h3>
                        <p class="summary-value">2</p>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Detailed Report</h3>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="attendanceReportChart"></canvas>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
