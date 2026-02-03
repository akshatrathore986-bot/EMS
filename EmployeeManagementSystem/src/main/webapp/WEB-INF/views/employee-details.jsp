<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Details - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Employee Details</h1>
                    <div>
                        <a href="${pageContext.request.contextPath}/admin/edit-employee/${employee.employeeId}" class="btn btn-primary">Edit Employee</a>
                        <a href="${pageContext.request.contextPath}/admin/manage-employees" class="btn btn-outline">Back to List</a>
                    </div>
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
                                <p>${employee.designation} - ${employee.department.deptName}</p>
                                <span class="badge badge-${employee.status == 'Active' ? 'success' : 'danger'}">${employee.status}</span>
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
                                    <span>
                                        <c:choose>
                                            <c:when test="${employee.dateOfBirth != null}">
                                                <fmt:formatDate value="${employee.dateOfBirth}" pattern="dd MMM yyyy"/>
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                <div class="info-item">
                                    <label>Gender:</label>
                                    <span>${employee.gender != null ? employee.gender : 'N/A'}</span>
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
                                    <label>Annual Salary:</label>
                                    <span>
                                        <c:choose>
                                            <c:when test="${employee.annualSalary != null}">
                                                ₹ <fmt:formatNumber value="${employee.annualSalary}" pattern="#,##0.00"/>
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="profile-section">
                            <h3>Bank Details</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>Account Holder:</label>
                                    <span>${employee.bankAccountHolder != null ? employee.bankAccountHolder : 'N/A'}</span>
                                </div>
                                <div class="info-item">
                                    <label>Account Number:</label>
                                    <span>${employee.bankAccountNumber != null ? employee.bankAccountNumber : 'N/A'}</span>
                                </div>
                                <div class="info-item">
                                    <label>Bank Name:</label>
                                    <span>${employee.bankName != null ? employee.bankName : 'N/A'}</span>
                                </div>
                                <div class="info-item">
                                    <label>IFSC Code:</label>
                                    <span>${employee.ifscCode != null ? employee.ifscCode : 'N/A'}</span>
                                </div>
                            </div>
                        </div>
                        
                        <div class="profile-section">
                            <h3>Identity Documents</h3>
                            <div class="info-grid">
                                <div class="info-item">
                                    <label>PAN Number:</label>
                                    <span>${employee.panNumber != null ? employee.panNumber : 'N/A'}</span>
                                </div>
                                <div class="info-item">
                                    <label>Aadhaar Number:</label>
                                    <span>${employee.aadhaarNumber != null ? employee.aadhaarNumber : 'N/A'}</span>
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
