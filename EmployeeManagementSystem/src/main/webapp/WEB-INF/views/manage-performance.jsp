<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Performance - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Manage Performance Reviews</h1>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Performance Reviews</h3>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Employee</th>
                                        <th>Period</th>
                                        <th>Overall Rating</th>
                                        <th>Status</th>
                                        <th>Review Date</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${performances.size() > 0}">
                                            <c:forEach items="${performances}" var="perf">
                                                <tr>
                                                    <td>${perf.employee.firstName} ${perf.employee.lastName}</td>
                                                    <td>${perf.reviewPeriod}</td>
                                                    <td><fmt:formatNumber value="${perf.overallRating}" maxFractionDigits="2"/> / 5.0</td>
                                                    <td>
                                                        <span class="badge badge-${perf.status == 'Completed' ? 'success' : 'warning'}">
                                                            ${perf.status}
                                                        </span>
                                                    </td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${perf.reviewDate != null}">
                                                                <fmt:formatDate value="${perf.reviewDate}" pattern="dd MMM yyyy"/>
                                                            </c:when>
                                                            <c:otherwise>-</c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td>
                                                        <button class="btn btn-sm btn-info">View Details</button>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:when>
                                        <c:otherwise>
                                            <tr>
                                                <td colspan="6" class="text-center">No performance reviews found</td>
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
