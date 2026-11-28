<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("pageTitle", "About Us"); request.setAttribute("activePage", "about"); %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-guest.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-6 ems-animate"><i class="fa-solid fa-circle-info me-2"></i>About Us</h1>
    </div>
</header>

<main class="container">
    <div class="ems-card ems-form-wide p-4 p-md-5 ems-animate">
        <p class="fs-5">
            We are a leading HR and employee management solution provider. Our mission is to
            simplify workforce management using modern technologies.
        </p>
        <p class="text-muted mb-0">
            From onboarding a new hire to keeping department and contact details current,
            the Employee Management System gives administrators and employees one simple,
            secure place to get it done.
        </p>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
