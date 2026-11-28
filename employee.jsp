<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("pageTitle", "My Dashboard"); request.setAttribute("activePage", "dashboard"); %>
<%@ include file="includes/authGuard.jsp" %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-employee.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-6 ems-animate">Welcome, <%=session.getAttribute("email")%></h1>
        <p class="lead ems-animate ems-animate-delay-1">Glad to have you here. Manage your profile below.</p>
    </div>
</header>

<main class="container">
    <div class="row g-4 mt-n5 position-relative justify-content-center" style="z-index:2;">
        <div class="col-md-5 ems-animate">
            <a href="viewprofile" class="ems-card d-block p-4 h-100 text-decoration-none">
                <div class="ems-stat-icon bg-grad-blue text-white mb-3"><i class="fa-solid fa-id-card"></i></div>
                <h5 class="ems-section-title">View My Profile</h5>
                <p class="text-muted mb-0">See your full employee record on file.</p>
            </a>
        </div>
        <div class="col-md-5 ems-animate ems-animate-delay-1">
            <a href="logout" class="ems-card d-block p-4 h-100 text-decoration-none">
                <div class="ems-stat-icon bg-grad-amber text-white mb-3"><i class="fa-solid fa-right-from-bracket"></i></div>
                <h5 class="ems-section-title">Logout</h5>
                <p class="text-muted mb-0">Securely end your session.</p>
            </a>
        </div>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
