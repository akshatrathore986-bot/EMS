<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Performance Review - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Conduct Performance Review</h1>
                    <a href="${pageContext.request.contextPath}/admin/manage-performance" class="btn btn-outline">Back to List</a>
                </div>
                
                <div class="form-container">
                    <form action="${pageContext.request.contextPath}/admin/performance-review" method="post" class="review-form">
                        <input type="hidden" name="employeeId" value="${employee.employeeId}">
                        
                        <div class="employee-info-section">
                            <h3>Employee Information</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Name:</label>
                                    <span>${employee.firstName} ${employee.lastName}</span>
                                </div>
                                <div class="info-item">
                                    <label>Designation:</label>
                                    <span>${employee.designation}</span>
                                </div>
                                <div class="info-item">
                                    <label>Department:</label>
                                    <span>${employee.department.deptName}</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Review Details</h3>
                            <div class="form-group">
                                <label for="reviewPeriod" class="form-label">Review Period *</label>
                                <input type="text" id="reviewPeriod" name="reviewPeriod" class="form-control" 
                                       placeholder="e.g., Q4 2024" required>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Performance Ratings (Scale: 1-5)</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="overallRating" class="form-label">Overall Rating *</label>
                                    <input type="number" id="overallRating" name="overallRating" class="form-control" 
                                           min="0" max="5" step="0.1" required>
                                </div>
                                <div class="form-group">
                                    <label for="communicationRating" class="form-label">Communication</label>
                                    <input type="number" id="communicationRating" name="communicationRating" 
                                           class="form-control" min="0" max="5" step="0.1">
                                </div>
                                <div class="form-group">
                                    <label for="technicalRating" class="form-label">Technical Skills</label>
                                    <input type="number" id="technicalRating" name="technicalRating" 
                                           class="form-control" min="0" max="5" step="0.1">
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="leadershipRating" class="form-label">Leadership</label>
                                    <input type="number" id="leadershipRating" name="leadershipRating" 
                                           class="form-control" min="0" max="5" step="0.1">
                                </div>
                                <div class="form-group">
                                    <label for="teamworkRating" class="form-label">Teamwork</label>
                                    <input type="number" id="teamworkRating" name="teamworkRating" 
                                           class="form-control" min="0" max="5" step="0.1">
                                </div>
                                <div class="form-group">
                                    <label for="reliabilityRating" class="form-label">Reliability</label>
                                    <input type="number" id="reliabilityRating" name="reliabilityRating" 
                                           class="form-control" min="0" max="5" step="0.1">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Detailed Feedback</h3>
                            <div class="form-group">
                                <label for="strengths" class="form-label">Strengths</label>
                                <textarea id="strengths" name="strengths" class="form-control" rows="3"></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="areasForImprovement" class="form-label">Areas for Improvement</label>
                                <textarea id="areasForImprovement" name="areasForImprovement" 
                                          class="form-control" rows="3"></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="overallComments" class="form-label">Overall Comments</label>
                                <textarea id="overallComments" name="overallComments" 
                                          class="form-control" rows="4"></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="goalsNextPeriod" class="form-label">Goals for Next Period</label>
                                <textarea id="goalsNextPeriod" name="goalsNextPeriod" 
                                          class="form-control" rows="3"></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="trainingRecommendations" class="form-label">Training Recommendations</label>
                                <textarea id="trainingRecommendations" name="trainingRecommendations" 
                                          class="form-control" rows="3"></textarea>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Promotion Recommendation</h3>
                            <div class="form-group">
                                <label for="promotionRecommendation" class="form-label">Recommend for Promotion?</label>
                                <select id="promotionRecommendation" name="promotionRecommendation" class="form-control">
                                    <option value="No">No</option>
                                    <option value="Yes">Yes</option>
                                </select>
                            </div>
                            
                            <div class="form-group">
                                <label for="recommendationReason" class="form-label">Reason</label>
                                <textarea id="recommendationReason" name="recommendationReason" 
                                          class="form-control" rows="3"></textarea>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Submit Review</button>
                            <button type="reset" class="btn btn-outline">Reset</button>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
