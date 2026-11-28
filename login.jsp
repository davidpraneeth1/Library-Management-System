<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "Login"); request.setAttribute("activePage", "login"); %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-guest.jsp" %>
<%@ include file="includes/toast.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-6 ems-animate"><i class="fa-solid fa-right-to-bracket me-2"></i>Welcome Back</h1>
        <p class="lead ems-animate ems-animate-delay-1">Login to access your dashboard.</p>
    </div>
</header>

<main class="container">
    <div class="ems-card ems-auth-card p-4 p-md-5 ems-animate">
        <%-- Form contract unchanged: GET to /login with "email" and "password" --
             the compiled LoginServlet only implements doGet(). --%>
        <form action="login" method="get" class="needs-validation" novalidate>
            <h4 class="text-center ems-section-title mb-4">Sign In</h4>

            <div class="mb-3 position-relative ems-input-group">
                <label for="loginEmail" class="form-label">Email</label>
                <i class="fa-solid fa-envelope ems-input-icon" style="top:62%;"></i>
                <input type="email" id="loginEmail" class="form-control" name="email" placeholder="you@example.com" required />
            </div>

            <div class="mb-3 position-relative ems-input-group">
                <label for="loginPassword" class="form-label">Password</label>
                <i class="fa-solid fa-lock ems-input-icon" style="top:62%;"></i>
                <input type="password" id="loginPassword" class="form-control" name="password" placeholder="&bull;&bull;&bull;&bull;&bull;&bull;&bull;&bull;" required />
            </div>

            <button type="submit" class="btn btn-ems-primary w-100 mt-2"><i class="fa-solid fa-right-to-bracket me-2"></i>Login</button>

            <p class="text-center text-muted mt-4 mb-0">
                New here? <a href="register.jsp">Create an account</a>
            </p>
        </form>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
