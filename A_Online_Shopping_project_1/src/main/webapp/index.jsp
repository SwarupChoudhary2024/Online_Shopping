<%@include file="Header.jsp"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<style>
.Carousel_inside {
 background-color: rgba(0, 0, 0, 0.6);
}
.Carousel_inside1 {
  background-color: rgba(255, 255, 255, 0.6);
  color: red;
}

</style>

</head>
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
        <button class="btn btn-info" onclick="window.location.href='UserLogin.jsp';">Shop Now</button>

      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/2copy.jpg" class="d-block w-100 img-fluid" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
         <h5 class="Carousel_inside1 p-2">Save Up to 70% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">WRIST WATCH COLLECTION</p>
       <button class="btn btn-info" onclick="window.location.href='UserLogin.jsp';">Shop Now</button>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/3.jpg" class="d-block w-100 img-fluid" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
         <h5 class="Carousel_inside1 p-2">Save Up to 75% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">JEANS COLLECTION</p>
        <button class="btn btn-info" onclick="window.location.href='UserLogin.jsp';">Shop Now</button>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/4.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
       <h5 class="Carousel_inside1 p-2">Save Up to 65% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">EXCLUSIVE SHOES</p>
       <button class="btn btn-info" onclick="window.location.href='UserLogin.jsp';">Shop Now</button>
      </div>
    </div>
    <div class="carousel-item">
      <img src="<%=request.getContextPath()%>/images/5.jpg" class="d-block w-100" alt="...">
      <div class="carousel-caption  d-md-flex h-100 flex-column justify-content-center align-items-center align-content-center d-none d-md-block">
        <h5 class="Carousel_inside1 p-2">Save Up to 60% Off</h5>
        <p class="Carousel_inside p-2 display-4 ps-5 pe-5">BEST COLLECTION</p>
        <button class="btn btn-info" onclick="window.location.href='UserLogin.jsp';">Shop Now</button>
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



<div class="container-fluid p-5">
<div class="container">
<h2 class="text-center">LATEST BLOG</h2>
<div class="row">
<div class="col-12 col-md-4">
<div class="card" style="height:100%">
  <img src="<%=request.getContextPath()%>/images/promo-banner-4.jpg" class="card-img-top img-thumbnail" alt="...">
  <div class="card-body">
    <h5 class="card-title">Card title</h5>
    <p class="card-text">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Assumenda, ad? Autem quos natus nisi aperiam, beatae, fugiat odit vel impedit dicta enim repellendus animi. Expedita quas reprehenderit incidunt, voluptates corporis</p>

  </div>
</div>
</div>
<div class="col-12 col-md-4">
<div class="card"  style="height:100%">
  <img src="<%=request.getContextPath()%>/images/promo-banner-2.jpg" class="card-img-top img-thumbnail" alt="...">
  <div class="card-body">
    <h5 class="card-title">Card title</h5>
    <p class="card-text">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Assumenda, ad? Autem quos natus nisi aperiam, beatae, fugiat odit vel impedit dicta enim repellendus animi. Expedita quas reprehenderit incidunt, voluptates corporis</p>

  </div>
</div>
</div>
<div class="col-12 col-md-4">
<div class="card" style="height:100%">
  <img src="<%=request.getContextPath()%>/images/promo-banner-3.jpg" class="card-img-top img-thumbnail" alt="...">
  <div class="card-body">
    <h5 class="card-title">Card title</h5>
    <p class="card-text">Lorem ipsum dolor sit amet, consectetur adipisicing elit. Assumenda, ad? Autem quos natus nisi aperiam, beatae, fugiat odit vel impedit dicta enim repellendus animi. Expedita quas reprehenderit incidunt, voluptates corporis</p>
  </div>
</div>
</div>
</div>
</div>
</div>



<div class="container-fluid bg-black text-white">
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

<%@include file="Footer.jsp"%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>

</body>
</html>