<%@include file="Header.jsp"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Login</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center">User Login</h2>
    <form action="UserLoginServlet" method="post" class="w-50 mx-auto">
        <div class="mb-3">
            <input type="email" name="useremail" class="form-control" placeholder="Enter Useremail" required>
        </div>
        <div class="mb-3">
            <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
        </div>
        <button type="submit" class="btn btn-primary w-100">Login</button>
       
    </form>
    <div class="text-center">
     <h4><a href="UserSignUp.jsp">SignUp</a></h4>
    </div>
    <%
        String errorMessage = request.getParameter("error");
        if (errorMessage != null) {
            out.println("<p class='text-danger text-center mt-3'>" + errorMessage + "</p>");
        }
    %>
</div>
<%@include file="Footer.jsp"%>
</body>
</html>
