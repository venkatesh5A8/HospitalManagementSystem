<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Management</title>
<style>
body{
background:linear-gradient(135deg,#4facfe,#00f2fe);
}
.container{
display:flex;
justify-content:center;
align-items:15px;
min-height:100vh;
}
.search-card{
width:350px;
margin:auto;
padding:25px;
background:white;
border-radius:10px;
box-shadow:0px 0px 10px gray;
}
.search-card h2{
color:#007bff;
margin-bottom:25px;
text-align:center;
}
.search-card select,
.search-card input{
width:90%;
padding:10px;
margin:10px;
box-sizing:border-box;
border-radius:8px;
font-size:16px;
}
.search-card input[type="submit"]{
width:90%;
padding:10px;
margin:10px;
background:#007bff;
box-sizing:border-box;
border-radius:8px;
font-size:16px;
}
.search-card input[type="submit"]:hover{
background:#0056b3;
}
.back{
display:block;
text-decoration:none;
background:#007Bff;
color:white;
padding:15px;
margin:15px;
border-radius:8px;
font-size:18px;
}
.back:hover{
background:green;
}
</style>
</head>
<body>
<div class="container">
<div class="search-card">
<h2>🔍 Search Center</h2>
<form action="SearchServlet" method="post">
<select name="type">
<option value="patient">Patient</option>
<option value="doctor">Doctor</option>
<option value="appointment">Appointment</option>
<option value="bill">Bill</option>
</select>
<br><br>
<input type="number" name="id" palceholder="Enter Id" required>
<br><br>
<input type="submit" value="Search">
</form>
<a href="DashboardServlet" class="back">🔙 Back to Dashboard</a>
</div>
</div>
</body>
</html>