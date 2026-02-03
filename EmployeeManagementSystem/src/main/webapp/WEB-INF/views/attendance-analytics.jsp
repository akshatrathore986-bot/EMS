<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Attendance Analytics - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Attendance Analytics</h1>
                    <a href="${pageContext.request.contextPath}/employee/attendance" class="btn btn-outline">Back to Attendance</a>
                </div>
                
                <div class="analytics-grid">
                    <div class="analytics-card">
                        <div class="analytics-icon" style="background-color: #4CAF50;">
                            <span>✓</span>
                        </div>
                        <div class="analytics-info">
                            <h3>Present Days</h3>
                            <p class="analytics-value">${presentDays}</p>
                            <span class="analytics-label">This month</span>
                        </div>
                    </div>
                    
                    <div class="analytics-card">
                        <div class="analytics-icon" style="background-color: #f44336;">
                            <span>✗</span>
                        </div>
                        <div class="analytics-info">
                            <h3>Absent Days</h3>
                            <p class="analytics-value">${absentDays}</p>
                            <span class="analytics-label">This month</span>
                        </div>
                    </div>
                    
                    <div class="analytics-card">
                        <div class="analytics-icon" style="background-color: #2196F3;">
                            <span>⏱</span>
                        </div>
                        <div class="analytics-info">
                            <h3>Avg. Hours/Day</h3>
                            <p class="analytics-value"><fmt:formatNumber value="${avgHours}" maxFractionDigits="1"/></p>
                            <span class="analytics-label">This month</span>
                        </div>
                    </div>
                    
                    <div class="analytics-card">
                        <div class="analytics-icon" style="background-color: #FF9800;">
                            <span>%</span>
                        </div>
                        <div class="analytics-info">
                            <h3>Attendance Rate</h3>
                            <p class="analytics-value">
                                <c:set var="total" value="${presentDays + absentDays}"/>
                                <c:choose>
                                    <c:when test="${total > 0}">
                                        <fmt:formatNumber value="${(presentDays * 100) / total}" maxFractionDigits="1"/>%
                                    </c:when>
                                    <c:otherwise>0%</c:otherwise>
                                </c:choose>
                            </p>
                            <span class="analytics-label">This month</span>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Monthly Overview</h3>
                    </div>
                    <div class="card-body">
                        <div class="chart-container">
                            <canvas id="attendanceChart"></canvas>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Recent Attendance Records</h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Day</th>
                                        <th>Check In</th>
                                        <th>Check Out</th>
                                        <th>Hours</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach items="${attendanceList}" var="attendance">
                                        <tr>
                                            <td><fmt:formatDate value="${attendance.date}" pattern="dd MMM yyyy"/></td>
                                            <td><fmt:formatDate value="${attendance.date}" pattern="EEEE"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${attendance.checkInTime != null}">
                                                        <fmt:formatDate value="${attendance.checkInTime}" pattern="HH:mm" type="time"/>
                                                    </c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${attendance.checkOutTime != null}">
                                                        <fmt:formatDate value="${attendance.checkOutTime}" pattern="HH:mm" type="time"/>
                                                    </c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${attendance.totalHours != null}">
                                                        <fmt:formatNumber value="${attendance.totalHours}" maxFractionDigits="2"/>
                                                    </c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <span class="badge badge-${attendance.status == 'Present' ? 'success' : 'danger'}">
                                                    ${attendance.status}
                                                </span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
