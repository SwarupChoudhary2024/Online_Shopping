<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" integrity="sha512-1ycn6IcaQQ40/MKBW2W4Rhis/DbILU74C1vSrLJxCq57o941Ym01SwNsOMqvEBFlcgUa6xLiPY/NS5R+E6ztJQ==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
#Contact {
    background: url('<%=request.getContextPath()%>/images/fashion-header-bg-8.jpg') no-repeat center center;
    background-size: cover;
    min-height: 50vh;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    color: white; 
    text-align: center;
}
</style>
</head>
<body>
<div class="container-fluid " id="Contact">
 <div class="container">
     <div>
     <h3>Contact</h3>
     <h2><a href="index.jsp" class="text-decoration-none text-danger">Home</a>/ Contact</h2>
     </div>
 </div>
</div>
<div class="container-fluid">
<div class="container">
<div class="row p-2 p-md-5">
<div class="col-12 col-lg-8 p-2">
<div class="row">
<div class="col-12 col-md-6 p-2">
<input type="text" class="form-control" placeholder="Enter Your name"/>
</div>
<div class="col-12 col-md-6 p-2">
<input type="email" class="form-control" placeholder="Enter Your Email"/>
</div>
<div class="col-12 col-md-6 p-2">
<input type="number" class="form-control" placeholder="Enter Mobile Number"/>
</div>
<div class="col-12 col-md-6 p-2">
<input type="text" class="form-control" placeholder="Subject"/>
</div>
<div class="col-10 p-2">
<div class="form-floating">
  <textarea class="form-control" placeholder="Leave a comment here" id="floatingTextarea"  style="height: 100px"></textarea>
  <label for="floatingTextarea">Comments</label>
</div>
<button class="btn btn-success mt-2">Send</button>
</div>
</div>
</div>
<div class="col-12 col-lg-4 p-2">
<h3>DailyShop</h3>
<p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Rerum modi dolor facilis! Nihil error, eius.</p>
<p><i class="fas fa-home"></i> <span class="ps-2">Huntsville, AL 35813, USA</span></p>
<p><i class="fas fa-phone-alt"></i> <span class="ps-2">+ 021.343.7575</span></p>
<p><i class="fas fa-envelope"></i> <span  class="ps-2">Email: support@dailyshop.com</span></p>
</div>
</div>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
</body>
</html>