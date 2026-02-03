<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Employee - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Add New Employee</h1>
                    <a href="${pageContext.request.contextPath}/admin/manage-employees" class="btn btn-outline">Back to Employees</a>
                </div>
                
                <c:if test="${success != null}">
                    <div class="alert alert-success">${success}</div>
                </c:if>
                
                <div class="form-container">
                    <form action="${pageContext.request.contextPath}/admin/add-employee" method="post" class="employee-form">
                        
                        <div class="form-section">
                            <h3>Personal Information</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="employeeCode" class="form-label">Employee Code *</label>
                                    <input type="text" id="employeeCode" name="employeeCode" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="firstName" class="form-label">First Name *</label>
                                    <input type="text" id="firstName" name="firstName" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="lastName" class="form-label">Last Name *</label>
                                    <input type="text" id="lastName" name="lastName" class="form-control" required>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="email" class="form-label">Email *</label>
                                    <input type="email" id="email" name="email" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="phone" class="form-label">Phone *</label>
                                    <input type="tel" id="phone" name="phone" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="dateOfBirth" class="form-label">Date of Birth</label>
                                    <input type="date" id="dateOfBirth" name="dateOfBirth" class="form-control">
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="gender" class="form-label">Gender</label>
                                    <select id="gender" name="gender" class="form-control">
                                        <option value="">Select Gender</option>
                                        <option value="Male">Male</option>
                                        <option value="Female">Female</option>
                                        <option value="Other">Other</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Employment Details</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="designation" class="form-label">Designation *</label>
                                    <input type="text" id="designation" name="designation" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="departmentId" class="form-label">Department *</label>
                                    <select id="departmentId" name="department.departmentId" class="form-control" required>
                                        <option value="">Select Department</option>
                                        <option value="1">Human Resources</option>
                                        <option value="2">Information Technology</option>
                                        <option value="3">Finance</option>
                                        <option value="4">Marketing</option>
                                        <option value="5">Operations</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="dateOfJoining" class="form-label">Date of Joining *</label>
                                    <input type="date" id="dateOfJoining" name="dateOfJoining" class="form-control" required>
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="employmentType" class="form-label">Employment Type *</label>
                                    <select id="employmentType" name="employmentType" class="form-control" required>
                                        <option value="">Select Type</option>
                                        <option value="Full-Time">Full-Time</option>
                                        <option value="Part-Time">Part-Time</option>
                                        <option value="Contract">Contract</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="annualSalary" class="form-label">Annual Salary</label>
                                    <input type="number" id="annualSalary" name="annualSalary" class="form-control" step="0.01">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>User Account Details</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="username" class="form-label">Username *</label>
                                    <input type="text" id="username" name="username" class="form-control" required>
                                </div>
                                <div class="form-group">
                                    <label for="password" class="form-label">Password *</label>
                                    <input type="password" id="password" name="password" class="form-control" required minlength="6">
                                </div>
                                <div class="form-group">
                                    <label for="userRole" class="form-label">Role *</label>
                                    <select id="userRole" name="userRole" class="form-control" required>
                                        <option value="">Select Role</option>
                                        <option value="Employee">Employee</option>
                                        <option value="HR">HR</option>
                                        <option value="Admin">Admin</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Bank Details</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="bankAccountHolder" class="form-label">Account Holder Name</label>
                                    <input type="text" id="bankAccountHolder" name="bankAccountHolder" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="bankAccountNumber" class="form-label">Account Number</label>
                                    <input type="text" id="bankAccountNumber" name="bankAccountNumber" class="form-control">
                                </div>
                            </div>
                            
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="bankName" class="form-label">Bank Name</label>
                                    <input type="text" id="bankName" name="bankName" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="ifscCode" class="form-label">IFSC Code</label>
                                    <input type="text" id="ifscCode" name="ifscCode" class="form-control">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-section">
                            <h3>Identity Documents</h3>
                            <div class="form-row">
                                <div class="form-group">
                                    <label for="panNumber" class="form-label">PAN Number</label>
                                    <input type="text" id="panNumber" name="panNumber" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="aadhaarNumber" class="form-label">Aadhaar Number</label>
                                    <input type="text" id="aadhaarNumber" name="aadhaarNumber" class="form-control">
                                </div>
                            </div>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Add Employee</button>
                            <button type="reset" class="btn btn-outline">Reset Form</button>
                        </div>
                    </form>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
