<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "Register"); request.setAttribute("activePage", "register"); %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-guest.jsp" %>
<%@ include file="includes/toast.jsp" %>

<header class="ems-hero text-center">
    <div class="container">
        <h1 class="display-6 ems-animate"><i class="fa-solid fa-user-plus me-2"></i>Create Your Account</h1>
        <p class="lead ems-animate ems-animate-delay-1">Join the Employee Management System in a minute.</p>
    </div>
</header>

<main class="container">
    <div class="ems-card ems-form-wide p-4 p-md-5 ems-animate">
        <%-- Form contract unchanged: GET to /save with the same field names the
             compiled SaveEmployee servlet (doGet only) already expects. --%>
        <form action="save" method="get" class="row g-3">
            <div class="col-md-6">
                <label for="regName" class="form-label">Name</label>
                <input type="text" id="regName" class="form-control" name="name" required />
            </div>
            <div class="col-md-6">
                <label for="regEmail" class="form-label">Email</label>
                <input type="email" id="regEmail" class="form-control" name="email" required />
            </div>

            <div class="col-md-6">
                <label for="regPassword" class="form-label">Password</label>
                <input type="password" id="regPassword" class="form-control" name="password" required />
            </div>
            <div class="col-md-6">
                <label for="regAge" class="form-label">Age</label>
                <input type="number" id="regAge" min="18" max="100" class="form-control" name="age" required />
            </div>

            <div class="col-md-6">
                <label class="form-label d-block">Gender</label>
                <div class="d-flex gap-3 pt-1">
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="gender" id="genderMale" value="male" required>
                        <label class="form-check-label" for="genderMale">Male</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="gender" id="genderFemale" value="female" required>
                        <label class="form-check-label" for="genderFemale">Female</label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="gender" id="genderOthers" value="others" required>
                        <label class="form-check-label" for="genderOthers">Others</label>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <label for="regMobile" class="form-label">Mobile</label>
                <input type="text" id="regMobile" class="form-control" name="mobile" pattern="[0-9]{10}" title="10-digit mobile number" required />
            </div>

            <div class="col-md-6">
                <label for="regDept" class="form-label">Department</label>
                <input type="text" id="regDept" class="form-control" name="department" required />
            </div>
            <div class="col-md-6">
                <label for="regAddress" class="form-label">Address</label>
                <textarea id="regAddress" class="form-control" name="address" rows="1" required></textarea>
            </div>

            <div class="col-12 mt-4">
                <button type="submit" class="btn btn-ems-primary w-100"><i class="fa-solid fa-user-plus me-2"></i>Register</button>
            </div>

            <p class="text-center text-muted mt-3 mb-0">
                Already registered? <a href="login.jsp">Login here</a>
            </p>
        </form>
    </div>
</main>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
