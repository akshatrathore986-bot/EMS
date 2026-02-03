<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<header class="app-header admin-header">
    <div class="header-left">
        <button class="menu-toggle" onclick="toggleSidebar()">☰</button>
        <h1 class="app-title">
            <span class="title-icon">⚙️</span> EMS Admin Panel
        </h1>
    </div>
    <div class="header-right">
        <div class="header-stats">
            <div class="stat-badge">
                <span class="stat-icon">👥</span>
                <span class="stat-count">--</span>
                <span class="stat-label">Employees</span>
            </div>
            <div class="stat-badge">
                <span class="stat-icon">📝</span>
                <span class="stat-count">--</span>
                <span class="stat-label">Pending</span>
            </div>
        </div>
        <div class="user-menu">
            <div class="user-info admin-user">
                <span class="user-avatar admin-avatar">
                    ${sessionScope.username.substring(0,1).toUpperCase()}
                </span>
                <div class="user-details">
                    <span class="user-name">${sessionScope.username}</span>
                    <span class="user-role">${sessionScope.role}</span>
                </div>
                <span class="dropdown-arrow">▼</span>
            </div>
            <div class="user-dropdown">
                <div class="dropdown-header">
                    <strong>${sessionScope.username}</strong>
                    <small>${sessionScope.role}</small>
                </div>
                <div class="dropdown-divider"></div>
                <a href="${pageContext.request.contextPath}/admin/system-settings">
                    <span class="dropdown-icon">⚙️</span> System Settings
                </a>
                <a href="${pageContext.request.contextPath}/employee/change-password">
                    <span class="dropdown-icon">🔒</span> Change Password
                </a>
                <div class="dropdown-divider"></div>
                <a href="${pageContext.request.contextPath}/logout" class="logout-link">
                    <span class="dropdown-icon">🚪</span> Logout
                </a>
            </div>
        </div>
    </div>
</header>

<style>
.admin-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
}

.admin-header .app-title {
    color: white;
    display: flex;
    align-items: center;
    gap: 0.5rem;
}

.title-icon {
    font-size: 1.5rem;
}

.header-stats {
    display: flex;
    gap: 1rem;
}

.stat-badge {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    padding: 0.5rem 1rem;
    background: rgba(255, 255, 255, 0.2);
    border-radius: 20px;
    backdrop-filter: blur(10px);
}

.stat-icon {
    font-size: 1.2rem;
}

.stat-count {
    font-weight: bold;
    font-size: 1.1rem;
}

.stat-label {
    font-size: 0.8rem;
    opacity: 0.9;
}

.admin-user {
    background: rgba(255, 255, 255, 0.2);
    color: white;
}

.admin-user:hover {
    background: rgba(255, 255, 255, 0.3);
}

.admin-avatar {
    background: white;
    color: var(--primary-color);
}

.user-details {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
}

.user-role {
    font-size: 0.75rem;
    opacity: 0.9;
}

@media (max-width: 968px) {
    .header-stats {
        display: none;
    }
}

@media (max-width: 768px) {
    .user-details {
        display: none;
    }
}
</style>
