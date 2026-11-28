<%--
  Shared login guard. Behaviour is unchanged from the original
  per-page scriptlet: redirect to login.jsp when there is no
  "email" value in the session. Include this as the FIRST line
  inside <body> on every protected page:

      <%@ include file="includes/authGuard.jsp" %>
--%>
<%
    String emsLoggedInEmail = (String) session.getAttribute("email");
    if (emsLoggedInEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
