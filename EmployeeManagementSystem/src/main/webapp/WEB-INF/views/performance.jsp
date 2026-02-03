<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Performance - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>My Performance Reviews</h1>
                </div>
                
                <div class="performance-summary">
                    <div class="summary-card">
                        <h3>Overall Performance</h3>
                        <div class="rating-display">
                            <span class="rating-value">
                                <c:choose>
                                    <c:when test="${avgRating != null && avgRating > 0}">
                                        <fmt:formatNumber value="${avgRating}" maxFractionDigits="2"/>
                                    </c:when>
                                    <c:otherwise>N/A</c:otherwise>
                                </c:choose>
                            </span>
                            <span class="rating-max">/ 5.0</span>
                        </div>
                        <p>Average rating across all reviews</p>
                    </div>
                </div>
                
                <div class="card">
                    <div class="card-header">
                        <h3>Performance Review History</h3>
                    </div>
                    <div class="card-body">
                        <c:choose>
                            <c:when test="${performanceList.size() > 0}">
                                <div class="performance-list">
                                    <c:forEach items="${performanceList}" var="performance">
                                        <div class="performance-item">
                                            <div class="performance-header">
                                                <h4>${performance.reviewPeriod}</h4>
                                                <span class="badge badge-${performance.status == 'Completed' ? 'success' : 'warning'}">
                                                    ${performance.status}
                                                </span>
                                            </div>
                                            
                                            <div class="performance-ratings">
                                                <div class="rating-item">
                                                    <span class="rating-label">Overall:</span>
                                                    <span class="rating-stars">
                                                        <fmt:formatNumber value="${performance.overallRating}" maxFractionDigits="1"/> / 5.0
                                                    </span>
                                                </div>
                                                <div class="rating-item">
                                                    <span class="rating-label">Communication:</span>
                                                    <span class="rating-stars">
                                                        <fmt:formatNumber value="${performance.communicationRating}" maxFractionDigits="1"/> / 5.0
                                                    </span>
                                                </div>
                                                <div class="rating-item">
                                                    <span class="rating-label">Technical:</span>
                                                    <span class="rating-stars">
                                                        <fmt:formatNumber value="${performance.technicalRating}" maxFractionDigits="1"/> / 5.0
                                                    </span>
                                                </div>
                                                <div class="rating-item">
                                                    <span class="rating-label">Teamwork:</span>
                                                    <span class="rating-stars">
                                                        <fmt:formatNumber value="${performance.teamworkRating}" maxFractionDigits="1"/> / 5.0
                                                    </span>
                                                </div>
                                            </div>
                                            
                                            <div class="performance-details">
                                                <div class="detail-section">
                                                    <h5>Strengths:</h5>
                                                    <p>${performance.strengths}</p>
                                                </div>
                                                <div class="detail-section">
                                                    <h5>Areas for Improvement:</h5>
                                                    <p>${performance.areasForImprovement}</p>
                                                </div>
                                                <div class="detail-section">
                                                    <h5>Comments:</h5>
                                                    <p>${performance.overallComments}</p>
                                                </div>
                                            </div>
                                            
                                            <div class="performance-footer">
                                                <small>Reviewed on: <fmt:formatDate value="${performance.reviewDate}" pattern="dd MMM yyyy"/></small>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <p class="empty-state">No performance reviews available yet</p>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
