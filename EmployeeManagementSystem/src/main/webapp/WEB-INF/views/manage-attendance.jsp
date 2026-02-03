<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Attendance - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Manage Attendance</h1>
                    <a href="${pageContext.request.contextPath}/admin/attendance-report" class="btn btn-primary">View Reports</a>
                </div>
                
                <div class="filter-section">
                    <div class="form-row">
                        <div class="form-group">
                            <label for="dateFilter">Date:</label>
                            <input type="date" id="dateFilter" class="form-control" value="<fmt:formatDate value='<%= new java.util.Date() %>' pattern='yyyy-MM-dd'/>">
                        </div>
                        <div class="form-group">
                            <button onclick="filterAttendance()" class="btn btn-primary">Filter</button>
                        </div>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Today's Attendance - <fmt:formatDate value="<%= new java.util.Date() %>" pattern="dd MMM yyyy"/></h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Employee Code</th>
                                        <th>Name</th>
                                        <th>Department</th>
                                        <th>Check In</th>
                                        <th>Check Out</th>
                                        <th>Total Hours</th>
                                        <th>Status</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${attendanceList.size() > 0}">
                                            <c:forEach items="${attendanceList}" var="attendance">
                                                <tr>
                                                    <td>${attendance.employee.employeeCode}</td>
                                                    <td>${attendance.employee.firstName} ${attendance.employee.lastName}</td>
                                                    <td>${attendance.employee.department.deptName}</td>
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
                                                                <fmt:formatNumber value="${attendance.totalHours}" maxFractionDigits="2"/> hrs
                                                            </c:when>
                                                            <c:otherwise>-</c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <span class="badge badge-${attendance.status == 'Present' ? 'success' : 'danger'}">
                                                            ${attendance.status}
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <button class="btn btn-sm btn-warning">Edit</button>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="8" class="text-center">No attendance records for today</td>
                                            </tr>
                                        </c:otherwise>
                                    </c:choose>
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
