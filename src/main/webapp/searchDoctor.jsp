<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Doctor</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}
body{
background:#f4f7fc;
}
.container{
width:420px;
margin:80px auto;
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 0 10px rgba(0,0,0,0.2);
}
h2{
text-align:center;
color:#2c3e50;
margin-bottom:25px;
}
label{
font-weight:bold;
}
input{
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:20px;
border:1px solid #ccc;
border-radius:5px;
}
.searchBtn{
width:100%;
padding:12px;
background:#007bff;
color:white;
border:none;
border-radius:5px;
font-size:16px;
cursor:pointer;
}
.searchBtn:hover{
background:#0056b3;
}
.back{
display:inline-block;
margin-top:20px;
text-decoration:none;
color:white;
background:#28a745;
padding:10px 18px;
border-radius:5px;
align:center;
}
</style>
</head>
<body>
<div class="container">
<h2>Search Doctor</h2>
<form action="SearchDoctorServlet" method="post">
<label>Enter Doctor ID</label>
<input type="number" name="doctorId" placeholder="Enter Doctor ID" required>
<input type="submit" value="Search Doctor" class="searchBtn">
</form>
<center>
<a href="doctorManagement.jsp" class="back">🔙 Back to Doctor Management</a>
</center>
</div>
</body>
</html>