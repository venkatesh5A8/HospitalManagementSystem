<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}
body{
height:100vh;
display:flex;
justify-content:center;
align-items:center;
background:linear-gradient(135deg,#6a11cb,#2575fc);
}
.container{
width:400px;
background:white;
padding:40px;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,.3);
}
.container h2{
text-align:center;
color:#6a11cb;
margin-bottom:30px;
}
.input-group{
margin-bottom:20px;
}
.input-group label{
display:block;
margin-bottom:8px;
font-weight:bold;
}
.input-group input{
width:100%;
padding:12px;
border:1 px solid #ccc;
border-radius:8px;
font-size:18px;

}
.btn{
width:100%;
padding:12px;
background:#00b894;
color:white;
border-radius:8px;
font-size:18px;
cursor:pointer;
}
.btn:hover{
background:#0984e3;
}
</style>
</head>
<body>
<div class="container">
<h2>Hospital Management System</h2>
<form action="LoginServlet" method="post">
<div class="input-group">
<label>Username</label>
<input type="text" name="username" required>
</div>
<div class="input-group">
<label>Password</label>
<input type="password" name="password" required>
</div>
<input type="submit" value="Login" class="btn">
</form>
</div>
</body>
</html>