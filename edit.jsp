<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "Edit Employee"); request.setAttribute("activePage", "viewAll"); %>
<%@ include file="includes/authGuard.jsp" %>
<%@ include file="includes/head.jsp" %>
<%@ include file="includes/navbar-admin.jsp" %>
<%@ include file="includes/toast.jsp" %>

<div class="container-fluid">
    <div class="row">
        <nav class="col-12 col-lg-2 ems-sidebar py-4 d-none d-lg-block">
            <ul class="nav flex-column">
                <li class="nav-item"><a class="nav-link" href="admin.jsp"><i class="fa-solid fa-gauge-high"></i> Dashboard</a></li>
                <li class="nav-item"><a class="nav-link active" href="findAll"><i class="fa-solid fa-users"></i> View Employees</a></li>
                <li class="nav-item"><a class="nav-link" href="search.jsp"><i class="fa-solid fa-magnifying-glass"></i> Search Employee</a></li>
                <li class="nav-item"><a class="nav-link" href="logout"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
            </ul>
        </nav>

        <main class="col-12 col-lg-10 py-4 px-4 d-flex justify-content-center">
            <div class="ems-card ems-form-wide p-4 p-md-5" style="margin-top:20px;">
                <h4 class="ems-section-title mb-4 text-center"><i class="fa-solid fa-pen me-2"></i>Edit Employee</h4>

                <%-- Form contract unchanged: GET to /edituser with the same field
                     names the compiled EditEmployee servlet (doGet only) expects.
                     Values are pre-filled from the query string using the EL
                     "param" implicit object - no scriptlets needed. --%>
                <form action="edituser" method="get" class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label">Id</label>
                        <input type="text" class="form-control" name="id" value="${param.id}" readonly required />
                    </div>
                    <div class="col-md-8">
                        <label class="form-label">Name</label>
                        <input type="text" class="form-control" name="name" value="${param.name}" required />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Email</label>
                        <input type="email" class="form-control" name="email" value="${param.email}" required />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Age</label>
                        <input type="number" min="18" max="100" class="form-control" name="age" value="${param.age}" required />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label d-block">Gender</label>
                        <div class="d-flex gap-3 pt-1">
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="gender" id="editGenderMale" value="male" ${param.gender == 'male' ? 'checked' : ''} required>
                                <label class="form-check-label" for="editGenderMale">Male</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="gender" id="editGenderFemale" value="female" ${param.gender == 'female' ? 'checked' : ''} required>
                                <label class="form-check-label" for="editGenderFemale">Female</label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="gender" id="editGenderOthers" value="others" ${param.gender == 'others' ? 'checked' : ''} required>
                                <label class="form-check-label" for="editGenderOthers">Others</label>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Mobile</label>
                        <input type="text" class="form-control" name="mobile" value="${param.mobile}" pattern="[0-9]{10}" title="10-digit mobile number" required />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Department</label>
                        <input type="text" class="form-control" name="department" value="${param.department}" required />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Address</label>
                        <textarea class="form-control" name="address" rows="1" required>${param.address}</textarea>
                    </div>

                    <div class="col-12 mt-3">
                        <button type="submit" class="btn btn-ems-primary w-100"><i class="fa-solid fa-floppy-disk me-2"></i>Update</button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
<%@ include file="includes/end.jsp" %>
