<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Registration - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-card" style="max-width: 600px;">
            <div class="auth-header">
                <h1>EMS</h1>
                <h2>Employee Registration</h2>
                <p>Create your employee account</p>
            </div>
            
            <c:if test="${error != null}">
                <div class="alert alert-error">${error}</div>
            </c:if>
            
            <c:if test="${success != null}">
                <div class="alert alert-success">${success}</div>
            </c:if>
            
            <form action="${pageContext.request.contextPath}/register" method="post" class="auth-form">
                
                <div class="form-section">
                    <h3>Personal Information</h3>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="firstName" class="form-label">First Name *</label>
                            <input type="text" id="firstName" name="firstName" class="form-control" 
                                   placeholder="Enter first name" required>
                        </div>
                        <div class="form-group">
                            <label for="lastName" class="form-label">Last Name *</label>
                            <input type="text" id="lastName" name="lastName" class="form-control" 
                                   placeholder="Enter last name" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="email" class="form-label">Email Address *</label>
                        <input type="email" id="email" name="email" class="form-control" 
                               placeholder="Enter email address" required>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="phone" class="form-label">Phone Number *</label>
                            <input type="tel" id="phone" name="phone" class="form-control" 
                                   placeholder="Enter phone number" required>
                        </div>
                        <div class="form-group">
                            <label for="dateOfBirth" class="form-label">Date of Birth *</label>
                            <input type="date" id="dateOfBirth" name="dateOfBirth" class="form-control" required>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="gender" class="form-label">Gender *</label>
                        <select id="gender" name="gender" class="form-control" required>
                            <option value="">Select Gender</option>
                            <option value="Male">Male</option>
                            <option value="Female">Female</option>
                            <option value="Other">Other</option>
                        </select>
                    </div>
                </div>
                
                <div class="form-section">
                    <h3>Employment Details</h3>
                    
                    <div class="form-group">
                        <label for="employeeCode" class="form-label">Employee Code *</label>
                        <input type="text" id="employeeCode" name="employeeCode" class="form-control" 
                               placeholder="Enter employee code" required>
                        <small>This should be provided by your organization</small>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="designation" class="form-label">Designation *</label>
                            <input type="text" id="designation" name="designation" class="form-control" 
                                   placeholder="e.g., Software Engineer" required>
                        </div>
                        <div class="form-group">
                            <label for="departmentId" class="form-label">Department *</label>
                            <select id="departmentId" name="departmentId" class="form-control" required>
    <option value="">Select Department</option>
    <c:forEach items="${departments}" var="dept">
       <option value="${dept.departmentId}">${dept.deptName}</option>
    </c:forEach>
</select>
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="dateOfJoining" class="form-label">Date of Joining *</label>
                        <input type="date" id="dateOfJoining" name="dateOfJoining" class="form-control" required>
                    </div>
                </div>
                
                <div class="form-section">
                    <h3>Account Credentials</h3>
                    
                    <div class="form-group">
                        <label for="username" class="form-label">Username *</label>
                        <input type="text" id="username" name="username" class="form-control" 
                               placeholder="Choose a username" required minlength="4">
                        <small>Minimum 4 characters</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="password" class="form-label">Password *</label>
                        <input type="password" id="password" name="password" class="form-control" 
                               placeholder="Choose a password" required minlength="6">
                        <small>Minimum 6 characters</small>
                    </div>
                    
                    <div class="form-group">
                        <label for="confirmPassword" class="form-label">Confirm Password *</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control" 
                               placeholder="Re-enter password" required minlength="6">
                    </div>
                </div>
                
                <div class="form-group">
                    <label class="checkbox-label">
                        <input type="checkbox" required> I agree to the Terms and Conditions
                    </label>
                </div>
                
                <button type="submit" class="btn btn-primary btn-full-width">Create Account</button>
            </form>
            
            <div class="auth-footer">
                <p>Already have an account? <a href="${pageContext.request.contextPath}/login">Login here</a></p>
                <p><a href="${pageContext.request.contextPath}/">Back to Home</a></p>
            </div>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
    <script>
        // Password match validation
        document.querySelector('.auth-form').addEventListener('submit', function(e) {
            var password = document.getElementById('password').value;
            var confirmPassword = document.getElementById('confirmPassword').value;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Passwords do not match!');
                return false;
            }
        });
        
        // Employee code validation
        document.getElementById('employeeCode').addEventListener('input', function() {
            this.value = this.value.toUpperCase();
        });
    </script>
</body>
</html>
