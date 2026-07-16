<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%@ page import="p1.DoctorBean" %>
<%
DoctorBean db=(DoctorBean)request.getAttribute("doctor");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Doctor</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI', sans-serif;
}
body{
background:linear-gradient(135deg,#4facfe,#fad0c4,#6a11cb);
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
color:#2563eb;
margin-bottom:25px;
}
 
label{

display:block;
font-weight:bold;
margin-top:12px;
color:#444;
}
input{
width:100%;
padding:12px;
border:1px solid #ccc;
border-radius:8px;
font-size:16px;
margin-top:5px;
}
input:focus{
border:2px solid #2563eb;
outline:none;
}
.updateBtn{
width:100%;
margin-top:20px;
padding:14px;
background:#16a34a;
color:white;
border:none;
border-radius:8px;
font-size:18px;
font-weight:bold;
cursor:pointer;

}
.updateBtn:hover{
background:#15803d;
}
.back{
display:block;
text-align:center;
margin-top:20px;
text-decoration:none;
color:#6f42c1;
font-weight:bold;
}
.back:hover{
color:#d97706;
}
</style>
</head>
<body>
<div class="container">
<h2>Edit Doctor</h2>
<form action="UpdateDoctorServlet" method="post">

<label>Doctor ID</label>
<input type="number" name="doctorId" value="<%=db.getDoctorId()%>" readonly>

<label>Doctor Name</label>
<input type="text" name="doctorName" value="<%=db.getDoctorName()%>" required>

<label>Specialization</label>
<input type="text" name="specialization" value="<%=db.getSpecialization()%>" required>

<label>Qualification</label>
<input type="text" name="qualification" value="<%=db.getQualification()%>" required>

<label>Experience</label>
<input type="number" name="experience" value="<%=db.getExperience()%>" required>

<label>Mobile</label>
<input type="text" name="mobile" value="<%=db.getMobile()%>" required>

<label>Email</label>
<input type="text" name="email" value="<%=db.getEmail()%>" required>

<input type="submit" value="Update Doctor" class="updateBtn">

</form>

<a href="ViewDoctorsServlet" class="back">🔙 Back to View Doctors</a>
</div>
</body>
</html>