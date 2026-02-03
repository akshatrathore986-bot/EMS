<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EmployeeHub - Enterprise Employee Management System</title>
    <style>
        :root {
            /* Corporate Color Scheme - Professional Blue & Teal */
            --primary-blue: #0052CC;
            --primary-dark: #003D99;
            --accent-teal: #00B8D9;
            --accent-green: #36B37E;
            --neutral-50: #FAFBFC;
            --neutral-100: #F4F5F7;
            --neutral-200: #EBECF0;
            --neutral-300: #DFE1E6;
            --neutral-500: #6B778C;
            --neutral-700: #344563;
            --neutral-900: #172B4D;
            --white: #FFFFFF;
            --gradient-primary: linear-gradient(135deg, #0052CC 0%, #00B8D9 100%);
            --gradient-card: linear-gradient(135deg, #667EEA 0%, #764BA2 100%);
            --shadow-sm: 0 2px 4px rgba(23, 43, 77, 0.08);
            --shadow-md: 0 4px 12px rgba(23, 43, 77, 0.12);
            --shadow-lg: 0 8px 24px rgba(23, 43, 77, 0.15);
            --shadow-xl: 0 12px 40px rgba(23, 43, 77, 0.2);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', 'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell', sans-serif;
            line-height: 1.6;
            color: var(--neutral-900);
            background-color: var(--neutral-50);
            overflow-x: hidden;
        }

        /* Header & Navigation */
        .header {
            background: var(--gradient-primary);
            color: var(--white);
            padding: 0;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            box-shadow: var(--shadow-md);
        }

        .navbar {
            max-width: 1400px;
            margin: 0 auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1rem 2rem;
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.5rem;
            font-weight: 700;
            letter-spacing: -0.5px;
        }

        .logo-icon {
            width: 42px;
            height: 42px;
            background: var(--white);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
        }

        .nav-menu {
            display: flex;
            list-style: none;
            gap: 2.5rem;
            align-items: center;
        }

        .nav-menu a {
            color: var(--white);
            text-decoration: none;
            font-weight: 500;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            padding: 8px 16px;
            border-radius: 6px;
            position: relative;
        }

        .nav-menu a:hover {
            background: rgba(255, 255, 255, 0.15);
            transform: translateY(-2px);
        }

        .nav-menu a.active {
            background: rgba(255, 255, 255, 0.2);
        }

        .nav-cta {
            display: flex;
            gap: 1rem;
            align-items: center;
        }

        .btn {
            padding: 10px 24px;
            border: none;
            border-radius: 8px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary {
            background: var(--white);
            color: var(--primary-blue);
            box-shadow: var(--shadow-sm);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }

        .btn-secondary {
            background: transparent;
            color: var(--white);
            border: 2px solid var(--white);
        }

        .btn-secondary:hover {
            background: var(--white);
            color: var(--primary-blue);
        }

        .mobile-menu-toggle {
            display: none;
            background: transparent;
            border: none;
            color: var(--white);
            font-size: 1.8rem;
            cursor: pointer;
        }

        /* Hero Section */
        .hero {
            background: var(--gradient-primary);
            color: var(--white);
            padding: 140px 2rem 100px;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg width="60" height="60" xmlns="http://www.w3.org/2000/svg"><rect width="1" height="1" fill="white" opacity="0.1"/></svg>');
            opacity: 0.3;
        }

        .hero-container {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4rem;
            align-items: center;
            position: relative;
            z-index: 1;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            font-weight: 800;
            line-height: 1.1;
            margin-bottom: 1.5rem;
            letter-spacing: -1px;
        }

        .hero-content p {
            font-size: 1.25rem;
            margin-bottom: 2.5rem;
            opacity: 0.95;
            line-height: 1.7;
        }

        .hero-buttons {
            display: flex;
            gap: 1.5rem;
            flex-wrap: wrap;
        }

        .btn-large {
            padding: 16px 40px;
            font-size: 1.1rem;
            border-radius: 10px;
        }

        .hero-image {
            position: relative;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .hero-card {
            background: var(--white);
            border-radius: 20px;
            padding: 2rem;
            box-shadow: var(--shadow-xl);
            transform: perspective(1000px) rotateY(-5deg);
            transition: all 0.4s ease;
        }

        .hero-card:hover {
            transform: perspective(1000px) rotateY(0deg) translateY(-10px);
        }

        .hero-card img {
            width: 100%;
            border-radius: 12px;
            display: block;
        }

        /* Features Section */
        .features {
            padding: 100px 2rem;
            background: var(--white);
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        .section-header {
            text-align: center;
            margin-bottom: 4rem;
        }

        .section-badge {
            display: inline-block;
            background: var(--gradient-primary);
            color: var(--white);
            padding: 8px 20px;
            border-radius: 30px;
            font-size: 0.875rem;
            font-weight: 600;
            margin-bottom: 1rem;
            letter-spacing: 0.5px;
        }

        .section-header h2 {
            font-size: 2.75rem;
            color: var(--neutral-900);
            margin-bottom: 1rem;
            font-weight: 800;
        }

        .section-header p {
            font-size: 1.125rem;
            color: var(--neutral-500);
            max-width: 600px;
            margin: 0 auto;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 2.5rem;
        }

        .feature-card {
            background: var(--neutral-50);
            border-radius: 16px;
            padding: 2.5rem;
            transition: all 0.3s ease;
            border: 2px solid transparent;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--accent-teal);
        }

        .feature-icon {
            width: 64px;
            height: 64px;
            background: var(--gradient-primary);
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin-bottom: 1.5rem;
            box-shadow: var(--shadow-md);
        }

        .feature-card h3 {
            font-size: 1.5rem;
            color: var(--neutral-900);
            margin-bottom: 1rem;
            font-weight: 700;
        }

        .feature-card p {
            color: var(--neutral-700);
            line-height: 1.7;
            font-size: 1rem;
        }

        /* Team Section */
        .team {
            padding: 100px 2rem;
            background: var(--neutral-50);
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2.5rem;
            margin-top: 3rem;
        }

        .team-card {
            background: var(--white);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: var(--shadow-md);
            transition: all 0.3s ease;
        }

        .team-card:hover {
            transform: translateY(-10px);
            box-shadow: var(--shadow-xl);
        }

        .team-image {
            width: 100%;
            height: 320px;
            object-fit: cover;
            background: var(--gradient-card);
        }

        .team-info {
            padding: 2rem;
        }

        .team-info h3 {
            font-size: 1.5rem;
            color: var(--neutral-900);
            margin-bottom: 0.5rem;
            font-weight: 700;
        }

        .team-info .role {
            color: var(--accent-teal);
            font-weight: 600;
            margin-bottom: 1rem;
            font-size: 0.95rem;
        }

        .team-info p {
            color: var(--neutral-700);
            line-height: 1.6;
            font-size: 0.95rem;
        }

        .team-social {
            display: flex;
            gap: 1rem;
            margin-top: 1.5rem;
        }

        .social-link {
            width: 40px;
            height: 40px;
            background: var(--neutral-100);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--neutral-700);
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .social-link:hover {
            background: var(--primary-blue);
            color: var(--white);
            transform: translateY(-3px);
        }

        /* Stats Section */
        .stats {
            background: var(--gradient-primary);
            color: var(--white);
            padding: 80px 2rem;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 3rem;
            max-width: 1200px;
            margin: 0 auto;
        }

        .stat-card {
            text-align: center;
        }

        .stat-number {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 0.5rem;
            display: block;
        }

        .stat-label {
            font-size: 1.125rem;
            opacity: 0.9;
            font-weight: 500;
        }

        /* About Section */
        .about {
            padding: 100px 2rem;
            background: var(--white);
        }

        .about-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 5rem;
            align-items: center;
            max-width: 1400px;
            margin: 0 auto;
        }

        .about-image {
            border-radius: 20px;
            overflow: hidden;
            box-shadow: var(--shadow-xl);
        }

        .about-image img {
            width: 100%;
            height: 500px;
            object-fit: cover;
            display: block;
        }

        .about-content h2 {
            font-size: 2.75rem;
            margin-bottom: 1.5rem;
            color: var(--neutral-900);
            font-weight: 800;
        }

        .about-content p {
            font-size: 1.125rem;
            color: var(--neutral-700);
            line-height: 1.8;
            margin-bottom: 1.5rem;
        }

        .about-features {
            display: grid;
            gap: 1.5rem;
            margin-top: 2rem;
        }

        .about-feature {
            display: flex;
            align-items: center;
            gap: 1rem;
            padding: 1rem;
            background: var(--neutral-50);
            border-radius: 12px;
            transition: all 0.3s ease;
        }

        .about-feature:hover {
            background: var(--neutral-100);
            transform: translateX(8px);
        }

        .about-feature-icon {
            width: 48px;
            height: 48px;
            background: var(--gradient-primary);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: var(--white);
            flex-shrink: 0;
        }

        .about-feature-text {
            font-size: 1rem;
            color: var(--neutral-900);
            font-weight: 600;
        }

        /* Contact Section */
        .contact {
            padding: 100px 2rem;
            background: var(--neutral-50);
        }

        .contact-container {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1.2fr;
            gap: 5rem;
        }

        .contact-info h2 {
            font-size: 2.75rem;
            margin-bottom: 1.5rem;
            color: var(--neutral-900);
            font-weight: 800;
        }

        .contact-info p {
            font-size: 1.125rem;
            color: var(--neutral-700);
            margin-bottom: 2.5rem;
            line-height: 1.7;
        }

        .contact-methods {
            display: grid;
            gap: 1.5rem;
        }

        .contact-method {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            padding: 1.5rem;
            background: var(--white);
            border-radius: 12px;
            box-shadow: var(--shadow-sm);
            transition: all 0.3s ease;
        }

        .contact-method:hover {
            box-shadow: var(--shadow-md);
            transform: translateY(-4px);
        }

        .contact-method-icon {
            width: 56px;
            height: 56px;
            background: var(--gradient-primary);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: var(--white);
            flex-shrink: 0;
        }

        .contact-method-info h4 {
            font-size: 1rem;
            color: var(--neutral-500);
            margin-bottom: 0.25rem;
            font-weight: 600;
        }

        .contact-method-info p {
            font-size: 1.125rem;
            color: var(--neutral-900);
            margin: 0;
            font-weight: 600;
        }

        .contact-form {
            background: var(--white);
            padding: 3rem;
            border-radius: 20px;
            box-shadow: var(--shadow-lg);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: var(--neutral-900);
            font-weight: 600;
            font-size: 0.95rem;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 14px 18px;
            border: 2px solid var(--neutral-200);
            border-radius: 10px;
            font-size: 1rem;
            font-family: inherit;
            transition: all 0.3s ease;
            background: var(--neutral-50);
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: var(--primary-blue);
            background: var(--white);
            box-shadow: 0 0 0 4px rgba(0, 82, 204, 0.1);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 140px;
        }

        .btn-submit {
            width: 100%;
            background: var(--gradient-primary);
            color: var(--white);
            padding: 16px;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 1rem;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        /* Footer */
        .footer {
            background: var(--neutral-900);
            color: var(--white);
            padding: 80px 2rem 2rem;
        }

        .footer-container {
            max-width: 1400px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr;
            gap: 4rem;
            margin-bottom: 3rem;
        }

        .footer-about h3 {
            font-size: 1.75rem;
            margin-bottom: 1.5rem;
            font-weight: 700;
        }

        .footer-about p {
            color: var(--neutral-300);
            line-height: 1.7;
            margin-bottom: 2rem;
        }

        .footer-social {
            display: flex;
            gap: 1rem;
        }

        .footer-social a {
            width: 44px;
            height: 44px;
            background: var(--neutral-700);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--white);
            text-decoration: none;
            transition: all 0.3s ease;
        }

        .footer-social a:hover {
            background: var(--primary-blue);
            transform: translateY(-4px);
        }

        .footer-links h4 {
            font-size: 1.125rem;
            margin-bottom: 1.5rem;
            font-weight: 700;
        }

        .footer-links ul {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 0.75rem;
        }

        .footer-links a {
            color: var(--neutral-300);
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
        }

        .footer-links a:hover {
            color: var(--accent-teal);
            transform: translateX(4px);
        }

        .footer-bottom {
            border-top: 1px solid var(--neutral-700);
            padding-top: 2rem;
            text-align: center;
            color: var(--neutral-300);
        }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-in-up {
            animation: fadeInUp 0.6s ease-out;
        }

        /* Responsive Design */
        @media (max-width: 1024px) {
            .hero-container,
            .about-container,
            .contact-container {
                grid-template-columns: 1fr;
            }

            .hero-content h1 {
                font-size: 2.75rem;
            }

            .footer-container {
                grid-template-columns: 1fr 1fr;
                gap: 2.5rem;
            }
        }

        @media (max-width: 768px) {
            .nav-menu {
                display: none;
            }

            .mobile-menu-toggle {
                display: block;
            }

            .hero {
                padding: 120px 1.5rem 80px;
            }

            .hero-content h1 {
                font-size: 2.25rem;
            }

            .hero-content p {
                font-size: 1.05rem;
            }

            .section-header h2 {
                font-size: 2rem;
            }

            .features-grid,
            .team-grid {
                grid-template-columns: 1fr;
            }

            .stats-grid {
                grid-template-columns: 1fr 1fr;
            }

            .footer-container {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .contact-form {
                padding: 2rem;
            }
        }

        /* Success Message */
        .success-message {
            display: none;
            background: var(--accent-green);
            color: var(--white);
            padding: 1rem;
            border-radius: 10px;
            margin-bottom: 1rem;
            text-align: center;
            font-weight: 600;
        }

        .success-message.show {
            display: block;
            animation: fadeInUp 0.4s ease-out;
        }
    </style>
</head>
<body>
    <!-- Header & Navigation -->
    <header class="header">
        <nav class="navbar">
            <div class="logo">
                <div class="logo-icon">🏢</div>
                <span>EmployeeHub</span>
            </div>
            <ul class="nav-menu">
                <li><a href="#home" class="active">Home</a></li>
                <li><a href="#features">Features</a></li>
                <li><a href="#team">Our Team</a></li>
                <li><a href="#about">About Us</a></li>
                <li><a href="#contact">Contact</a></li>
            </ul>
            <div class="nav-cta">
                <a href="#contact" class="btn btn-secondary">Get Demo</a>
                <!-- Replace '#' with actual login URLs or controllers -->
                <a href="<c:url value='/login' />" class="btn btn-primary">Employee Login</a>
                <a href="<c:url value='/login' />" class="btn btn-secondary">Admin Login</a>

            </div>
            <button class="mobile-menu-toggle">☰</button>
        </nav>
    </header>

    <!-- Hero Section -->
    <section id="home" class="hero">
        <div class="hero-container">
            <div class="hero-content fade-in-up">
                <h1>Transform Your Workforce Management</h1>
                <p>Streamline HR operations, boost productivity, and empower your team with our enterprise-grade employee management platform trusted by Fortune 500 companies worldwide.</p>
                <div class="hero-buttons">
                    <a href="#contact" class="btn btn-primary btn-large">Start Free Trial</a>
                    <a href="#features" class="btn btn-secondary btn-large">Explore Features</a>
                </div>
            </div>
            <div class="hero-image">
                <div class="hero-card">
                    <img src="https://pplx-res.cloudinary.com/image/upload/v1762956543/search_images/6afe9cf7a9eb0144ffa4e138e5ff1e14b0c0264d.jpg" alt="Employee Management Dashboard" />
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats">
        <div class="stats-grid">
            <div class="stat-card">
                <span class="stat-number">50K+</span>
                <span class="stat-label">Active Users</span>
            </div>
            <div class="stat-card">
                <span class="stat-number">99.9%</span>
                <span class="stat-label">Uptime SLA</span>
            </div>
            <div class="stat-card">
                <span class="stat-number">2.5M+</span>
                <span class="stat-label">Tasks Managed</span>
            </div>
            <div class="stat-card">
                <span class="stat-number">150+</span>
                <span class="stat-label">Countries</span>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section id="features" class="features">
        <div class="container">
            <div class="section-header">
                <span class="section-badge">POWERFUL FEATURES</span>
                <h2>Everything You Need to Manage Your Team</h2>
                <p>Comprehensive tools designed for modern HR professionals and managers</p>
            </div>
            <div class="features-grid">
                <div class="feature-card">
                    <div class="feature-icon">👥</div>
                    <h3>Employee Management</h3>
                    <p>Centralized employee database with comprehensive profiles, documents, and performance tracking. Manage onboarding, offboarding, and everything in between seamlessly.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📊</div>
                    <h3>Advanced Analytics</h3>
                    <p>Real-time insights and customizable dashboards to track workforce metrics, productivity trends, and make data-driven decisions that impact your bottom line.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">⏰</div>
                    <h3>Time &amp; Attendance</h3>
                    <p>Accurate time tracking with geolocation, shift management, overtime calculations, and seamless integration with payroll systems for precise compensation.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">💰</div>
                    <h3>Payroll Processing</h3>
                    <p>Automated payroll calculations with tax compliance, direct deposits, and detailed pay stubs. Support for multiple pay schedules and currencies for global teams.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">📅</div>
                    <h3>Leave Management</h3>
                    <p>Streamlined vacation requests, sick leave tracking, and approval workflows. Balance tracking and calendar integration keep teams aligned and informed.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🎯</div>
                    <h3>Performance Reviews</h3>
                    <p>360-degree feedback system with goal tracking, performance metrics, and development plans. Conduct reviews that drive growth and recognition effectively.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔔</div>
                    <h3>Smart Notifications</h3>
                    <p>Stay informed with intelligent alerts for important events, pending approvals, and deadline reminders. Multi-channel notifications via email, SMS, and in-app.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🔐</div>
                    <h3>Enterprise Security</h3>
                    <p>Bank-level encryption, role-based access control, and comprehensive audit logs. SOC 2 Type II certified with GDPR and HIPAA compliance built-in.</p>
                </div>
                <div class="feature-card">
                    <div class="feature-icon">🌐</div>
                    <h3>Global Accessibility</h3>
                    <p>Cloud-based platform accessible from anywhere on any device. Mobile apps for iOS and Android ensure your team stays connected on the go.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section id="team" class="team">
        <div class="container">
            <div class="section-header">
                <span class="section-badge">MEET THE TEAM</span>
                <h2>Leadership That Drives Innovation</h2>
                <p>Our experienced team is dedicated to transforming workplace management</p>
            </div>
            <div class="team-grid">
                <div class="team-card">
                    <img src="https://pplx-res.cloudinary.com/image/upload/v1763749042/search_images/b240dcd3cd6e03b38e5e693f839fdca50991f3f2.jpg" alt="Sarah Johnson" class="team-image" />
                    <div class="team-info">
                        <h3>Sarah Johnson</h3>
                        <p class="role">Chief Executive Officer</p>
                        <p>15+ years leading enterprise software companies with a passion for workplace innovation and employee empowerment.</p>
                        <div class="team-social">
                            <a href="#" class="social-link">in</a>
                            <a href="#" class="social-link">𝕏</a>
                            <a href="#" class="social-link">@</a>
                        </div>
                    </div>
                </div>
                <div class="team-card">
                    <img src="https://pplx-res.cloudinary.com/image/upload/v1763749043/search_images/cc71f844bb0d2a3ac2ada10323990ed0e8753aa7.jpg" alt="Michael Chen" class="team-image" />
                    <div class="team-info">
                        <h3>Michael Chen</h3>
                        <p class="role">Chief Technology Officer</p>
                        <p>Former senior architect at Google, specializing in scalable cloud infrastructure and AI-powered automation systems.</p>
                        <div class="team-social">
                            <a href="#" class="social-link">in</a>
                            <a href="#" class="social-link">𝕏</a>
                            <a href="#" class="social-link">@</a>
                        </div>
                    </div>
                </div>
                <div class="team-card">
                    <img src="https://pplx-res.cloudinary.com/image/upload/v1763015022/search_images/b119ce2b7d35e76d54449ee114abca5aae517d99.jpg" alt="Emily Rodriguez" class="team-image" />
                    <div class="team-info">
                        <h3>Emily Rodriguez</h3>
                        <p class="role">VP of Product Design</p>
                        <p>Award-winning UX designer focused on creating intuitive interfaces that delight users and streamline complex workflows.</p>
                        <div class="team-social">
                            <a href="#" class="social-link">in</a>
                            <a href="#" class="social-link">𝕏</a>
                            <a href="#" class="social-link">@</a>
                        </div>
                    </div>
                </div>
                <div class="team-card">
                    <img src="https://pplx-res.cloudinary.com/image/upload/v1763749042/search_images/b240dcd3cd6e03b38e5e693f839fdca50991f3f2.jpg" alt="David Thompson" class="team-image" />
                    <div class="team-info">
                        <h3>David Thompson</h3>
                        <p class="role">Head of Customer Success</p>
                        <p>Dedicated to ensuring every client achieves their goals with personalized support and strategic guidance for optimal outcomes.</p>
                        <div class="team-social">
                            <a href="#" class="social-link">in</a>
                            <a href="#" class="social-link">𝕏</a>
                            <a href="#" class="social-link">@</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about">
        <div class="about-container">
            <div class="about-image">
                <img src="https://pplx-res.cloudinary.com/image/upload/v1763124173/search_images/5a3487039369edcb26896dcb6fddb183f4c768cc.jpg" alt="Modern Office Environment" />
            </div>
            <div class="about-content">
                <h2>Empowering Organizations Since 2015</h2>
                <p>EmployeeHub was founded with a simple mission: to make workforce management effortless, efficient, and employee-centric. We've grown from a small startup to a trusted partner for thousands of organizations worldwide.</p>
                <p>Our platform combines cutting-edge technology with deep HR expertise to deliver a solution that not only meets today's needs but anticipates tomorrow's challenges.</p>
                <div class="about-features">
                    <div class="about-feature">
                        <div class="about-feature-icon">🏆</div>
                        <span class="about-feature-text">Award-winning platform recognized by industry leaders</span>
                    </div>
                    <div class="about-feature">
                        <div class="about-feature-icon">🌍</div>
                        <span class="about-feature-text">Serving clients in over 150 countries globally</span>
                    </div>
                    <div class="about-feature">
                        <div class="about-feature-icon">🔧</div>
                        <span class="about-feature-text">Continuous innovation with monthly feature updates</span>
                    </div>
                    <div class="about-feature">
                        <div class="about-feature-icon">💼</div>
                        <span class="about-feature-text">Trusted by Fortune 500 companies and startups alike</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="contact">
        <div class="container">
            <div class="section-header">
                <span class="section-badge">GET IN TOUCH</span>
                <h2>Ready to Transform Your Workplace?</h2>
                <p>Let's discuss how EmployeeHub can help your organization thrive</p>
            </div>
            <div class="contact-container">
                <div class="contact-info">
                    <h2>Let's Connect</h2>
                    <p>Our team is here to answer your questions and help you get started with the perfect solution for your organization.</p>
                    <div class="contact-methods">
                        <div class="contact-method">
                            <div class="contact-method-icon">📧</div>
                            <div class="contact-method-info">
                                <h4>Email Us</h4>
                                <p>hello@employeehub.com</p>
                            </div>
                        </div>
                        <div class="contact-method">
                            <div class="contact-method-icon">📞</div>
                            <div class="contact-method-info">
                                <h4>Call Us</h4>
                                <p>+1 (555) 123-4567</p>
                            </div>
                        </div>
                        <div class="contact-method">
                            <div class="contact-method-icon">📍</div>
                            <div class="contact-method-info">
                                <h4>Visit Us</h4>
                                <p>123 Business Park, Silicon Valley, CA 94025</p>
                            </div>
                        </div>
                        <div class="contact-method">
                            <div class="contact-method-icon">💬</div>
                            <div class="contact-method-info">
                                <h4>Live Chat</h4>
                                <p>Available Mon-Fri, 9AM-6PM PST</p>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="contact-form">
                    <div id="successMessage" class="success-message">
                        ✓ Thank you! We'll get back to you within 24 hours.
                    </div>
                    <form id="contactForm" action="<c:url value='/contact' />" method="post">
                        <div class="form-group">
                            <label for="name">Full Name *</label>
                            <input type="text" id="name" name="name" required placeholder="John Doe" />
                        </div>
                        <div class="form-group">
                            <label for="email">Work Email *</label>
                            <input type="email" id="email" name="email" required placeholder="john@company.com" />
                        </div>
                        <div class="form-group">
                            <label for="company">Company Name</label>
                            <input type="text" id="company" name="company" placeholder="Your Company" />
                        </div>
                        <div class="form-group">
                            <label for="employees">Company Size</label>
                            <select id="employees" name="employees">
                                <option value="">Select company size</option>
                                <option value="1-50">1-50 employees</option>
                                <option value="51-200">51-200 employees</option>
                                <option value="201-500">201-500 employees</option>
                                <option value="501-1000">501-1000 employees</option>
                                <option value="1000+">1000+ employees</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="message">Message *</label>
                            <textarea id="message" name="message" required placeholder="Tell us about your needs..."></textarea>
                        </div>
                        <button type="submit" class="btn-submit">Send Message</button>
                    </form>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-container">
            <div class="footer-about">
                <h3>EmployeeHub</h3>
                <p>The world's most trusted employee management platform. Built for modern enterprises, designed for exceptional experiences.</p>
                <div class="footer-social">
                    <a href="#">f</a>
                    <a href="#">𝕏</a>
                    <a href="#">in</a>
                    <a href="#">📷</a>
                    <a href="#">▶</a>
                </div>
            </div>
            <div class="footer-links">
                <h4>Product</h4>
                <ul>
                    <li><a href="#features">Features</a></li>
                    <li><a href="#">Pricing</a></li>
                    <li><a href="#">Integrations</a></li>
                    <li><a href="#">Security</a></li>
                    <li><a href="#">Mobile Apps</a></li>
                </ul>
            </div>
            <div class="footer-links">
                <h4>Company</h4>
                <ul>
                    <li><a href="#about">About Us</a></li>
                    <li><a href="#">Careers</a></li>
                    <li><a href="#">Press Kit</a></li>
                    <li><a href="#">Partners</a></li>
                    <li><a href="#">Blog</a></li>
                </ul>
            </div>
            <div class="footer-links">
                <h4>Support</h4>
                <ul>
                    <li><a href="#contact">Contact Us</a></li>
                    <li><a href="#">Help Center</a></li>
                    <li><a href="#">Documentation</a></li>
                    <li><a href="#">API Reference</a></li>
                    <li><a href="#">Status</a></li>
                </ul>
            </div>
        </div>
        <div class="footer-bottom">
            <p>&copy; 2025 EmployeeHub. All rights reserved. | <a href="#" style="color: var(--neutral-300);">Privacy Policy</a> | <a href="#" style="color: var(--neutral-300);">Terms of Service</a></p>
        </div>
    </footer>

    <script>
        // Smooth Scrolling for Navigation
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    const headerOffset = 80;
                    const elementPosition = target.getBoundingClientRect().top;
                    const offsetPosition = elementPosition + window.pageYOffset - headerOffset;

                    window.scrollTo({
                        top: offsetPosition,
                        behavior: 'smooth'
                    });

                    // Update active nav link
                    document.querySelectorAll('.nav-menu a').forEach(link => {
                        link.classList.remove('active');
                    });
                    this.classList.add('active');
                }
            });
        });

        // Update active nav on scroll
        window.addEventListener('scroll', () => {
            let current = '';
            const sections = document.querySelectorAll('section[id]');
            
            sections.forEach(section => {
                const sectionTop = section.offsetTop;
                const sectionHeight = section.clientHeight;
                if (pageYOffset >= (sectionTop - 100)) {
                    current = section.getAttribute('id');
                }
            });

            document.querySelectorAll('.nav-menu a').forEach(link => {
                link.classList.remove('active');
                if (link.getAttribute('href') === `#${current}`) {
                    link.classList.add('active');
                }
            });
        });

        // Contact Form Submission
        const contactForm = document.getElementById('contactForm');
        if(contactForm){
            contactForm.addEventListener('submit', function(e) {
                // if you want server-side handling leave this commented and let form submit normally
                e.preventDefault();

                // Show success message
                const successMessage = document.getElementById('successMessage');
                successMessage.classList.add('show');

                // Optionally send with fetch/ajax to server endpoint:
                // const formData = new FormData(this);
                // fetch('<c:url value="/contact" />', { method: 'POST', body: formData }).then(...)

                // Reset form
                this.reset();

                // Hide success message after 5 seconds
                setTimeout(() => {
                    successMessage.classList.remove('show');
                }, 5000);
            });
        }

        // Mobile Menu Toggle (placeholder for mobile menu implementation)
        const mobileToggle = document.querySelector('.mobile-menu-toggle');
        if(mobileToggle){
            mobileToggle.addEventListener('click', function() {
                alert('Mobile menu functionality - Would toggle navigation menu on mobile devices');
            });
        }

        // Add fade-in animation on scroll
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };

        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }
            });
        }, observerOptions);

        // Observe all feature cards, team cards, etc.
        document.querySelectorAll('.feature-card, .team-card, .about-feature').forEach(el => {
            el.style.opacity = '0';
            el.style.transform = 'translateY(30px)';
            el.style.transition = 'all 0.6s ease-out';
            observer.observe(el);
        });
    </script>
</body>
</html>
