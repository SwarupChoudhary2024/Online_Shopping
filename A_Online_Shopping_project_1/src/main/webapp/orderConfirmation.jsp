<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.*, java.util.*, package_2.CartItem" %>
<%@ page import="Database.DatabaseConnection" %>
<%@ page import="java.sql.*" %>

<%@ include file="Header1.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Confirmation</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css">
    <style>
        .invoice-box {
            max-width: 800px;
            margin: auto;
            padding: 30px;
            border: 1px solid #eee;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.15);
            font-size: 16px;
            line-height: 24px;
            color: #555;
            background: #fff;
        }
        .invoice-header {
            text-align: center;
            margin-bottom: 20px;
        }
        .table th, .table td {
            text-align: center;
        }
        .print-btn {
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="invoice-box mt-5">
        <div class="invoice-header">
            <h2 class="text-success">🎉 Order Placed Successfully! 🎉</h2>
            <p>Thank you for shopping with us. Your order has been placed successfully.</p>
        </div>

        <h4 class="text-center">Your Ordered Products</h4>
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Product Name</th>
                    <th>Price (₹)</th>
                    <th>Quantity</th>
                    <th>Total Price (₹)</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<CartItem> orderedItems = (List<CartItem>) request.getAttribute("orderedItems");
                    double grandTotal = 0;

                    if (orderedItems != null && !orderedItems.isEmpty()) {
                        for (CartItem item : orderedItems) {
                            double total = item.getPrice() * item.getQuantity();
                            grandTotal += total;
                %>
                <tr>
                    <td><%= item.getProductName() %></td>
                    <td>₹<%= String.format("%.2f", item.getPrice()) %></td>
                    <td><%= item.getQuantity() %></td>
                    <td>₹<%= String.format("%.2f", total) %></td>
                </tr>
                <%  }
                    } else { %>
                    <tr><td colspan="4" class="text-center">No items found</td></tr>
                <% } %>
                <tr class="table-info">
                    <td colspan="3" class="text-end fw-bold">Grand Total:</td>
                    <td><strong>₹<%= String.format("%.2f", grandTotal) %></strong></td>
                </tr>
            </tbody>
        </table>

        <div class="mt-4">
            <h4>Order Details</h4>
            <p>Order will be delivered to: <strong><%= request.getParameter("address") %></strong></p>
            <p>Payment Method: <strong><%= request.getParameter("paymentMode") %></strong></p>
        </div>

        <div class="text-center ">
            <button class="btn btn-success print-btn" onclick="window.print()">🖨 Print Invoice</button>
            <a href="userDashboard.jsp" class="btn btn-primary">Continue Shopping</a>
        </div>
    </div>

    <%@ include file="Footer.jsp" %>
</body>
</html>
