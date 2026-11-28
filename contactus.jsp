<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("pageTitle", "Contact Us"); request.setAttribute("activePage", "contact"); %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-guest.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-6 ems-animate"><i class="fa-solid fa-envelope me-2"></i>Contact Us</h1>
    </div>
</header>

<main class="container">
    <div class="ems-card ems-form-wide p-4 p-md-5 ems-animate">
        <div class="row g-4">
            <div class="col-md-4 text-center">
                <div class="ems-stat-icon bg-grad-blue text-white mx-auto mb-2" style="width:52px;height:52px;"><i class="fa-solid fa-envelope"></i></div>
                <h6 class="fw-bold mb-1">Email</h6>
                <p class="text-muted mb-0">anand@codegnan.com</p>
            </div>
            <div class="col-md-4 text-center">
                <div class="ems-stat-icon bg-grad-green text-white mx-auto mb-2" style="width:52px;height:52px;"><i class="fa-solid fa-phone"></i></div>
                <h6 class="fw-bold mb-1">Phone</h6>
                <p class="text-muted mb-0">+91 8977544170</p>
            </div>
            <div class="col-md-4 text-center">
                <div class="ems-stat-icon bg-grad-violet text-white mx-auto mb-2" style="width:52px;height:52px;"><i class="fa-solid fa-location-dot"></i></div>
                <h6 class="fw-bold mb-1">Address</h6>
                <p class="text-muted mb-0">Mogalrajpuram Bus Stand, Codegnan Destination<br>Vijayawada, India</p>
            </div>
        </div>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
