<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="jakarta.servlet.http.*, java.util.*, Database.DatabaseConnection, java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<%@ include file="Header1.jsp" %>

<div class="container mt-5">
    <h2>Your Order History</h2>

    <% 
        HttpSession sessionUser = request.getSession(false);
        if (sessionUser == null || sessionUser.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp?error=Please login to view order history");
            return;
        }

        int userId = (Integer) sessionUser.getAttribute("userId");
        Connection con = DatabaseConnection.getConnection();
        String query = "SELECT o.orderId, p.productName, o.quantity, o.totalPrice, o.orderDate, o.paymentMode FROM orders o JOIN products p ON o.productId = p.productId WHERE o.userId = ? ORDER BY o.orderDate DESC";
        PreparedStatement ps = con.prepareStatement(query);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
    %>

    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>Product</th>
                <th>Quantity</th>
                <th>Total Price</th>
                <th>Order Date</th>
                <th>Payment Mode</th>
            </tr>
        </thead>
        <tbody>
            <% while (rs.next()) { %>
            <tr>
                <td><%= rs.getInt("orderId") %></td>
                <td><%= rs.getString("productName") %></td>
                <td><%= rs.getInt("quantity") %></td>
                <td>₹<%= rs.getDouble("totalPrice") %></td>
                <td><%= rs.getTimestamp("orderDate") %></td>
                <td><%= rs.getString("paymentMode") %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<%@ include file="Footer.jsp" %>

</body>
</html>
