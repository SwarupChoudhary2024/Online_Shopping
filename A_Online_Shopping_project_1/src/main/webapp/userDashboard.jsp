<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="Database.DatabaseConnection" %>
<%@ page import="java.sql.*" %>

<%
    HttpSession sessionUser = request.getSession(false);
    if (sessionUser == null || sessionUser.getAttribute("useremail") == null) {
        response.sendRedirect("UserLogin.jsp?error=Please login first");
        return;
    }
%>

<%@ include file="Header1.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<style>
.imgshow{
width:250px;
height:250px;
}
.Carousel_inside {
 background-color: rgba(0, 0, 0, 0.6);
}
.Carousel_inside1 {
  background-color: rgba(255, 255, 255, 0.6);
  color: red;
}
</style>

<body>


<div class="container-fluid">
<div id="carouselExampleCaptions" class="carousel slide" data-bs-ride="false">
  <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="2" aria-label="Slide 3"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="3" aria-label="Slide 4"></button>
    <button type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide-to="4" aria-label="Slide 5"></button>
  </div>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="<%=request.getContextPath()%>/images/1.jpg" class="d-block w-100 img-fluid" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
      <h5 class="Carousel_inside1 p-2">Save Up to 50% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">MEN COLLECTION</p>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/2copy.jpg" class="d-block w-100 img-fluid" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
            <h5 class="Carousel_inside1 p-2">Save Up to 70% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">WRIST WATCH COLLECTION</p>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/3.jpg" class="d-block w-100 img-fluid" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
          <h5 class="Carousel_inside1 p-2">Save Up to 75% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">JEANS COLLECTION</p>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/4.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
      <h5 class="Carousel_inside1 p-2">Save Up to 65% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">EXCLUSIVE SHOES</p>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/5.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
          <h5 class="Carousel_inside1 p-2">Save Up to 60% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">BEST COLLECTION</p>
      </div>
    </div>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleCaptions" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>
</div>



    <div class="container mt-5 text-center">
        <h2>Welcome, <%= sessionUser.getAttribute("username") %>!</h2>
     <a href="UserOrderHistoryServlet">View Order History</a>
    </div>

    <div class="container mt-4">
        <ul class="nav nav-tabs" id="categoryTabs">
            <li class="nav-item"><a class="nav-link active" data-bs-toggle="tab" href="#all">All</a></li>
            <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#men">Men</a></li>
            <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#women">Women</a></li>
            <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#sport">Sports</a></li>
            <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#electronic">Electronics</a></li>
            <li class="nav-item"><a class="nav-link" data-bs-toggle="tab" href="#other">Other</a></li>
        </ul>

   <div class="tab-content mt-4">
    <div class="row" id="productContainer">
        <%
            try {
                Connection conn = DatabaseConnection.getConnection();
                if (conn != null) {
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM products");

                    while (rs.next()) {
        %>
        <div class="col-12 col-md-6 col-lg-3 mb-4 product-item" data-category="<%= rs.getString("category").toLowerCase() %>">
            <div class="card p-3">
                <h2 class="text-center"><%= rs.getString("name") %></h2>
                <img src="<%= request.getContextPath() %>/<%= rs.getString("image_url") %>" class="imgshow mx-auto border" alt="Product Image">
                <div class="card-body">
                    <h5 class="card-title"><%= rs.getString("type") %></h5>
                    <p class="card-text">MRP: ₹<%= rs.getDouble("mrp") %></p>
                    <p class="card-text">Price: ₹<%= rs.getDouble("price") %></p>
                    <p class="card-text">Discount: <%= rs.getInt("discount") %>%</p>
                    
                    <form action="AddToCartServlet" method="post">
                        <input type="hidden" name="productId" value="<%= rs.getInt("id") %>">
                        <input type="hidden" name="productName" value="<%= rs.getString("name") %>">
                        <input type="hidden" name="price" value="<%= rs.getDouble("price") %>">
                        <button type="submit" class="btn btn-primary">Add To Cart</button>
                   </form>
                    
               

                </div>
            </div>
        </div>
        <%
                    }
                    rs.close();
                    stmt.close();
                    conn.close();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
    </div>
</div>


<div class="container-fluid bg-black text-white mt-2 mb-2">
<div class="container text-center p-3 pt-5 pb-5">
<div class="row">
<div class="col-12 col-md-4">
<i></i>
<h4>FREE SHIPPING</h4>
<p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Quam, nobis.
</div>
<div class="col-12 col-md-4">
<i></i>
<h4>30 DAYS MONEY BACK</h4>
<p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Quam, nobis.
</div>
<div class="col-12 col-md-4">
<i></i>
<h4>SUPPORT 24/7</h4>
<p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Quam, nobis.
</div>
</div>
</div>
</div>



   
<%@ include file="Footer.jsp" %>




    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
 <script>
    document.querySelectorAll('.nav-link').forEach(tab => {
        tab.addEventListener('click', function(event) {
            event.preventDefault(); 
            let category = this.getAttribute('href').substring(1);
            document.querySelectorAll('.product-item').forEach(item => {
                if (category === 'all' || item.getAttribute('data-category') === category) {
                    item.style.display = 'block';
                } else {
                    item.style.display = 'none';
                }
            });
            document.querySelectorAll('.nav-link').forEach(link => link.classList.remove('active'));
            this.classList.add('active');
        });
    });
</script>

</body>
</html>
