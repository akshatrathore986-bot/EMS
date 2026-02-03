<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apply Leave - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Apply for Leave</h1>
                    <a href="${pageContext.request.contextPath}/employee/leave-list" class="btn btn-outline">View Leave History</a>
                </div>
                
                <c:if test="${success != null}">
                    <div class="alert alert-success">${success}</div>
                </c:if>
                
                <c:if test="${error != null}">
                    <div class="alert alert-error">${error}</div>
                </c:if>
                
                <div class="form-container">
                    <form action="${pageContext.request.contextPath}/employee/leave-request" 
                          method="post" enctype="multipart/form-data" class="leave-form">
                        
                        <div class="form-section">
                            <h3>Leave Details</h3>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="leaveType" class="form-label">Leave Type *</label>
                                    <select id="leaveType" name="leaveType" class="form-control" required>
                                        <option value="">Select Leave Type</option>
                                        <option value="CL">Casual Leave (CL)</option>
                                        <option value="SL">Sick Leave (SL)</option>
                                        <option value="PL">Privilege Leave (PL)</option>
                                        <option value="LWP">Leave Without Pay (LWP)</option>
                                    </select>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="fromDate" class="form-label">From Date *</label>
                                    <input type="date" id="fromDate" name="fromDate" 
                                           class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="toDate" class="form-label">To Date *</label>
                                    <input type="date" id="toDate" name="toDate" 
                                           class="form-control" required>
                                </div>
                            </div>
                            
                            <div class="form-group">
                                <label for="reason" class="form-label">Reason *</label>
                                <textarea id="reason" name="reason" class="form-control" 
                                          rows="4" required placeholder="Enter reason for leave"></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="supportingFile" class="form-label">Supporting Document (Optional)</label>
                                <input type="file" id="supportingFile" name="supportingFile" 
                                       class="form-control" accept=".pdf,.jpg,.jpeg,.png">
                                <small>Upload medical certificate or other supporting documents (Max 5MB)</small>
                            </div>
                        </div>
                        
                        <div class="leave-balance">
                            <h3>Leave Balance</h3>
                            <div class="balance-grid">
                                <div class="balance-item">
                                    <span class="balance-label">Casual Leave:</span>
                                    <span class="balance-value">12 days</span>
                                </div>
                                <div class="balance-item">
                                    <span class="balance-label">Sick Leave:</span>
                                    <span class="balance-value">10 days</span>
                                </div>
                                <div class="balance-item">
                                    <span class="balance-label">Privilege Leave:</span>
                                    <span class="balance-value">15 days</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Submit Leave Request</button>
                            <button type="reset" class="btn btn-outline">Reset Form</button>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
    <script>
        document.getElementById('fromDate').addEventListener('change', function() {
            document.getElementById('toDate').min = this.value;
        });
    </script>
</body>
</html>
