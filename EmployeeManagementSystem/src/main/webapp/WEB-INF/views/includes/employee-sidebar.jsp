<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<aside class="sidebar" id="sidebar">
    <nav class="sidebar-nav">
        <a href="${pageContext.request.contextPath}/employee/dashboard" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'dashboard') ? 'active' : ''}">
            <span class="nav-icon">🏠</span>
            <span class="nav-label">Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/employee/profile" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'profile') ? 'active' : ''}">
            <span class="nav-icon">👤</span>
            <span class="nav-label">My Profile</span>
        </a>
        
        <div class="nav-divider"></div>
        
        <a href="${pageContext.request.contextPath}/employee/attendance" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'attendance') and not fn:contains(pageContext.request.requestURI, 'analytics') ? 'active' : ''}">
            <span class="nav-icon">📅</span>
            <span class="nav-label">Attendance</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/employee/attendance-analytics" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'analytics') ? 'active' : ''}">
            <span class="nav-icon">📊</span>
            <span class="nav-label">Attendance Analytics</span>
        </a>
        
        <div class="nav-divider"></div>
        
        <a href="${pageContext.request.contextPath}/employee/leave-request" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'leave-request') ? 'active' : ''}">
            <span class="nav-icon">📝</span>
            <span class="nav-label">Apply Leave</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/employee/leave-list" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'leave-list') ? 'active' : ''}">
            <span class="nav-icon">📋</span>
            <span class="nav-label">My Leaves</span>
        </a>
        
        <div class="nav-divider"></div>
        
        <a href="${pageContext.request.contextPath}/employee/performance" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'performance') ? 'active' : ''}">
            <span class="nav-icon">⭐</span>
            <span class="nav-label">Performance</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/employee/salary-slip" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'salary') ? 'active' : ''}">
            <span class="nav-icon">💰</span>
            <span class="nav-label">Salary Slip</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/employee/notifications" 
           class="nav-item ${fn:contains(pageContext.request.requestURI, 'notifications') ? 'active' : ''}">
            <span class="nav-icon">🔔</span>
            <span class="nav-label">Notifications</span>
        </a>
    </nav>
    
    <div class="sidebar-footer">
        <div class="user-card">
            <div class="user-card-avatar">
                ${fn:substring(sessionScope.username, 0, 1).toUpperCase()}
            </div>
            <div class="user-card-info">
                <strong>${sessionScope.username}</strong>
                <small>Employee</small>
            </div>
        </div>
    </div>
</aside>

<style>
.sidebar {
    width: 260px;
    background: var(--white);
    box-shadow: 2px 0 4px rgba(0,0,0,0.1);
    display: flex;
    flex-direction: column;
    height: calc(100vh - 60px);
    position: sticky;
    top: 60px;
}

.sidebar-nav {
    flex: 1;
    padding: 1rem 0;
    overflow-y: auto;
}

.nav-item {
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 0.875rem 1.5rem;
    color: var(--dark-color);
    text-decoration: none;
    transition: all 0.3s;
    border-left: 3px solid transparent;
}

.nav-item:hover {
    background: var(--light-color);
    color: var(--primary-color);
    border-left-color: var(--primary-color);
}

.nav-item.active {
    background: rgba(33, 150, 243, 0.1);
    color: var(--primary-color);
    border-left-color: var(--primary-color);
    font-weight: 500;
}

.nav-icon {
    font-size: 1.25rem;
    width: 24px;
    text-align: center;
}

.nav-label {
    font-size: 0.95rem;
}

.nav-divider {
    height: 1px;
    background: var(--border-color);
    margin: 0.5rem 1.5rem;
}

.sidebar-footer {
    padding: 1rem;
    border-top: 1px solid var(--border-color);
}

.user-card {
    display: flex;
    align-items: center;
    gap: 0.75rem;
    padding: 0.75rem;
    background: var(--light-color);
    border-radius: 8px;
}

.user-card-avatar {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: var(--primary-color);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    font-size: 1.1rem;
}

.user-card-info {
    display: flex;
    flex-direction: column;
}

.user-card-info strong {
    font-size: 0.9rem;
    color: var(--dark-color);
}

.user-card-info small {
    font-size: 0.75rem;
    color: #666;
}

@media (max-width: 768px) {
    .sidebar {
        position: fixed;
        left: -260px;
        top: 60px;
        height: calc(100vh - 60px);
        transition: left 0.3s;
        z-index: 99;
    }
    
    .sidebar.active {
        left: 0;
    }
}
</style>
