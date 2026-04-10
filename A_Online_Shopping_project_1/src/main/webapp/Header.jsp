<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">

</head>
<body>
<div class="container-fluid mb-5">
<nav class="navbar navbar-expand-lg  fixed-top p-3">
  <div class="container-fluid" id="header">
    <a class="navbar-brand  display-4 font-3" href="#">ONLINE SHOPPING</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="UserLogin.jsp">Home</a>
        </li>
        <li class="nav-item">
          <a class="nav-link active" href="about.jsp">About</a>
        </li>
        <li class="nav-item dropdown active">
          <a class="nav-link dropdown-toggle active" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Login
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item" href="UserLogin.jsp">User</a></li>
            <li><a class="dropdown-item" href="AdminLogin.jsp">Admin</a></li>
          </ul>
        </li>
         <li class="nav-item">
          <a class="nav-link active" href="Contact.jsp">Contact</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
<script>
window.addEventListener('scroll', function() {
    if(pageYOffset>=150){
        document.getElementById("header").style.backgroundColor = "white";
        document.getElementById("header").style.color = "white";
        document.getElementById("header").style.boxShadow = "0 0 25px gray";
}
else{
    document.getElementById("header").style.backgroundColor = "white";
    document.getElementById("header").style.color = "white";
    document.getElementById("header").style.boxShadow = "0 0 25px gray";
}
}
);
</script>
</body>
</html>