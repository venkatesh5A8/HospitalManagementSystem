<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Patient</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI', sans-serif;
}
body{
background:linear-gradient(135deg,#00c9a7,#1e90ff);
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
}
.container{
width:500px;
background:white;
padding:30px;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,0.3);
}
h2{
text-align:center;
color:#0f766e;
margin-bottom:25px;
}
 
label{
display:block;
font-weight:bold;
margin-top:12px;
color:#333;
}
input,select{
width:100%;
padding:12px;
border:1px solid #ccc;
border-radius:8px;
font-size:16px;
}
input:focus,select:focus{
border-color:2px solid #1e90ff;
outline:none;
}
.addBtn{
width:100%;
padding:14px;
background:#16a34a;
color:white;
border:none;
border-radius:8px;
font-size:18px;
cursor:pointer;
transition:.1s;
font-weight:bold;
border-top:20px;
}
.addBtn:hover{
background:#15803d;
}
.back{
display:block;
text-align:center;
margin-top:20px;
padding:12px;
background:#f59e0b;
text-decoration:none;
color:white;
font-weight:bold;
border-radius:8px;
}
.back:hover{
background:#d97706;
}
</style>
</head>
<body>
<div class="container">
<h2>Add Patient</h2>
<form action="AddPatientServlet" method="post">

<label>Patient ID</label>
<input type="number" name="patientId" required>

<label>Patient Name</label>
<input type="text" name="patientName" required>

<label>Age</label>
<input type="number" name="age" required>

<label>Gender</label>
<select name="gender" required>
<option value="">Select Gender</option>
<option>Male</option>
<option>Female</option>
<option>Other</option>
</select>


<label>Disease</label>
<input type="text" name="disease" required>

<label>Doctor Name</label>
<input type="text" name="doctorName" required>

<label>Mobile</label>
<input type="text" name="mobile" required>

<label>Address</label>
<input type="text" name="address" required>

<br><br>
<input type="submit" value="Add Patient" class="addBtn">

</form>

<a href="patientManagement.jsp" class="back">🔙 Back to Patient Management</a>
</div>
</body>
</html>