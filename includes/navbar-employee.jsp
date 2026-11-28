<%-- Employee navbar. Set request attribute "activePage" before including. --%>
<nav class="navbar navbar-expand-lg navbar-dark ems-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand" href="employee.jsp"><i class="fa-solid fa-building-user me-2"></i>EMS</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#emsEmpNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="emsEmpNav">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link ${activePage == 'dashboard' ? 'active' : ''}" href="employee.jsp"><i class="fa-solid fa-gauge-high me-1"></i>Dashboard</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'profile' ? 'active' : ''}" href="viewprofile"><i class="fa-solid fa-id-card me-1"></i>View Profile</a></li>
                <li class="nav-item"><a class="nav-link logout-link" href="logout"><i class="fa-solid fa-right-from-bracket me-1"></i>Logout</a></li>
            </ul>
        </div>
    </div>
</nav>
