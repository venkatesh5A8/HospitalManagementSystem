<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Appointment</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}
body{
background:linear-gradient(135deg,#ff9a9e,#fad0c4);
display:flex;
justify-content:center;
align-items:center;
min-height:100vh;
}
.container{
width:520px;
background:white;
padding:30px;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,.3);
}
h2{
text-align:center;
color:#e11d48;
margin-bottom:25px;
}
label{
display:block;
margin-top:12px;
font-weight:bold;
}
input,select{
width:100%;
padding:12px;
margin-top:5px;
border:1px solid #ccc;
border-radius:8px;
font-size:15px;
}
input:focus,select:focus{
outline:none;
border:2px solid #ec4899;
}
.addBtn{
width:100%;
padding:14px;
margin-top:20px;
background:#ec4899;
color:white;
border:none;
border-radius:8px;
font-size:18px;
font-weight:bold;
cursor:pointer;
}
.addBtn:hover{
background:#db2777;
}
.back{
display:block;
text-align:center;
margin-top:15px;
padding:12px;
background:#f59e0b;
color:white;
text-decoration:none;
border-radius:8px;
font-weight:bold;
}
.back:hover{
background:#d97706;
}
</style>
</head>
<body>
<div class="container">
<h2>📆 Add Appointment</h2>
<form action="AddAppointmentServlet" method="post">
<label>Appointment Id</label>
<input type="number" name="appointmentId" required>
<label>Patient Id</label>
<input type="number" name="patientId" required>
<label>Doctor Id</label>
<input type="number" name="doctorId" required>
<label>Appointment Date</label>
<input type="date" name="appointmentDate" required>
<label>Appointment Time</label>
<input type="time" name="appointmentTime" required>
<label>Status</label>
<select name="status" required>
<option value="">Select Status</option>
<option>Booked</option>
<option>Completed</option>
<option>Cancelled</option>
</select>
<input type="submit" value="Book Appointment" class="addBtn">
</form>
<a href="appointmentManagement.jsp" class="back">👈 Back </a>
</div>
</body>
</html>