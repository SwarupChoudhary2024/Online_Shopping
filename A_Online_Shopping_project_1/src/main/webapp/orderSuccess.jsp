<%@ page import="java.util.List, package_2.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            text-align: center;
            background-color: #f4f4f4;
            padding: 20px;
        }
        h2 {
            color: #2c3e50;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
            background: white;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        }
        th, td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }
        th {
            background-color: #3498db;
            color: white;
        }
        button {
            background-color: #27ae60;
            color: white;
            padding: 10px 15px;
            border: none;
            cursor: pointer;
            font-size: 16px;
            margin: 10px;
            border-radius: 5px;
        }
        button:hover {
            background-color: #219150;
        }
        #emailPopup {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background-color: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
            text-align: center;
        }
        input[type=email] {
            padding: 10px;
            width: 80%;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
    </style>
    <script>
        function openEmailPopup() {
            document.getElementById("emailPopup").style.display = "block";
        }
        function closeEmailPopup() {
            document.getElementById("emailPopup").style.display = "none";
        }
        function sendEmail() {
            var email = document.getElementById("userEmail").value;
            if (email.trim() === "") {
                alert("Please enter a valid email address.");
                return;
            }
            var xhr = new XMLHttpRequest();
            xhr.open("POST", "SendEmailServlet", true);
            xhr.setRequestHeader("Content-Type", "application/x-www-form-urlencoded");
            xhr.onreadystatechange = function () {
                if (xhr.readyState === 4 && xhr.status === 200) {
                    alert(xhr.responseText);
                    closeEmailPopup();
                }
            };
            var orderDetails = document.getElementById("orderDetails").innerHTML;
            xhr.send("email=" + encodeURIComponent(email) + "&orderDetails=" + encodeURIComponent(orderDetails));
        }
    </script>
</head>
<body>

<h2>Order Placed Successfully!</h2>
<button onclick="openEmailPopup()">Send Receipt via Email</button>

<div id="emailPopup">
    <h3>Enter Email for Receipt</h3>
    <input type="email" id="userEmail" placeholder="Enter your email">
    <br>
    <button onclick="sendEmail()">Send</button>
    <button onclick="closeEmailPopup()">Close</button>
</div>

<%
    List<CartItem> orderedItems = (List<CartItem>) session.getAttribute("orderedItems");
    Double totalAmount = (Double) session.getAttribute("totalAmount");

    if (orderedItems == null || totalAmount == null) {
%>
    <p style="color: red;">Order details are not available.</p>
<%
    } else {
%>
    <h2>Order Summary</h2>
    <div id="orderDetails">
        <table>
            <tr><th>Product</th><th>Quantity</th><th>Price</th><th>Total</th></tr>
            <% for (CartItem item : orderedItems) { %>
                <tr>
                    <td><%= item.getProductName() %></td>
                    <td><%= item.getQuantity() %></td>
                    <td>₹<%= item.getPrice() %></td>
                    <td>₹<%= item.getPrice() * item.getQuantity() %></td>
                </tr>
            <% } %>
        </table>
        <h3>Total Amount: ₹<%= totalAmount %></h3>
    </div>
<% } %>

</body>
</html>