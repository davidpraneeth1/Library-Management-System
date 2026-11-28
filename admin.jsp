<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setAttribute("pageTitle", "Admin Dashboard"); request.setAttribute("activePage", "dashboard"); %>
<%@ include file="includes/authGuard.jsp" %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-admin.jsp" %>

<div class="container-fluid">
    <div class="row">
        <!-- Sidebar -->
        <nav class="col-12 col-lg-2 ems-sidebar py-4 d-none d-lg-block">
            <ul class="nav flex-column">
                <li class="nav-item"><a class="nav-link active" href="admin.jsp"><i class="fa-solid fa-gauge-high"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="findAll"><i class="fa-solid fa-users"></i> View Employees</a></li>
                <li class="nav-item"><a class="nav-link" href="search.jsp"><i class="fa-solid fa-magnifying-glass"></i> Search Employee</a></li>
                <li class="nav-item"><a class="nav-link" href="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
            </ul>
        </nav>

        <!-- Main content -->
        <main class="col-12 col-lg-10 py-4 px-4">
            <div class="ems-card p-4 mb-4 ems-animate" style="background: linear-gradient(120deg,#fff,#eef4ff);">
                <h3 class="ems-section-title mb-1">Welcome, <%=session.getAttribute("email")%></h3>
                <p class="text-muted mb-0">Here's quick access to everything you can manage today.</p>
            </div>

            <div class="row g-4">
                <div class="col-md-4 ems-animate ems-animate-delay-1">
                    <a href="findAll" class="ems-card d-block p-4 h-100 text-decoration-none">
                        <div class="ems-stat-icon bg-grad-blue text-white mb-3"><i class="fa-solid fa-users"></i></div>
                        <h5 class="ems-section-title">View Employees</h5>
                        <p class="text-muted mb-0">Browse, edit or remove any employee record.</p>
                    </a>
                </div>
                <div class="col-md-4 ems-animate ems-animate-delay-2">
                    <a href="search.jsp" class="ems-card d-block p-4 h-100 text-decoration-none">
                        <div class="ems-stat-icon bg-grad-green text-white mb-3"><i class="fa-solid fa-magnifying-glass"></i></div>
                        <h5 class="ems-section-title">Search Employee</h5>
                        <p class="text-muted mb-0">Find an employee instantly by their email address.</p>
                    </a>
                </div>
                <div class="col-md-4 ems-animate ems-animate-delay-3">
                    <a href="register.jsp" class="ems-card d-block p-4 h-100 text-decoration-none">
                        <div class="ems-stat-icon bg-grad-violet text-white mb-3"><i class="fa-solid fa-user-plus"></i></div>
                        <h5 class="ems-section-title">Register Employee</h5>
                        <p class="text-muted mb-0">Add a new employee to the system.</p>
                    </a>
                </div>
            </div>
        </main>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
