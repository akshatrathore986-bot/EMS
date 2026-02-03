<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Leaves - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>My Leave Requests</h1>
                    <a href="${pageContext.request.contextPath}/employee/leave-request" class="btn btn-primary">Apply New Leave</a>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Leave History</h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Leave ID</th>
                                        <th>Type</th>
                                        <th>From Date</th>
                                        <th>To Date</th>
                                        <th>Days</th>
                                        <th>Reason</th>
                                        <th>Status</th>
                                        <th>Applied On</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${leaveList.size() > 0}">
                                            <c:forEach items="${leaveList}" var="leave">
                                                <tr>
                                                    <td>LV-${leave.leaveId}</td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${leave.leaveType == 'CL'}">Casual Leave</c:when>
                                                            <c:when test="${leave.leaveType == 'SL'}">Sick Leave</c:when>
                                                            <c:when test="${leave.leaveType == 'PL'}">Privilege Leave</c:when>
                                                            <c:when test="${leave.leaveType == 'LWP'}">Leave Without Pay</c:when>
                                                        </c:choose>
                                                    </td>
                                                    <td><fmt:formatDate value="${leave.fromDate}" pattern="dd MMM yyyy"/></td>
                                                    <td><fmt:formatDate value="${leave.toDate}" pattern="dd MMM yyyy"/></td>
                                                    <td>${leave.totalDays}</td>
                                                    <td>${leave.reason}</td>
                                                    <td>
                                                        <span class="badge badge-${leave.status == 'Approved' ? 'success' : leave.status == 'Rejected' ? 'danger' : 'warning'}">
                                                            ${leave.status}
                                                        </span>
                                                    </td>
                                                    <td><fmt:formatDate value="${leave.appliedAt}" pattern="dd MMM yyyy HH:mm"/></td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="8" class="text-center">No leave requests found</td>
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
