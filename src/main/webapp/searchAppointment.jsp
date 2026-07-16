<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Appointment</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Arial,sans-serif;
}
body{
background:linear-gradient(135deg,#11998e,#38ef7d);
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}
.container{
width:420px;
margin:80px auto;
background:white;
padding:35px;
border-radius:10px;
box-shadow:0 10px 25px rgba(0,0,0,0.3);
}
h2{
text-align:center;
color:#0f766e;
margin-bottom:25px;
}
label{
font-weight:bold;
}
input{
width:100%;
padding:12px;
margin-top:8px;
margin-bottom:20px;
border:1px solid #ccc;
border-radius:8px;
}
.searchBtn{
width:100%;
padding:13px;
background:#2563eb;
color:white;
border:none;
border-radius:8px;
font-size:16px;
cursor:pointer;
}
.searchBtn:hover{
background:#1d4ed8;
}
.back{
display:block;
margin-top:20px;
text-decoration:none;
padding:12px;
color:white;
background:#28a745;
padding:10px 18px;
border-radius:5px;
text-align:center;
}
</style>
</head>
<body>
<div class="container">
<h2>Search Appointment</h2>
<form action="SearchAppointmentServlet" method="post">
<label>Enter Appointment Id</label>
<input type="number" name="appointmentId" required>
<input type="submit" value="Search Appointment" class="searchBtn">
</form>
<center>
<a href="appointmentManagement.jsp" class="back">🔙 Back to Appointment Management</a>
</center>
</div>
</body>
</html>