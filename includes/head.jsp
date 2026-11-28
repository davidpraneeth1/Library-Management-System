<%--
  Shared <head>. Include with:
    <% request.setAttribute("pageTitle", "Login"); %>
    <%@ include file="includes/head.jsp" %>
  before writing any page-specific markup.
--%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>${not empty pageTitle ? pageTitle.concat(' | Employee Management System') : 'Employee Management System'}</title>

    <!-- Bootstrap 5 -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
    <!-- EMS shared theme -->
    <link href="<%=request.getContextPath()%>/css/style.css" rel="stylesheet">
</head>
<body>
