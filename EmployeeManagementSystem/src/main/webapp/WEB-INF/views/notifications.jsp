<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Notifications - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/employee-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/employee-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>Notifications</h1>
                    <button class="btn btn-outline">Mark All as Read</button>
                </div>
                
                <div class="notifications-container">
                    <div class="notification-item unread">
                        <div class="notification-icon" style="background-color: #4CAF50;">
                            <span>✓</span>
                        </div>
                        <div class="notification-content">
                            <h4>Leave Request Approved</h4>
                            <p>Your casual leave request for Nov 20-22 has been approved.</p>
                            <span class="notification-time">2 hours ago</span>
                        </div>
                    </div>
                    
                    <div class="notification-item unread">
                        <div class="notification-icon" style="background-color: #2196F3;">
                            <span>ℹ</span>
                        </div>
                        <div class="notification-content">
                            <h4>Performance Review Scheduled</h4>
                            <p>Your quarterly performance review is scheduled for Nov 30, 2024.</p>
                            <span class="notification-time">1 day ago</span>
                        </div>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon" style="background-color: #FF9800;">
                            <span>📢</span>
                        </div>
                        <div class="notification-content">
                            <h4>Company Announcement</h4>
                            <p>Holiday list for 2025 has been published. Check the company portal for details.</p>
                            <span class="notification-time">3 days ago</span>
                        </div>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon" style="background-color: #9C27B0;">
                            <span>💰</span>
                        </div>
                        <div class="notification-content">
                            <h4>Salary Credited</h4>
                            <p>Your salary for November 2024 has been credited to your account.</p>
                            <span class="notification-time">5 days ago</span>
                        </div>
                    </div>
                    
                    <div class="notification-item">
                        <div class="notification-icon" style="background-color: #607D8B;">
                            <span>🔔</span>
                        </div>
                        <div class="notification-content">
                            <h4>System Update</h4>
                            <p>The EMS system will undergo maintenance on Saturday, 11 PM - 2 AM.</p>
                            <span class="notification-time">1 week ago</span>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
