<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "Employee Details"); request.setAttribute("activePage", "search"); %>
<%@ include file="includes/authGuard.jsp" %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-admin.jsp" %>

<div class="container-fluid">
    <div class="row">
        <nav class="col-12 col-lg-2 ems-sidebar py-4 d-none d-lg-block">
            <ul class="nav flex-column">
                <li class="nav-item"><a class="nav-link" href="admin.jsp"><i class="fa-solid fa-gauge-high"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="findAll"><i class="fa-solid fa-users"></i> View Employees</a></li>
                <li class="nav-item"><a class="nav-link active" href="search.jsp"><i class="fa-solid fa-magnifying-glass"></i> Search Employee</a></li>
                <li class="nav-item"><a class="nav-link" href="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
            </ul>
        </nav>

        <main class="col-12 col-lg-10 py-4 px-4">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h3 class="ems-section-title mb-0"><i class="fa-solid fa-id-card me-2"></i>Employee Details</h3>
                <a href="search.jsp" class="btn btn-sm btn-outline-secondary"><i class="fa-solid fa-arrow-left me-1"></i>New Search</a>
            </div>

            <c:choose>
                <c:when test="${not empty employee}">
                    <div class="ems-card p-4 p-md-5 ems-animate" style="max-width: 640px;">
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
                    <div class="ems-card p-4 text-center text-muted">No employee data to display.</div>
                </c:otherwise>
            </c:choose>
        </main>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
