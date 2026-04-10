<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Database.DatabaseConnection, java.sql.*, java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order History</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<%@ include file="Header1.jsp" %>

<div class="container mt-5">
    <h2>Order History</h2>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>Product Name</th>
                <th>Quantity</th>
                <th>Total Price</th>
                <th>Address</th>
                <th>Payment Mode</th>
                <th>Order Date</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = DatabaseConnection.getConnection();
                int userId = (Integer) session.getAttribute("userId");
                String query = "SELECT * FROM orders WHERE userId = ? ORDER BY orderDate DESC";
                PreparedStatement ps = con.prepareStatement(query);
                ps.setInt(1, userId);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getInt("productId") %></td>
                <td><%= rs.getInt("quantity") %></td>
                <td>₹<%= rs.getDouble("totalPrice") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("paymentMode") %></td>
                <td><%= rs.getTimestamp("orderDate") %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<%@ include file="Footer.jsp" %>

</body>
</html>
