<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<aside class="sidebar admin-sidebar" id="sidebar">
    <div class="sidebar-header">
        <h3>Admin Menu</h3>
    </div>
    
    <nav class="sidebar-nav">
        <div class="nav-section">
            <div class="nav-section-title">OVERVIEW</div>
            <a href="${pageContext.request.contextPath}/admin/dashboard" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'admin/dashboard') ? 'active' : ''}">
                <span class="nav-icon">🏠</span>
                <span class="nav-label">Dashboard</span>
            </a>
        </div>
        
        <div class="nav-section">
            <div class="nav-section-title">EMPLOYEE MANAGEMENT</div>
            <a href="${pageContext.request.contextPath}/admin/manage-employees" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'manage-employees') ? 'active' : ''}">
                <span class="nav-icon">👥</span>
                <span class="nav-label">All Employees</span>
            </a>
            
            <a href="${pageContext.request.contextPath}/admin/add-employee" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'add-employee') ? 'active' : ''}">
                <span class="nav-icon">➕</span>
                <span class="nav-label">Add Employee</span>
            </a>
        </div>
        
        <div class="nav-section">
            <div class="nav-section-title">ATTENDANCE</div>
            <a href="${pageContext.request.contextPath}/admin/manage-attendance" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'manage-attendance') ? 'active' : ''}">
                <span class="nav-icon">📅</span>
                <span class="nav-label">Manage Attendance</span>
            </a>
            
            <a href="${pageContext.request.contextPath}/admin/attendance-report" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'attendance-report') ? 'active' : ''}">
                <span class="nav-icon">📊</span>
                <span class="nav-label">Reports</span>
            </a>
        </div>
        
        <div class="nav-section">
            <div class="nav-section-title">LEAVE MANAGEMENT</div>
            <a href="${pageContext.request.contextPath}/admin/manage-leaves" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'manage-leaves') ? 'active' : ''}">
                <span class="nav-icon">📝</span>
                <span class="nav-label">Manage Leaves</span>
                <span class="nav-badge">--</span>
            </a>
            
            <a href="${pageContext.request.contextPath}/admin/leave-policy" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'leave-policy') ? 'active' : ''}">
                <span class="nav-icon">📋</span>
                <span class="nav-label">Leave Policy</span>
            </a>
        </div>
        
        <div class="nav-section">
            <div class="nav-section-title">PERFORMANCE</div>
            <a href="${pageContext.request.contextPath}/admin/manage-performance" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'manage-performance') ? 'active' : ''}">
                <span class="nav-icon">⭐</span>
                <span class="nav-label">Reviews</span>
            </a>
        </div>
        
        <div class="nav-section">
            <div class="nav-section-title">SYSTEM</div>
            <a href="${pageContext.request.contextPath}/admin/system-settings" 
               class="nav-item ${fn:contains(pageContext.request.requestURI, 'system-settings') ? 'active' : ''}">
                <span class="nav-icon">⚙️</span>
                <span class="nav-label">Settings</span>
            </a>
        </div>
    </nav>
    
    <div class="sidebar-footer">
        <div class="admin-badge">
            <span class="badge-icon">🛡️</span>
            <div class="badge-text">
                <strong>Admin Mode</strong>
                <small>Full Access</small>
            </div>
        </div>
    </div>
</aside>

<style>
.admin-sidebar {
    background: linear-gradient(180deg, #f8f9fa 0%, #ffffff 100%);
}

.sidebar-header {
    padding: 1rem 1.5rem;
    border-bottom: 2px solid var(--border-color);
}

.sidebar-header h3 {
    margin: 0;
    font-size: 1.1rem;
    color: var(--dark-color);
}

.nav-section {
    padding: 1rem 0;
    border-bottom: 1px solid var(--border-color);
}

.nav-section:last-of-type {
    border-bottom: none;
}

.nav-section-title {
    padding: 0.5rem 1.5rem;
    font-size: 0.75rem;
    font-weight: 600;
    color: #666;
    letter-spacing: 0.5px;
}

.nav-badge {
    margin-left: auto;
    background: var(--danger-color);
    color: white;
    font-size: 0.7rem;
    padding: 0.2rem 0.5rem;
    border-radius: 10px;
    font-weight: bold;
}

.admin-badge {
    display: flex;
    align-items: center;
    gap: 0.75rem;
    padding: 1rem;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 8px;
    color: white;
}

.badge-icon {
    font-size: 2rem;
}

.badge-text {
    display: flex;
    flex-direction: column;
}

.badge-text strong {
    font-size: 0.9rem;
}

.badge-text small {
    font-size: 0.75rem;
    opacity: 0.9;
}
</style>
