<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Attendance - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>

        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>

            <main class="content">
                <div class="page-header">
                    <h1>My Attendance</h1>
                    <a href="${pageContext.request.contextPath}/employee/attendance-analytics" class="btn btn-outline">View Analytics</a>
                </div>

                <!-- ============================ -->
                <!--       ATTENDANCE ACTIONS     -->
                <!-- ============================ -->
                <div class="attendance-actions">

                    <!-- NORMAL ATTENDANCE CARD -->
                    <div class="action-card">
                        <h3>Mark Attendance</h3>
                        <div class="attendance-buttons">
                            <button onclick="checkIn()" class="btn btn-success" id="checkInBtn">
                                <span>✓</span> Check In
                            </button>
                            <button onclick="checkOut()" class="btn btn-danger" id="checkOutBtn">
                                <span>✗</span> Check Out
                            </button>
                        </div>
                        <p id="attendanceMessage" class="message"></p>
                    </div>

                    <!-- ============================= -->
                    <!--      NEW FACE ATTENDANCE      -->
                    <!-- ============================= -->
                    <div class="action-card">
                        <h3>Face Attendance</h3>

                        <div class="attendance-buttons">
                            <a href="${pageContext.request.contextPath}/employee/face-attendance"
                               class="btn btn-primary"
                               style="text-decoration: none; display: inline-block;">
                                <span>📸</span> Mark Attendance by Face
                            </a>

                            <c:if test="${faceTrained}">
                                <span class="badge badge-success" style="margin-left: 10px;">✓ Face Trained</span>
                            </c:if>

                            <c:if test="${!faceTrained}">
                                <span class="badge badge-warning" style="margin-left: 10px;">⚠ Face Not Trained</span>
                            </c:if>
                        </div>

                        <p style="font-size: 12px; color: #666; margin-top: 10px;">
                            Use facial recognition to quickly mark your attendance
                        </p>
                    </div>

                    <!-- TODAY STATUS CARD -->
                    <div class="today-status">
                        <h3>Today's Status</h3>
                        <div id="todayStatus">
                            <p>Status: <span id="statusText">Not Marked</span></p>
                            <p>Check-in: <span id="checkInTime">-</span></p>
                            <p>Check-out: <span id="checkOutTime">-</span></p>
                            <p>Total Hours: <span id="totalHours">-</span></p>
                        </div>
                    </div>

                </div>

                <!-- ========================== -->
                <!--    ATTENDANCE HISTORY      -->
                <!-- ========================== -->
                <div class="card">
                    <div class="card-header">
                        <h3>Attendance History - ${currentMonth}</h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Date</th>
                                        <th>Check In</th>
                                        <th>Check Out</th>
                                        <th>Total Hours</th>
                                        <th>Status</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${attendanceList.size() > 0}">
                                            <c:forEach items="${attendanceList}" var="attendance">
                                                <tr>
                                                    <td><fmt:formatDate value="${attendance.date}" pattern="dd MMM yyyy"/></td>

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
                                                </tr>
                                            </c:forEach>
                                        </c:when>

                                        <c:otherwise>
                                            <tr>
                                                <td colspan="5" class="text-center">No attendance records found for this month</td>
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

    <script>
        function checkIn() {
            fetch('${pageContext.request.contextPath}/employee/attendance/check-in', {
                method: 'POST'
            })
            .then(res => res.json())
            .then(data => {
                showMessage(data.message, data.success);
                if (data.success) location.reload();
            })
            .catch(() => showMessage('Error checking in', false));
        }

        function checkOut() {
            fetch('${pageContext.request.contextPath}/employee/attendance/check-out', {
                method: 'POST'
            })
            .then(res => res.json())
            .then(data => {
                showMessage(data.message, data.success);
                if (data.success) location.reload();
            })
            .catch(() => showMessage('Error checking out', false));
        }

        function showMessage(message, success) {
            const messageEl = document.getElementById('attendanceMessage');
            messageEl.textContent = message;
            messageEl.className = 'message ' + (success ? 'success' : 'error');
        }
    </script>

</body>
</html>
