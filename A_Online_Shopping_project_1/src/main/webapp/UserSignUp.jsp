<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Sign Up</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">

</head>
<body>
<div class="container-fluid">
<div class="container text-center">
   <form action="UserSignUpServlet" method="post" class="w-50 mx-auto">
      <div class="mb-1 mt-3">
   <h4><label for="name">Name</label></h4>
   <input type="text" name="name"  class="form-control"  placeholder="Enter Name" required/><br>
   </div>
   <div class="mb-1">
   <h4><label for="email">Email</label></h4>
   <input type="email" name="email" class="form-control"  placeholder="Enter Email" required/><br>
   </div>
    <div class="mb-1">
   <h4><label for="mobileNumber">Mobile Number</label></h4>
   <input type="number" name="mobileNumber" class="form-control"  placeholder="Enter Mobile Number" required/><br>
   </div>
    <div class="mb-1">
    <h4><label for="securityQuestion">securityQuestion</label></h4>
   <select name="securityQuestion"  class="form-control"  required>
   <option value="disable" disabled selected> choose Sequrity Question</option>
      <option value="What was the name of your first childhood pet">What was the name of your first childhood pet</option>
       <option value="What is the name of your high school">What is the name of your high school</option>
        <option value="What is the name of the street you lived on as a child">What is the name of the street you lived on as a child</option>
         <option value="What was the name of your first stuffed animal">What was the name of your first stuffed animal</option>
      </select><br>
      </div>
       <div class="mb-1">
       <h4><label for="Answer">Answer</label></h4>
        <input type="text" name="answer"  class="form-control"  placeholder="Answer" required/><br>
        </div>
         <div class="mb-1">
         <h4><label for="password">Enter Password</label></h4>
      <input type="password" name="password"  class="form-control"  placeholder="Enter Password" required/><br>
      </div>
       <div class="mb-1">
      <button type="submit" value="signUp">Sign Up</button>
      </div>
      
   </form>
     <h2><a href="UserLogin.jsp">Login</a></h2>
     </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>

</body>
</html>