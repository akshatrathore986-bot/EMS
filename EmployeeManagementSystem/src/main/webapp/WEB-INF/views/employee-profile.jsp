<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>My Profile</h1>
                    <a href="${pageContext.request.contextPath}/employee/edit-profile" class="btn btn-primary">Edit Profile</a>
                </div>
                
                <div class="profile-container">
                    <div class="profile-card">
                        <div class="profile-header">
                            <div class="profile-avatar">
                                <c:choose>
                                    <c:when test="${employee.profilePhotoPath != null}">
                                        <img src="${pageContext.request.contextPath}${employee.profilePhotoPath}" alt="Profile Photo">
                                    </c:when>
                                    <c:otherwise>
                                        <div class="avatar-placeholder">${employee.firstName.charAt(0)}${employee.lastName.charAt(0)}</div>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="profile-info">
                                <h2>${employee.firstName} ${employee.lastName}</h2>
                                <p>${employee.designation}</p>
                                <span class="badge badge-success">${employee.status}</span>
                            </div>
                        </div>
                        
                        <div class="profile-section">
                            <h3>Personal Information</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Employee Code:</label>
                                    <span>${employee.employeeCode}</span>
                                </div>
                                <div class="info-item">
                                    <label>Email:</label>
                                    <span>${employee.email}</span>
                                </div>
                                <div class="info-item">
                                    <label>Phone:</label>
                                    <span>${employee.phone}</span>
                                </div>
                                <div class="info-item">
                                    <label>Date of Birth:</label>
                                    <span><fmt:formatDate value="${employee.dateOfBirth}" pattern="dd MMM yyyy"/></span>
                                </div>
                                <div class="info-item">
                                    <label>Gender:</label>
                                    <span>${employee.gender}</span>
                                </div>
                                <div class="info-item">
                                    <label>Blood Group:</label>
                                    <span>${employee.bloodGroup != null ? employee.bloodGroup : 'N/A'}</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="profile-section">
                            <h3>Employment Details</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Department:</label>
                                    <span>${employee.department.deptName}</span>
                                </div>
                                <div class="info-item">
                                    <label>Designation:</label>
                                    <span>${employee.designation}</span>
                                </div>
                                <div class="info-item">
                                    <label>Date of Joining:</label>
                                    <span><fmt:formatDate value="${employee.dateOfJoining}" pattern="dd MMM yyyy"/></span>
                                </div>
                                <div class="info-item">
                                    <label>Employment Type:</label>
                                    <span>${employee.employmentType}</span>
                                </div>
                                <div class="info-item">
                                    <label>Reporting Manager:</label>
                                    <span>
                                        <c:choose>
                                            <c:when test="${employee.reportingManager != null}">
                                                ${employee.reportingManager.firstName} ${employee.reportingManager.lastName}
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="profile-section">
                            <h3>Emergency Contact</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Contact Name:</label>
                                    <span>${employee.emergencyContactName != null ? employee.emergencyContactName : 'N/A'}</span>
                                </div>
                                <div class="info-item">
                                    <label>Contact Phone:</label>
                                    <span>${employee.emergencyContactPhone != null ? employee.emergencyContactPhone : 'N/A'}</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="profile-section">
                            <h3>Medical Information</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Allergies:</label>
                                    <span>${employee.allergies != null ? employee.allergies : 'None reported'}</span>
                                </div>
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
