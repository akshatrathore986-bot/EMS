<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<header class="app-header">
    <div class="header-left">
        <button class="menu-toggle" onclick="toggleSidebar()">☰</button>
        <h1 class="app-title">EMS - Employee Portal</h1>
    </div>
    <div class="header-right">
        <div class="header-notifications">
            <a href="${pageContext.request.contextPath}/employee/notifications" class="notification-bell">
                🔔
                <span class="notification-badge">3</span>
            </a>
        </div>
        <div class="user-menu">
            <div class="user-info">
                <span class="user-avatar">
                    ${sessionScope.username.substring(0,1).toUpperCase()}
                </span>
                <span class="user-name">${sessionScope.username}</span>
                <span class="dropdown-arrow">▼</span>
            </div>
            <div class="user-dropdown">
                <div class="dropdown-header">
                    <strong>${sessionScope.username}</strong>
                    <small>Employee</small>
                </div>
                <div class="dropdown-divider"></div>
                <a href="${pageContext.request.contextPath}/employee/profile">
                    <span class="dropdown-icon">👤</span> My Profile
                </a>
                <a href="${pageContext.request.contextPath}/employee/change-password">
                    <span class="dropdown-icon">🔒</span> Change Password
                </a>
                <a href="${pageContext.request.contextPath}/employee/notifications">
                    <span class="dropdown-icon">🔔</span> Notifications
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
.app-header {
    background: var(--white);
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    padding: 0.75rem 1.5rem;
    display: flex;
    justify-content: space-between;
    align-items: center;
    position: sticky;
    top: 0;
    z-index: 100;
}

.header-left {
    display: flex;
    align-items: center;
    gap: 1rem;
}

.menu-toggle {
    background: none;
    border: none;
    font-size: 1.5rem;
    cursor: pointer;
    padding: 0.5rem;
    border-radius: 4px;
    transition: background 0.3s;
}

.menu-toggle:hover {
    background: var(--light-color);
}

.app-title {
    color: var(--primary-color);
    font-size: 1.25rem;
    margin: 0;
}

.header-right {
    display: flex;
    align-items: center;
    gap: 1.5rem;
}

.notification-bell {
    position: relative;
    font-size: 1.5rem;
    text-decoration: none;
    padding: 0.5rem;
    border-radius: 50%;
    transition: background 0.3s;
}

.notification-bell:hover {
    background: var(--light-color);
}

.notification-badge {
    position: absolute;
    top: 0;
    right: 0;
    background: var(--danger-color);
    color: white;
    font-size: 0.7rem;
    padding: 0.15rem 0.4rem;
    border-radius: 10px;
    font-weight: bold;
}

.user-menu {
    position: relative;
}

.user-info {
    display: flex;
    align-items: center;
    gap: 0.5rem;
    padding: 0.5rem 1rem;
    background: var(--light-color);
    border-radius: 25px;
    cursor: pointer;
    transition: background 0.3s;
}

.user-info:hover {
    background: #e0e0e0;
}

.user-avatar {
    width: 35px;
    height: 35px;
    border-radius: 50%;
    background: var(--primary-color);
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
}

.user-name {
    font-weight: 500;
}

.dropdown-arrow {
    font-size: 0.7rem;
    color: #666;
}

.user-dropdown {
    display: none;
    position: absolute;
    top: calc(100% + 0.5rem);
    right: 0;
    background: var(--white);
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    border-radius: 8px;
    min-width: 220px;
    z-index: 1000;
}

.user-menu:hover .user-dropdown {
    display: block;
}

.dropdown-header {
    padding: 1rem;
    border-bottom: 1px solid var(--border-color);
}

.dropdown-header strong {
    display: block;
    margin-bottom: 0.25rem;
}

.dropdown-header small {
    color: #666;
    font-size: 0.85rem;
}

.dropdown-divider {
    height: 1px;
    background: var(--border-color);
    margin: 0.5rem 0;
}

.user-dropdown a {
    display: flex;
    align-items: center;
    gap: 0.75rem;
    padding: 0.75rem 1rem;
    color: var(--dark-color);
    text-decoration: none;
    transition: background 0.3s;
}

.user-dropdown a:hover {
    background: var(--light-color);
}

.dropdown-icon {
    font-size: 1.1rem;
}

.logout-link {
    color: var(--danger-color) !important;
}

@media (max-width: 768px) {
    .app-title {
        font-size: 1rem;
    }
    
    .user-name {
        display: none;
    }
}
</style>
