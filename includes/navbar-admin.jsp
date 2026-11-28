<%-- Admin navbar. Set request attribute "activePage" before including. --%>
<nav class="navbar navbar-expand-lg navbar-dark ems-navbar sticky-top">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="admin.jsp"><i class="fa-solid fa-building-user me-2"></i>EMS <span class="badge bg-light text-dark ms-1">Admin</span></a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#emsAdminNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="emsAdminNav">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link ${activePage == 'dashboard' ? 'active' : ''}" href="admin.jsp"><i class="fa-solid fa-gauge-high me-1"></i>Dashboard</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'viewAll' ? 'active' : ''}" href="findAll"><i class="fa-solid fa-users me-1"></i>View Employees</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'search' ? 'active' : ''}" href="search.jsp"><i class="fa-solid fa-magnifying-glass me-1"></i>Search Employee</a></li>
                <li class="nav-item"><a class="nav-link logout-link" href="logout"><i class="fa-solid fa-right-from-bracket me-1"></i>Logout</a></li>
            </ul>
        </div>
    </div>
</nav>
