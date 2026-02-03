<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="error-container">
        <div class="error-content">
            <h1 class="error-code">⚠️</h1>
            <h2>Oops! Something went wrong</h2>
            <p>We encountered an unexpected error while processing your request.</p>
            <div class="error-details">
                <p><strong>Error Message:</strong> <%= exception != null ? exception.getMessage() : "Unknown error" %></p>
            </div>
            <div class="error-actions">
                <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Go to Home</a>
                <a href="javascript:history.back()" class="btn btn-outline">Go Back</a>
            </div>
        </div>
    </div>
</body>
</html>
