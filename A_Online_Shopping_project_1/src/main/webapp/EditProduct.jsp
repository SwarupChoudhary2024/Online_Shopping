<%@ page import="java.sql.*" %>
<%@ page import="Database.DatabaseConnection" %>

<%
    int productId = Integer.parseInt(request.getParameter("id"));
    String name = "", category = "";
    double mrp = 0, price = 0;
    int discount = 0;
    String imageUrl = "";

    try (Connection conn = DatabaseConnection.getConnection()) {
        PreparedStatement stmt = conn.prepareStatement("SELECT * FROM products WHERE id=?");
        stmt.setInt(1, productId);
        ResultSet rs = stmt.executeQuery();

        if (rs.next()) {
            name = rs.getString("name");
            category = rs.getString("category");
            mrp = rs.getDouble("mrp");
            price = rs.getDouble("price");
            discount = rs.getInt("discount");
            imageUrl = rs.getString("image_url");
        }
        rs.close();
        stmt.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <h2>Edit Product</h2>
        <form action="ProductServlet" method="post" enctype="multipart/form-data">
            <input type="hidden" name="id" value="<%= productId %>">
            
            <label>Product Name</label>
            <input type="text" name="name" class="form-control" value="<%= name %>" required><br>

            <label>Category</label>
            <input type="text" name="category" class="form-control" value="<%= category %>" required><br>

            <label>MRP</label>
            <input type="number" name="mrp" class="form-control" value="<%= mrp %>" required><br>

            <label>Price</label>
            <input type="number" name="price" class="form-control" value="<%= price %>" required><br>

            <label>Discount (%)</label>
            <input type="number" name="discount" class="form-control" value="<%= discount %>" required><br>

            <label>Current Image:</label><br>
            <img src="<%= request.getContextPath() + "/" + imageUrl %>" width="100"><br><br>

            <label>Upload New Image (optional)</label>
            <input type="file" name="imageFile" class="form-control"><br>

            <button type="submit" name="action" value="edit" class="btn btn-primary">Update Product</button>
            <a href="AdminDashboard.jsp" class="btn btn-secondary">Cancel</a>
        </form>
    </div>
</body>
</html>
