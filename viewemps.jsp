<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<% request.setAttribute("pageTitle", "All Employees"); request.setAttribute("activePage", "viewAll"); %>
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

        <main class="col-12 col-lg-10 py-4 px-4">
            <div class="d-flex flex-wrap justify-content-between align-items-center mb-3 gap-2">
                <h3 class="ems-section-title mb-0"><i class="fa-solid fa-users me-2"></i>All Employees</h3>
                <div class="position-relative" style="max-width: 320px; width: 100%;">
                    <i class="fa-solid fa-magnifying-glass ems-input-icon"></i>
                    <input type="text" id="empSearch" class="form-control ems-input-group" style="padding-left:2.4rem;" placeholder="Live search any field...">
                </div>
            </div>

            <div class="ems-card ems-table-card ems-animate">
                <div class="table-responsive">
                    <table class="table table-ems mb-0" id="empTable">
                        <thead>
                            <tr>
                                <th>Id</th>
                                <th>Email</th>
                                <th>Name</th>
                                <th>Age</th>
                                <th>Gender</th>
                                <th>Mobile</th>
                                <th>Department</th>
                                <th>Address</th>
                                <th class="text-center">Edit</th>
                                <th class="text-center">Delete</th>
                            </tr>
                        </thead>
                        <tbody id="empTableBody">
                            <c:forEach items="${empList}" var="employee">
                                <tr>
                                    <td><span class="ems-badge-id">#${employee.id}</span></td>
                                    <td>${employee.email}</td>
                                    <td>${employee.name}</td>
                                    <td>${employee.age}</td>
                                    <td class="text-capitalize">${employee.gender}</td>
                                    <td>${employee.mobile}</td>
                                    <td>${employee.department}</td>
                                    <td>${employee.address}</td>
                                    <td class="text-center">
                                        <a class="btn btn-sm btn-outline-primary"
                                           href="edit.jsp?id=${employee.id}&email=${employee.email}&name=${employee.name}&age=${employee.age}&gender=${employee.gender}&mobile=${employee.mobile}&department=${employee.department}&address=${employee.address}"
                                           title="Edit"><i class="fa-solid fa-pen"></i></a>
                                    </td>
                                    <td class="text-center">
                                        <a class="btn btn-sm btn-outline-danger ems-delete-trigger"
                                           href="delete?id=${employee.id}"
                                           data-emp-name="${employee.name}"
                                           title="Delete"><i class="fa-solid fa-trash"></i></a>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty empList}">
                                <tr><td colspan="10" class="text-center text-muted py-4">No employees found.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                <div class="p-3">
                    <ul class="pagination justify-content-center mb-0" id="empPagination"></ul>
                </div>
            </div>
        </main>
    </div>
</div>

<!-- Delete confirmation modal -->
<div class="modal fade" id="deleteConfirmModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius: var(--ems-radius);">
            <div class="modal-header border-0">
                <h5 class="modal-title"><i class="fa-solid fa-triangle-exclamation text-danger me-2"></i>Confirm Delete</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
                Are you sure you want to delete <strong id="deleteConfirmName"></strong>? This cannot be undone.
            </div>
            <div class="modal-footer border-0">
                <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                <a href="#" id="deleteConfirmBtn" class="btn btn-danger"><i class="fa-solid fa-trash me-1"></i>Delete</a>
            </div>
        </div>
    </div>
</div>

<%@ include file="includes/footer.jsp" %>
<script>
    emsInitLiveSearch('empSearch', 'empTableBody');
    emsInitPagination('empTableBody', 'empPagination');
</script>
<%@ include file="includes/end.jsp" %>
