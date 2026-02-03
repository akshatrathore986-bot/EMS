<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Dashboard</h1>
                    <p>Welcome back, ${employee.firstName} ${employee.lastName}</p>
                </div>
                
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #4CAF50;">📅</div>
                        <div class="stat-details">
                            <h3>Present Days</h3>
                            <p class="stat-value">${presentDays}</p>
                            <span class="stat-label">This month</span>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #f44336;">❌</div>
                        <div class="stat-details">
                            <h3>Absent Days</h3>
                            <p class="stat-value">${absentDays}</p>
                            <span class="stat-label">This month</span>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #FF9800;">🏖️</div>
                        <div class="stat-details">
                            <h3>Pending Leaves</h3>
                            <p class="stat-value">${pendingLeaves.size()}</p>
                            <span class="stat-label">Awaiting approval</span>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #2196F3;">⭐</div>
                        <div class="stat-details">
                            <h3>Performance</h3>
                            <p class="stat-value">
                                <c:choose>
                                    <c:when test="${latestPerformance != null}">
                                        <fmt:formatNumber value="${latestPerformance.overallRating}" maxFractionDigits="1"/>/5
                                    </c:when>
                                    <c:otherwise>N/A</c:otherwise>
                                </c:choose>
                            </p>
                            <span class="stat-label">Latest rating</span>
                        </div>
                    </div>
                </div>
                
                <div class="dashboard-grid">
                    <div class="dashboard-card">
                        <div class="card-header">
                            <h3>Quick Actions</h3>
                        </div>
                        <div class="card-body">
                            <div class="quick-actions">
                                <a href="${pageContext.request.contextPath}/employee/attendance" class="action-btn">
                                    <span class="action-icon">📅</span>
                                    <span>Mark Attendance</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/employee/leave-request" class="action-btn">
                                    <span class="action-icon">📝</span>
                                    <span>Apply Leave</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/employee/profile" class="action-btn">
                                    <span class="action-icon">👤</span>
                                    <span>View Profile</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/employee/salary-slip" class="action-btn">
                                    <span class="action-icon">💰</span>
                                    <span>Salary Slip</span>
                                </a>
                            </div>
                        </div>
                    </div>
                    
                    <div class="dashboard-card">
                        <div class="card-header">
                            <h3>Recent Leave Requests</h3>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${pendingLeaves.size() > 0}">
                                    <div class="leave-list">
                                        <c:forEach items="${pendingLeaves}" var="leave" begin="0" end="2">
                                            <div class="leave-item">
                                                <div class="leave-info">
                                                    <strong>${leave.leaveType}</strong>
                                                    <p><fmt:formatDate value="${leave.fromDate}" pattern="dd MMM yyyy"/> - 
                                                       <fmt:formatDate value="${leave.toDate}" pattern="dd MMM yyyy"/></p>
                                                </div>
                                                <span class="badge badge-warning">Pending</span>
                                            </div>
                                        </c:forEach>
                                    </div>
                                    <a href="${pageContext.request.contextPath}/employee/leave-list" class="view-all-link">View All Leaves →</a>
                                </c:when>
                                <c:otherwise>
                                    <p class="empty-state">No pending leave requests</p>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>
                
                <div class="dashboard-card">
                    <div class="card-header">
                        <h3>Personal Information</h3>
                    </div>
                    <div class="card-body">
                        <div class="info-grid">
                            <div class="info-item">
                                <label>Employee ID:</label>
                                <span>${employee.employeeCode}</span>
                            </div>
                            <div class="info-item">
                                <label>Department:</label>
                                <span>${employee.department.deptName}</span>
                            </div>
                            <div class="info-item">
                                <label>Designation:</label>
                                <span>${employee.designation}</span>
                            </div>
                            <div class="info-item">
                                <label>Date of Joining:</label>
                                <span><fmt:formatDate value="${employee.dateOfJoining}" pattern="dd MMM yyyy"/></span>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
