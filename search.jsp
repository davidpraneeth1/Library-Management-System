<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "Search Employee"); request.setAttribute("activePage", "search"); %>
<%@ include file="includes/authGuard.jsp" %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-admin.jsp" %>
<%@ include file="includes/toast.jsp" %>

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

        <main class="col-12 col-lg-10 py-4 px-4 d-flex justify-content-center">
            <div class="ems-card ems-auth-card p-4 p-md-5" style="margin-top: 20px;">
                <h4 class="text-center ems-section-title mb-4"><i class="fa-solid fa-magnifying-glass me-2"></i>Search Employee</h4>
                <%-- Form contract unchanged: GET to /findByEmail with "email" --%>
                <form action="findByEmail" method="get">
                    <div class="mb-3 position-relative ems-input-group">
                        <label for="searchEmail" class="form-label">Email</label>
                        <i class="fa-solid fa-envelope ems-input-icon" style="top:62%;"></i>
                        <input type="email" id="searchEmail" class="form-control" name="email" placeholder="employee@example.com" required />
                    </div>
                    <button type="submit" class="btn btn-ems-primary w-100"><i class="fa-solid fa-magnifying-glass me-2"></i>Search</button>
                </form>
            </div>
        </main>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
