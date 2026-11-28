<%--
  Shared closing include: <%@ include file="includes/footer.jsp" %>
  Loads the footer bar + Bootstrap JS + shared scripts.js.
  Follow with your own <script> block (if any) that calls the
  shared helper functions, THEN include includes/end.jsp to close
  </body></html>.
--%>
    <footer class="ems-footer text-center mt-5">
        <div class="container">
            <hr class="ems-divider mb-3">
            &copy; <%=java.time.Year.now()%> Employee Management System. All rights reserved.
        </div>
    </footer>

    <!-- Bootstrap 5 JS bundle (includes Popper) -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/js/bootstrap.bundle.min.js"></script>
    <script src="<%=request.getContextPath()%>/js/scripts.js"></script>
