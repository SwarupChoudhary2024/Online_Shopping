<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="Database.DatabaseConnection" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession adminSession = request.getSession(false);
    if (adminSession == null || adminSession.getAttribute("email") == null) {
        response.sendRedirect("AdminLogin.jsp?error=Please login first");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Welcome, Admin</h2>
        <p>Email: <%= adminSession.getAttribute("email") %></p>
        <a href="AddProduct.jsp" class="btn btn-success">Add Product</a>
        <a href="adminOrders.jsp" class="btn btn-success">Oders</a>
          <a href="AdminLogoutServlet" class="btn btn-danger">Logout</a>

   
        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success mt-3"><%= request.getParameter("success") %></div>
        <% } %>
        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-danger mt-3"><%= request.getParameter("error") %></div>
        <% } %>

        <h3 class="mt-4">Product List</h3>
        <table class="table table-bordered">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>MRP</th>
                    <th>Price</th>
                    <th>Discount</th>
                    <th>Image</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        Connection conn = DatabaseConnection.getConnection();
                        if (conn == null) {
                            out.println("<tr><td colspan='8' class='text-center text-danger'>Database connection failed!</td></tr>");
                        } else {
                            PreparedStatement stmt = conn.prepareStatement("SELECT * FROM products");
                            ResultSet rs = stmt.executeQuery();

                            while (rs.next()) {
                %>
                <tr>
                    <td><%= rs.getInt("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("category") %></td>
                    <td><%= rs.getDouble("mrp") %></td>
                    <td><%= rs.getDouble("price") %></td>
                    <td><%= rs.getInt("discount") %>%</td>
                    <td><img src="<%= request.getContextPath() %>/<%= rs.getString("image_url") %>" width="50"></td>
                    <td>
                        <a href="EditProduct.jsp?id=<%= rs.getInt("id") %>" class="btn btn-warning btn-sm">Edit</a>
                        <form action="ProductServlet" method="post" style="display:inline;" onsubmit="return confirm('Are you sure you want to delete this product?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id" value="<%= rs.getInt("id") %>">
                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                        </form>
                    </td>
                </tr>
                <%
                            }
                            rs.close();
                            stmt.close();
                            conn.close();
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                        out.println("<tr><td colspan='8' class='text-center text-danger'>Error loading products.</td></tr>");
                    }
                %>
            </tbody>
        </table>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
