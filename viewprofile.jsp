<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "My Profile"); request.setAttribute("activePage", "profile"); %>
<%@ include file="includes/authGuard.jsp" %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-employee.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-6 ems-animate"><i class="fa-solid fa-id-card me-2"></i>My Profile</h1>
    </div>
</header>

<main class="container">
    <c:choose>
        <c:when test="${not empty employee}">
            <div class="ems-card ems-form-wide p-4 p-md-5 ems-animate">
                <dl class="row mb-0">
                    <dt class="col-sm-4 text-muted">Email</dt><dd class="col-sm-8">${employee.email}</dd>
                    <dt class="col-sm-4 text-muted">Name</dt><dd class="col-sm-8">${employee.name}</dd>
                    <dt class="col-sm-4 text-muted">Age</dt><dd class="col-sm-8">${employee.age}</dd>
                    <dt class="col-sm-4 text-muted">Gender</dt><dd class="col-sm-8 text-capitalize">${employee.gender}</dd>
                    <dt class="col-sm-4 text-muted">Mobile</dt><dd class="col-sm-8">${employee.mobile}</dd>
                    <dt class="col-sm-4 text-muted">Department</dt><dd class="col-sm-8">${employee.department}</dd>
                    <dt class="col-sm-4 text-muted">Address</dt><dd class="col-sm-8">${employee.address}</dd>
                </dl>
            </div>
        </c:when>
        <c:otherwise>
            <div class="ems-card ems-form-wide p-4 text-center text-muted">No profile data to display.</div>
        </c:otherwise>
    </c:choose>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
