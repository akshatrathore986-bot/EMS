<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Registration - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
<div class="auth-container">
    <div class="auth-card" style="max-width: 600px;">
        <div class="auth-header">
            <h1>EMS</h1>
            <h2>Admin Registration</h2>
            <p>Create a new Admin / HR account</p>
        </div>

        <c:if test="${error != null}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <c:if test="${success != null}">
            <div class="alert alert-success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/admin/register" method="post" class="auth-form">

            <div class="form-section">
                <h3>Admin Details</h3>

                <div class="form-group">
                    <label for="username" class="form-label">Username *</label>
                    <input type="text" id="username" name="username" class="form-control"
                           placeholder="Choose admin username" required minlength="4">
                </div>

                <div class="form-group">
                    <label for="email" class="form-label">Email *</label>
                    <input type="email" id="email" name="email" class="form-control"
                           placeholder="Admin email" required>
                </div>

                <div class="form-group">
                    <label for="role" class="form-label">Admin Role *</label>
                    <select id="role" name="role" class="form-control" required>
                        <option value="">Select Role</option>
                        <option value="Admin">Admin</option>
                        <option value="HR">HR</option>
                    </select>
                </div>
            </div>

            <div class="form-section">
                <h3>Account Security</h3>

                <div class="form-group">
                    <label for="password" class="form-label">Password *</label>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="Enter password" required minlength="6">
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
                    <input type="checkbox" required> I confirm that this user should have Admin / HR access
                </label>
            </div>

            <button type="submit" class="btn btn-primary btn-full-width">Create Admin Account</button>
        </form>

        <div class="auth-footer">
            <p>Already have admin account?
                <a href="${pageContext.request.contextPath}/admin/login">Login here</a>
            </p>
            <p><a href="${pageContext.request.contextPath}/">Back to Home</a></p>
        </div>
    </div>
</div>

<script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
<script>
    document.querySelector('.auth-form').addEventListener('submit', function (e) {
        var p1 = document.getElementById('password').value;
        var p2 = document.getElementById('confirmPassword').value;
        if (p1 !== p2) {
            e.preventDefault();
            alert('Passwords do not match!');
        }
    });
</script>
</body>
</html>
