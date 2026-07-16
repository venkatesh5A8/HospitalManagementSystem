<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Doctor</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI', sans-serif;
}
body{
background:linear-gradient(135deg,#ff9a9e,#fad0c4,#fad0c4);
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
}
.container{
width:550px;
background:white;
padding:35px;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,0.3);
}
h2{
text-align:center;
color:#d63384;
margin-bottom:25px;
}
.form-group{
margin-bottom:18px;
}
label{
display:block;
font-weight:bold;
margin-bottom:8px;
color:#444;
}
input{
width:100%;
padding:12px;
border:1px solid #ccc;
border-radius:8px;
font-size:16px;
}
input:focus{
border-color:#d63384;
outline:none;
}
.btn{
width:100%;
padding:14px;
background:#d63384;
color:white;
border:none;
border-radius:8px;
font-size:18px;
cursor:pointer;
transition:3s;
}
.btn:hover{
background:#6f42c1;
}
.back{
display:block;
text-align:center;
margin-top:20px;
text-decoration:none;
color:#6f42c1;
font-weight:bold;
}
</style>
</head>
<body>
<div class="container">
<h2>🧑‍⚕️ Add Doctor</h2>
<form action="AddDoctorServlet" method="post">

<div class="form-group">
<label>Doctor ID</label>
<input type="number" name="doctorId" required>
</div>

<div class="form-group">
<label>Doctor Name</label>
<input type="text" name="doctorName" required>
</div>

<div class="form-group">
<label>Specialization</label>
<input type="text" name="specialization" required>
</div>

<div class="form-group">
<label>Qualification</label>
<input type="text" name="qualification" required>
</div>

<div class="form-group">
<label>Experience(years)</label>
<input type="number" name="experience" required>
</div>

<div class="form-group">
<label>Mobile Number</label>
<input type="text" name="mobile"  maxlength="10" required>
</div>

<div class="form-group">
<label>Email</label>
<input type="email" name="email" required>

 
</div>
<input type="submit" value="AddDoctor" class="btn">
</form>
<a href="doctorManagement.jsp" class="back">🔙 Back to Doctor Management</a>
</div>
</body>
</html>