<%-- Guest navbar. Set request attribute "activePage" (e.g. "login") before including. --%>
<nav class="navbar navbar-expand-lg navbar-dark ems-navbar sticky-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-building-user me-2"></i>EMS</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#emsGuestNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="emsGuestNav">
            <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                <li class="nav-item"><a class="nav-link ${activePage == 'home' ? 'active' : ''}" href="index.jsp"><i class="fa-solid fa-house me-1"></i>Home</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'register' ? 'active' : ''}" href="register.jsp"><i class="fa-solid fa-user-plus me-1"></i>Registration</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'login' ? 'active' : ''}" href="login.jsp"><i class="fa-solid fa-right-to-bracket me-1"></i>Login</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'about' ? 'active' : ''}" href="aboutus.jsp"><i class="fa-solid fa-circle-info me-1"></i>About Us</a></li>
                <li class="nav-item"><a class="nav-link ${activePage == 'contact' ? 'active' : ''}" href="contactus.jsp"><i class="fa-solid fa-envelope me-1"></i>Contact Us</a></li>
            </ul>
        </div>
    </div>
</nav>
