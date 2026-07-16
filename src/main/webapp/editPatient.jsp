<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.PatientBean" %>
<%
PatientBean pb=(PatientBean)request.getAttribute("patient");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Patient</title>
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
width:520px;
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
<h2>Edit Patient</h2>
<form action="UpdatePatientServlet" method="post">

<label>Patient ID</label>
<input type="number" name="patientId" value="<%=pb.getPatientId() %>" readonly>

<label>Patient Name</label>
<input type="text" name="patientName" value="<%=pb.getPatientName() %>" required>

<label>Age</label>
<input type="number" name="age" value="<%=pb.getAge() %>" required>

<label>Gender</label>
<input type="text" name="gender" value="<%=pb.getGender() %>" required>

<label>Disease</label>
<input type="text" name="disease" value="<%=pb.getDisease() %>" required>

<label>Doctor Name</label>
<input type="text" name="doctorName" value="<%=pb.getDoctorName() %>" required>

<label>Mobile</label>
<input type="text" name="mobile" value="<%=pb.getMobile() %>" required>

<label>Address</label>
<input type="text" name="address" value="<%=pb.getAddress() %>" required>

<input type="submit" value="Update Patient" class="updateBtn">

</form>

<a href="ViewPatientServlet" class="back">👈 Back to View Doctors</a>
</div>
</body>
</html>