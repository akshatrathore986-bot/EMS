<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>System Settings - EMS</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
</head>
<body>
    <div class="app-container">
        <%@ include file="includes/admin-header.jsp" %>
        
        <div class="main-content">
            <%@ include file="includes/admin-sidebar.jsp" %>
            
            <main class="content">
                <div class="page-header">
                    <h1>System Settings</h1>
                </div>
                
                <div class="settings-container">
                    <div class="settings-card">
                        <h3>General Settings</h3>
                        <form class="settings-form">
                            <div class="form-group">
                                <label for="companyName">Company Name</label>
                                <input type="text" id="companyName" class="form-control" value="Employee Management System">
                            </div>
                            <div class="form-group">
                                <label for="timezone">Timezone</label>
                                <select id="timezone" class="form-control">
                                    <option value="Asia/Kolkata" selected>Asia/Kolkata (IST)</option>
                                    <option value="America/New_York">America/New_York (EST)</option>
                                    <option value="Europe/London">Europe/London (GMT)</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </form>
                    </div>
                    
                    <div class="settings-card">
                        <h3>Attendance Settings</h3>
                        <form class="settings-form">
                            <div class="form-group">
                                <label for="workingHours">Daily Working Hours</label>
                                <input type="number" id="workingHours" class="form-control" value="9">
                            </div>
                            <div class="form-group">
                                <label for="gracePeriod">Grace Period (minutes)</label>
                                <input type="number" id="gracePeriod" class="form-control" value="15">
                            </div>
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </form>
                    </div>
                    
                    <div class="settings-card">
                        <h3>Leave Settings</h3>
                        <form class="settings-form">
                            <div class="form-group">
                                <label for="clQuota">Casual Leave Quota (per year)</label>
                                <input type="number" id="clQuota" class="form-control" value="12">
                            </div>
                            <div class="form-group">
                                <label for="slQuota">Sick Leave Quota (per year)</label>
                                <input type="number" id="slQuota" class="form-control" value="10">
                            </div>
                            <div class="form-group">
                                <label for="plQuota">Privilege Leave Quota (per year)</label>
                                <input type="number" id="plQuota" class="form-control" value="15">
                            </div>
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </form>
                    </div>
                    
                    <div class="settings-card">
                        <h3>Email Notifications</h3>
                        <form class="settings-form">
                            <div class="form-group">
                                <label class="checkbox-label">
                                    <input type="checkbox" checked> Leave Request Notifications
                                </label>
                            </div>
                            <div class="form-group">
                                <label class="checkbox-label">
                                    <input type="checkbox" checked> Attendance Reminders
                                </label>
                            </div>
                            <div class="form-group">
                                <label class="checkbox-label">
                                    <input type="checkbox" checked> Performance Review Alerts
                                </label>
                            </div>
                            <button type="submit" class="btn btn-primary">Save Changes</button>
                        </form>
                    </div>
                </div>
            </main>
        </div>
    </div>
    
    <script src="${pageContext.request.contextPath}/resources/js/script.js"></script>
</body>
</html>
