<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="auth-container">
        <div class="auth-card">
            <div class="auth-header">
                <h1>EMS</h1>
                <h2>Admin Login</h2>
                <p>Access the administrative dashboard</p>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="${pageContext.request.contextPath}/admin/login" method="post" class="auth-form">
                <div class="form-group">
                    <label for="username" class="form-label">Username</label>
                    <input type="text" id="username" name="username" class="form-control" 
                           placeholder="Enter admin username" required autofocus>
                </div>
                
                <div class="form-group">
                    <label for="password" class="form-label">Password</label>
                    <input type="password" id="password" name="password" class="form-control" 
                           placeholder="Enter admin password" required>
                </div>
                
                <div class="form-group">
                    <label class="checkbox-label">
                        <input type="checkbox" name="remember"> Remember me
                    </label>
                </div>
                
                <button type="submit" class="btn btn-primary btn-full-width">Login as Admin</button>
            </form>
            
            <div class="auth-footer">
                <p>Employee user? <a href="${pageContext.request.contextPath}/login">Login here</a></p>
                <p><a href="${pageContext.request.contextPath}/">Back to Home</a></p>
            </div>
            <div class="auth-footer">
    <p>New Admin / HR? 
       <a href="${pageContext.request.contextPath}/admin/register">Register here</a>
    </p>
    <p>Employee user? <a href="${pageContext.request.contextPath}/login">Employee Login</a></p>
    <p><a href="${pageContext.request.contextPath}/">Back to Home</a></p>
</div>
            
        </div>
    </div>
</body>
</html>
