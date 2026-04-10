<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Product</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<style>
    body {
        background-color: #f8f9fa;
    }
    .container {
        max-width: 600px;
        margin-top: 50px;
        padding: 20px;
        background: #fff;
        border-radius: 10px;
        box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
    }
    button {
        width: 100%;
    }
</style>
</head>
<body>

<div class="container">
    <h3 class="text-center mb-4">Add Product</h3>
    <form action="ProductServlet" method="post" enctype="multipart/form-data">
        
        <div class="mb-3">
            <label class="form-label">Product Name</label>
            <input type="text" name="name" class="form-control" placeholder="Enter product name" required>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Product Type</label>
            <input type="text" name="type" class="form-control" placeholder="Enter product type" required>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Category</label>
            <select id="category" name="category" class="form-select" required>
                <option value="men">Men</option>
                <option value="women">Women</option>
                <option value="sport">Sport</option>
                <option value="electronic">Electronic</option>
                <option value="other">Other</option>
            </select>
        </div>
        
        <div class="mb-3">
            <label class="form-label">MRP</label>
            <input type="number" name="mrp" class="form-control" placeholder="Enter MRP" required>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Price</label>
            <input type="number" name="price" class="form-control" placeholder="Enter price" required>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Discount (%)</label>
            <input type="number" name="discount" class="form-control" placeholder="Enter discount" required>
        </div>
        
        <div class="mb-3">
            <label class="form-label">Upload Image</label>
            <input type="file" name="imageFile" class="form-control" id="imageUpload" accept="image/*" required>
        </div>
        
        <button type="submit" class="btn btn-success">Add Product</button>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>

</body>
</html>
