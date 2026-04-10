<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="jakarta.servlet.http.*, java.util.*, package_2.CartItem" %>
<%@ page import="Database.DatabaseConnection" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Shopping Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<%@ include file="Header1.jsp" %>

<div class="container mt-5">
    <h2 class="mb-4">Your Shopping Cart</h2>

    <% 
        HttpSession sessionUser = request.getSession(false);
        List<CartItem> cart = (sessionUser != null) ? (List<CartItem>) sessionUser.getAttribute("cart") : null;
    %>

    <% if (cart == null || cart.isEmpty()) { %>
        <div class="alert alert-warning text-center">Your cart is empty!</div>
        <div class="text-center">
            <a href="userDashboard.jsp" class="btn btn-primary">Continue Shopping</a>
        </div>
    <% } else { %>
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>Product Name</th>
                    <th>Price (₹)</th>
                    <th>Quantity</th>
                    <th>Total (₹)</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% 
                    double grandTotal = 0;
                    for (CartItem item : cart) {
                        double total = item.getPrice() * item.getQuantity();
                        grandTotal += total;
                %>
                <tr>
                    <td><%= item.getProductName() %></td>
                    <td><%= item.getPrice() %></td>
                    <td><%= item.getQuantity() %></td>
                    <td><%= total %></td>
                    <td>
                        <a href="RemoveFromCartServlet?productId=<%= item.getProductId() %>" class="btn btn-danger btn-sm">Remove</a>
                    </td>
                </tr>
                <% } %>
                <tr class="table-info">
                    <td colspan="3" class="text-end fw-bold">Grand Total:</td>
                    <td><strong>₹<%= grandTotal %></strong></td>
                    <td></td>
                </tr>
            </tbody>
        </table>

        <div class="d-flex justify-content-between">
            <a href="userDashboard.jsp" class="btn btn-secondary">Continue Shopping</a>
        </div>

        <!-- Checkout Form -->
        <form action="CheckoutServlet" method="post" onsubmit="return validateForm()">
            <div class="mb-3">
                <label for="address" class="form-label">Enter Your Address:</label>
                <textarea class="form-control" id="address" name="address" required></textarea>
            </div>

            <div class="mb-3">
                <label class="form-label">Select Payment Mode:</label>
                <select class="form-control" name="paymentMode" id="paymentMode" required onchange="togglePaymentDetails()">
                    <option value="COD">Cash on Delivery</option>
                    <option value="Card">Card Payment</option>
                </select>
            </div>

            <!-- Card Payment Fields -->
            <div id="paymentDetails" style="display: none;">
                <h5>Card Payment Details</h5>
                <div class="mb-3">
                    <label for="cardNumber" class="form-label">Card Number:</label>
                    <input type="text" class="form-control" id="cardNumber" name="cardNumber" 
                        pattern="\d{16}" maxlength="16"
                        placeholder="Enter 16-digit card number">
                </div>

                <div class="mb-3">
                    <label for="expiryDate" class="form-label">Expiry Date:</label>
                    <input type="month" class="form-control" id="expiryDate" name="expiryDate">
                </div>

                <div class="mb-3">
                    <label for="cvv" class="form-label">CVV:</label>
                    <input type="password" class="form-control" id="cvv" name="cvv" pattern="\d{3}" placeholder="Enter 3-digit CVV">
                </div>
            </div>

            <button type="submit" class="btn btn-success">Confirm Order</button>
        </form>
    <% } %>
</div>

<%@ include file="Footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

<!-- JavaScript to Show/Hide Payment Details -->
<script>
function togglePaymentDetails() {
    var paymentMode = document.getElementById("paymentMode").value;
    var paymentDetails = document.getElementById("paymentDetails");

    var cardNumber = document.getElementById("cardNumber");
    var expiryDate = document.getElementById("expiryDate");
    var cvv = document.getElementById("cvv");

    if (paymentMode === "Card") {
        paymentDetails.style.display = "block";
        cardNumber.setAttribute("required", "true");
        expiryDate.setAttribute("required", "true");
        cvv.setAttribute("required", "true");
    } else {
        paymentDetails.style.display = "none";
        cardNumber.removeAttribute("required");
        expiryDate.removeAttribute("required");
        cvv.removeAttribute("required");
        cardNumber.value = "";
        expiryDate.value = "";
        cvv.value = "";
    }
}

function validateForm() {
    var paymentMode = document.getElementById("paymentMode").value;
    
    if (paymentMode === "COD") {
        document.getElementById("cardNumber").value = "";
        document.getElementById("expiryDate").value = "";
        document.getElementById("cvv").value = "";
    }
    return true;
}
</script>

</body>
</html>
