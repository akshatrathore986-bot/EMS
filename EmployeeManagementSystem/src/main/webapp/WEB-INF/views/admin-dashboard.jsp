<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Admin Dashboard</h1>
                    <p>Welcome back, Administrator</p>
                </div>
                
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #2196F3;">👥</div>
                        <div class="stat-details">
                            <h3>Total Employees</h3>
                            <p class="stat-value">${totalEmployees}</p>
                            <span class="stat-label">Active employees</span>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #FF9800;">📝</div>
                        <div class="stat-details">
                            <h3>Pending Leaves</h3>
                            <p class="stat-value">${pendingLeaves}</p>
                            <span class="stat-label">Awaiting approval</span>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #4CAF50;">📅</div>
                        <div class="stat-details">
                            <h3>Present Today</h3>
                            <p class="stat-value">--</p>
                            <span class="stat-label">Attendance marked</span>
                        </div>
                    </div>
                    
                    <div class="stat-card">
                        <div class="stat-icon" style="background-color: #9C27B0;">⭐</div>
                        <div class="stat-details">
                            <h3>Reviews Pending</h3>
                            <p class="stat-value">--</p>
                            <span class="stat-label">Performance reviews</span>
                        </div>
                    </div>
                </div>
                
                <div class="dashboard-grid">
                    <div class="dashboard-card">
                        <div class="card-header">
                            <h3>Recent Leave Requests</h3>
                            <a href="${pageContext.request.contextPath}/admin/manage-leaves" class="view-all">View All →</a>
                        </div>
                        <div class="card-body">
                            <c:choose>
                                <c:when test="${recentLeaves.size() > 0}">
                                    <div class="leave-list">
                                        <c:forEach items="${recentLeaves}" var="leave">
                                            <div class="leave-item">
                                                <div class="leave-info">
                                                    <strong>${leave.employee.firstName} ${leave.employee.lastName}</strong>
                                                    <p>${leave.leaveType} - <fmt:formatDate value="${leave.fromDate}" pattern="dd MMM"/> to <fmt:formatDate value="${leave.toDate}" pattern="dd MMM"/></p>
                                                </div>
                                                <span class="badge badge-warning">Pending</span>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </c:when>
                                <c:otherwise>
                                    <p class="empty-state">No pending leave requests</p>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                    
                    <div class="dashboard-card">
                        <div class="card-header">
                            <h3>Quick Actions</h3>
                        </div>
                        <div class="card-body">
                            <div class="quick-actions">
                                <a href="${pageContext.request.contextPath}/admin/add-employee" class="action-btn">
                                    <span class="action-icon">➕</span>
                                    <span>Add Employee</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/manage-attendance" class="action-btn">
                                    <span class="action-icon">📅</span>
                                    <span>Manage Attendance</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/manage-leaves" class="action-btn">
                                    <span class="action-icon">📝</span>
                                    <span>Approve Leaves</span>
                                </a>
                                <a href="${pageContext.request.contextPath}/admin/attendance-report" class="action-btn">
                                    <span class="action-icon">📊</span>
                                    <span>View Reports</span>
                                </a>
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
