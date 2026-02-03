<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Employee - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Edit Employee</h1>
                    <a href="${pageContext.request.contextPath}/admin/manage-employees" class="btn btn-outline">Back to Employees</a>
                </div>
                
                <c:if test="${success != null}">
                    <div class="alert alert-success">${success}</div>
                </c:if>
                
                <div class="form-container">
                    <form action="${pageContext.request.contextPath}/admin/edit-employee" method="post" class="employee-form">
                        <input type="hidden" name="employeeId" value="${employee.employeeId}">
                        
                        <div class="form-section">
                            <h3>Personal Information</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="employeeCode" class="form-label">Employee Code</label>
                                    <input type="text" id="employeeCode" name="employeeCode" class="form-control" 
                                           value="${employee.employeeCode}" readonly>
                                </div>
                                <div class="form-group">
                                    <label for="firstName" class="form-label">First Name *</label>
                                    <input type="text" id="firstName" name="firstName" class="form-control" 
                                           value="${employee.firstName}" required>
                                </div>
                                <div class="form-group">
                                    <label for="lastName" class="form-label">Last Name *</label>
                                    <input type="text" id="lastName" name="lastName" class="form-control" 
                                           value="${employee.lastName}" required>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="email" class="form-label">Email *</label>
                                    <input type="email" id="email" name="email" class="form-control" 
                                           value="${employee.email}" required>
                                </div>
                                <div class="form-group">
                                    <label for="phone" class="form-label">Phone *</label>
                                    <input type="tel" id="phone" name="phone" class="form-control" 
                                           value="${employee.phone}" required>
                                </div>
                                <div class="form-group">
                                    <label for="gender" class="form-label">Gender</label>
                                    <select id="gender" name="gender" class="form-control">
                                        <option value="">Select Gender</option>
                                        <option value="Male" ${employee.gender == 'Male' ? 'selected' : ''}>Male</option>
                                        <option value="Female" ${employee.gender == 'Female' ? 'selected' : ''}>Female</option>
                                        <option value="Other" ${employee.gender == 'Other' ? 'selected' : ''}>Other</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Employment Details</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="designation" class="form-label">Designation *</label>
                                    <input type="text" id="designation" name="designation" class="form-control" 
                                           value="${employee.designation}" required>
                                </div>
                                <div class="form-group">
                                    <label for="employmentType" class="form-label">Employment Type</label>
                                    <select id="employmentType" name="employmentType" class="form-control">
                                        <option value="Full-Time" ${employee.employmentType == 'Full-Time' ? 'selected' : ''}>Full-Time</option>
                                        <option value="Part-Time" ${employee.employmentType == 'Part-Time' ? 'selected' : ''}>Part-Time</option>
                                        <option value="Contract" ${employee.employmentType == 'Contract' ? 'selected' : ''}>Contract</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="status" class="form-label">Status</label>
                                    <select id="status" name="status" class="form-control">
                                        <option value="Active" ${employee.status == 'Active' ? 'selected' : ''}>Active</option>
                                        <option value="Inactive" ${employee.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
                                    </select>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="annualSalary" class="form-label">Annual Salary</label>
                                    <input type="number" id="annualSalary" name="annualSalary" class="form-control" 
                                           value="${employee.annualSalary}" step="0.01">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Update Employee</button>
                            <a href="${pageContext.request.contextPath}/admin/manage-employees" class="btn btn-outline">Cancel</a>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
