<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Profile - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Edit Profile</h1>
                    <a href="${pageContext.request.contextPath}/employee/profile" class="btn btn-outline">Back to Profile</a>
                </div>
                
                <c:if test="${success != null}">
                    <div class="alert alert-success">${success}</div>
                </c:if>
                
                <c:if test="${error != null}">
                    <div class="alert alert-error">${error}</div>
                </c:if>
                
                <div class="form-container">
                    <form action="${pageContext.request.contextPath}/employee/edit-profile" method="post" 
                          enctype="multipart/form-data" class="profile-form">
                        
                        <div class="form-section">
                            <h3>Profile Photo</h3>
                            <div class="form-group">
                                <label for="profilePhoto" class="form-label">Upload New Photo</label>
                                <input type="file" id="profilePhoto" name="profilePhoto" 
                                       class="form-control" accept="image/*">
                                <small>Maximum file size: 2MB. Accepted formats: JPG, PNG</small>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Contact Information</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="phone" class="form-label">Phone Number *</label>
                                    <input type="tel" id="phone" name="phone" class="form-control" 
                                           value="${employee.phone}" required>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Emergency Contact</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="emergencyContactName" class="form-label">Contact Name</label>
                                    <input type="text" id="emergencyContactName" name="emergencyContactName" 
                                           class="form-control" value="${employee.emergencyContactName}">
                                </div>
                                <div class="form-group">
                                    <label for="emergencyContactPhone" class="form-label">Contact Phone</label>
                                    <input type="tel" id="emergencyContactPhone" name="emergencyContactPhone" 
                                           class="form-control" value="${employee.emergencyContactPhone}">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Medical Information</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="bloodGroup" class="form-label">Blood Group</label>
                                    <select id="bloodGroup" name="bloodGroup" class="form-control">
                                        <option value="">Select Blood Group</option>
                                        <option value="A+" ${employee.bloodGroup == 'A+' ? 'selected' : ''}>A+</option>
                                        <option value="A-" ${employee.bloodGroup == 'A-' ? 'selected' : ''}>A-</option>
                                        <option value="B+" ${employee.bloodGroup == 'B+' ? 'selected' : ''}>B+</option>
                                        <option value="B-" ${employee.bloodGroup == 'B-' ? 'selected' : ''}>B-</option>
                                        <option value="O+" ${employee.bloodGroup == 'O+' ? 'selected' : ''}>O+</option>
                                        <option value="O-" ${employee.bloodGroup == 'O-' ? 'selected' : ''}>O-</option>
                                        <option value="AB+" ${employee.bloodGroup == 'AB+' ? 'selected' : ''}>AB+</option>
                                        <option value="AB-" ${employee.bloodGroup == 'AB-' ? 'selected' : ''}>AB-</option>
                                    </select>
                                </div>
                            </div>
                            <div class="form-group">
                                <label for="allergies" class="form-label">Allergies</label>
                                <textarea id="allergies" name="allergies" class="form-control" 
                                          rows="3">${employee.allergies}</textarea>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                            <a href="${pageContext.request.contextPath}/employee/profile" class="btn btn-outline">Cancel</a>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
