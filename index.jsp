<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("pageTitle", "Home"); request.setAttribute("activePage", "home"); %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-guest.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-5 ems-animate">Welcome to the Employee Management System</h1>
        <p class="lead col-lg-8 mx-auto ems-animate ems-animate-delay-1">
            One place to register employees, manage records, and keep everything organised &mdash;
            built for admins and employees alike.
        </p>
        <div class="d-flex justify-content-center gap-3 mt-4 ems-animate ems-animate-delay-2">
            <a href="register.jsp" class="btn btn-ems-primary btn-lg"><i class="fa-solid fa-user-plus me-2"></i>Get Started</a>
            <a href="login.jsp" class="btn btn-ems-outline btn-lg"><i class="fa-solid fa-right-to-bracket me-2"></i>Login</a>
        </div>
    </div>
</header>

<main class="container">
    <div class="row g-4 mt-n5 position-relative" style="z-index:2;">
        <div class="col-md-4 ems-animate">
            <div class="ems-card p-4 h-100">
                <div class="ems-stat-icon bg-grad-blue text-white mb-3"><i class="fa-solid fa-id-card"></i></div>
                <h5 class="ems-section-title">Employee Records</h5>
                <p class="text-muted mb-0">Register once, then keep profile, department and contact details always up to date.</p>
            </div>
        </div>
        <div class="col-md-4 ems-animate ems-animate-delay-1">
            <div class="ems-card p-4 h-100">
                <div class="ems-stat-icon bg-grad-green text-white mb-3"><i class="fa-solid fa-magnifying-glass"></i></div>
                <h5 class="ems-section-title">Instant Search</h5>
                <p class="text-muted mb-0">Admins can look up any employee by email in seconds, straight from the dashboard.</p>
            </div>
        </div>
        <div class="col-md-4 ems-animate ems-animate-delay-2">
            <div class="ems-card p-4 h-100">
                <div class="ems-stat-icon bg-grad-violet text-white mb-3"><i class="fa-solid fa-shield-halved"></i></div>
                <h5 class="ems-section-title">Role-Based Access</h5>
                <p class="text-muted mb-0">Admins manage the whole workforce, while employees securely view their own profile.</p>
            </div>
        </div>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
