<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Leaves - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Manage Leave Requests</h1>
                    <a href="${pageContext.request.contextPath}/admin/leave-policy" class="btn btn-outline">Leave Policy</a>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Pending Leave Requests</h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Request ID</th>
                                        <th>Employee</th>
                                        <th>Type</th>
                                        <th>From</th>
                                        <th>To</th>
                                        <th>Days</th>
                                        <th>Reason</th>
                                        <th>Applied On</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${pendingLeaves.size() > 0}">
                                            <c:forEach items="${pendingLeaves}" var="leave">
                                                <tr>
                                                    <td>LV-${leave.leaveId}</td>
                                                    <td>${leave.employee.firstName} ${leave.employee.lastName}</td>
                                                    <td>${leave.leaveType}</td>
                                                    <td><fmt:formatDate value="${leave.fromDate}" pattern="dd MMM yyyy"/></td>
                                                    <td><fmt:formatDate value="${leave.toDate}" pattern="dd MMM yyyy"/></td>
                                                    <td>${leave.totalDays}</td>
                                                    <td>${leave.reason}</td>
                                                    <td><fmt:formatDate value="${leave.appliedAt}" pattern="dd MMM yyyy"/></td>
                                                    <td>
                                                        <div class="action-buttons">
                                                            <form action="${pageContext.request.contextPath}/admin/approve-leave/${leave.leaveId}" 
                                                                  method="post" style="display: inline;">
                                                                <button type="submit" class="btn btn-sm btn-success">Approve</button>
                                                            </form>
                                                            <button onclick="showRejectModal(${leave.leaveId})" 
                                                                    class="btn btn-sm btn-danger">Reject</button>
                                                        </div>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="9" class="text-center">No pending leave requests</td>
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
    
    <!-- Reject Modal -->
    <div id="rejectModal" class="modal" style="display: none;">
        <div class="modal-content">
            <h3>Reject Leave Request</h3>
            <form id="rejectForm" method="post">
                <div class="form-group">
                    <label for="rejectionReason">Reason for Rejection:</label>
                    <textarea id="rejectionReason" name="rejectionReason" class="form-control" rows="4" required></textarea>
                </div>
                <div class="form-actions">
                    <button type="submit" class="btn btn-danger">Reject Leave</button>
                    <button type="button" onclick="closeRejectModal()" class="btn btn-outline">Cancel</button>
                </div>
            </form>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
    <script>
        function showRejectModal(leaveId) {
            document.getElementById('rejectForm').action = 
                '${pageContext.request.contextPath}/admin/reject-leave/' + leaveId;
            document.getElementById('rejectModal').style.display = 'flex';
        }
        
        function closeRejectModal() {
            document.getElementById('rejectModal').style.display = 'none';
        }
    </script>
</body>
</html>
