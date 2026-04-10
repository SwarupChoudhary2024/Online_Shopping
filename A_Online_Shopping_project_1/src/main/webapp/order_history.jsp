<%@ page import="java.util.List" %>
<%@ page import="package_2.Order" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<html>
<head>
    <title>Order History</title>
    <style>
    body {
    font-family: Arial, sans-serif;
    background-color: #f8f9fa;
    margin: 0;
    padding: 20px;
    text-align: center;
}

h2 {
    color: #007bff;
}

a {
    display: inline-block;
    padding: 10px 20px;
    margin: 10px 0;
    text-decoration: none;
    color: #fff;
    background-color: #28a745;
    border-radius: 5px;
}

a:hover {
    background-color: #218838;
}

table {
    width: 80%;
    margin: 20px auto;
    border-collapse: collapse;
    background: #fff;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    border-radius: 8px;
    overflow: hidden;
}

table, th, td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: center;
}

th {
    background-color: #007bff;
    color: white;
}

td {
    background-color: #f9f9f9;
}

tr:nth-child(even) td {
    background-color: #f1f1f1;
}
    
    </style>
</head>
<body>
    <h2>Your Order History</h2>
    <table border="1">
        <tr>
            <th>Order ID</th>
            <th>Product ID</th>
            <th>Quantity</th>
            <th>Total Price</th>
            <th>Address</th>
            <th>Payment Method</th>
            <th>Status</th>
            <th>Order Date</th>
        </tr>

        <%
            List<Order> orderList = (List<Order>) request.getAttribute("orderList");
            if (orderList != null && !orderList.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
                for (Order order : orderList) {
        %>
        <tr>
            <td><%= order.getId() %></td>
            <td><%= order.getProductId() %></td>
            <td><%= order.getQuantity() %></td>
            <td>$<%= order.getTotalPrice() %></td>
            <td><%= order.getAddress() %></td>
            <td><%= order.getPaymentMethod() %></td>
            <td><%= order.getOrderStatus() %></td>
            <td><%= sdf.format(order.getOrderDate()) %></td>
        </tr>
        <%  }
            } else { %>
        <tr>
            <td colspan="8">No orders found.</td>
        </tr>
        <% } %>
    </table>
</body>
</html>
