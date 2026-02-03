<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Change Password - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Change Password</h1>
                </div>
                
                <c:if test="${success != null}">
                    <div class="alert alert-success">${success}</div>
                </c:if>
                
                <c:if test="${error != null}">
                    <div class="alert alert-error">${error}</div>
                </c:if>
                
                <div class="form-container" style="max-width: 600px;">
                    <form action="${pageContext.request.contextPath}/employee/change-password" 
                          method="post" class="password-form">
                        
                        <div class="form-group">
                            <label for="currentPassword" class="form-label">Current Password *</label>
                            <input type="password" id="currentPassword" name="currentPassword" 
                                   class="form-control" required>
                        </div>
                        
                        <div class="form-group">
                            <label for="newPassword" class="form-label">New Password *</label>
                            <input type="password" id="newPassword" name="newPassword" 
                                   class="form-control" minlength="6" required>
                            <small>Password must be at least 6 characters long</small>
                        </div>
                        
                        <div class="form-group">
                            <label for="confirmPassword" class="form-label">Confirm New Password *</label>
                            <input type="password" id="confirmPassword" name="confirmPassword" 
                                   class="form-control" minlength="6" required>
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-primary">Change Password</button>
                            <button type="reset" class="btn btn-outline">Reset</button>
                        </div>
                    </form>
                    
                    <div class="password-tips">
                        <h3>Password Tips:</h3>
                        <ul>
                            <li>Use at least 6 characters</li>
                            <li>Include uppercase and lowercase letters</li>
                            <li>Include numbers</li>
                            <li>Include special characters</li>
                            <li>Avoid common words or phrases</li>
                        </ul>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
    <script>
        document.querySelector('.password-form').addEventListener('submit', function(e) {
            var newPassword = document.getElementById('newPassword').value;
            var confirmPassword = document.getElementById('confirmPassword').value;
            
            if (newPassword !== confirmPassword) {
                e.preventDefault();
                alert('New passwords do not match!');
            }
        });
    </script>
</body>
</html>
