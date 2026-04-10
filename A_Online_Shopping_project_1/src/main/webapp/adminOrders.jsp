<%@ page import="java.sql.*, Database.DatabaseConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Manage Orders</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>



<div class="container mt-5">
    <h2 class="mb-4">All Orders</h2>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr>
                <th>Order ID</th>
                <th>User ID</th>
                <th>Product ID</th>
                <th>Quantity</th>
                <th>Total Price (₹)</th>
                <th>Address</th>
                <th>Payment Mode</th>
                <th>Status</th>
                <th>Order Date</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection con = DatabaseConnection.getConnection();
                String sql = "SELECT * FROM orders ORDER BY order_date DESC";
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery();

                while (rs.next()) {
            %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getInt("user_id") %></td>
                <td><%= rs.getInt("product_id") %></td>
                <td><%= rs.getInt("quantity") %></td>
                <td>₹<%= rs.getDouble("total_price") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("payment_method") %></td>
                <td><%= rs.getString("order_status") %></td>
                <td><%= rs.getTimestamp("order_date") %></td>
                <td>
                    <form action="UpdateOrderServlet" method="post">
                        <input type="hidden" name="orderId" value="<%= rs.getInt("id") %>">
                        <select name="newStatus" class="form-select">
                            <option value="Pending" <% if(rs.getString("order_status").equals("Pending")) out.print("selected"); %>>Pending</option>
                            <option value="Shipped" <% if(rs.getString("order_status").equals("Shipped")) out.print("selected"); %>>Shipped</option>
                            <option value="Delivered" <% if(rs.getString("order_status").equals("Delivered")) out.print("selected"); %>>Delivered</option>
                            <option value="Cancelled" <% if(rs.getString("order_status").equals("Cancelled")) out.print("selected"); %>>Cancelled</option>
                        </select>
                        <button type="submit" class="btn btn-primary btn-sm mt-2">Update</button>
                    </form>
                </td>
            </tr>
            <% } rs.close(); ps.close(); con.close(); %>
        </tbody>
    </table>
</div>



</body>
</html>
