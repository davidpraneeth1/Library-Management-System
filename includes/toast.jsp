<%--
  Renders the "status" request attribute (set by LoginServlet,
  SaveEmployee, EditEmployee, DeleteEmployee, SearchEmployee) as a
  Bootstrap toast instead of a raw <h1>. Requires the JSTL core
  taglib to already be declared on the including page:

      <%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
      <%@ include file="includes/toast.jsp" %>
--%>
<c:if test="${not empty status}">
    <div class="toast-container position-fixed top-0 end-0 p-3" style="z-index: 1090;">
        <div class="toast show align-items-center border-0 text-bg-primary" role="alert" aria-live="assertive" aria-atomic="true" data-bs-autohide="true" data-bs-delay="6000">
            <div class="d-flex">
                <div class="toast-body">
                    <i class="fa-solid fa-circle-info me-2"></i>${status}
                </div>
                <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast" aria-label="Close"></button>
            </div>
        </div>
    </div>
</c:if>
