<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.AppointmentBean" %>
    
<%
AppointmentBean ab=(AppointmentBean)request.getAttribute("appointment");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Appointment</title>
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
input,select{
width:100%;
padding:12px;
border:1px solid #ccc;
border-radius:8px;
font-size:16px;
margin-top:5px;
}
input:focus,select:focus{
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
<form action="UpdateAppointmentServlet" method=post>
<label>Appointment Id</label>
<input type="number" name="appointmentId" value="<%=ab.getAppointmentId() %>" readonly>
<label>Patient Id</label>
<input type="number" name="patientId" value="<%=ab.getPatientId() %>" required>
<label>Doctor Id</label>
<input type="number" name="doctorId" value="<%=ab.getDoctorId() %>" required>
<label>Appointment Date</label>
<input type="date" name="appointmentDate" value="<%=ab.getAppointmentDate() %>" required>
<label>Appointment Time</label>
<input type="text" name="appointmentTime" value="<%=ab.getAppointmentTime() %>" required>
<label>Status</label>
<select name="status">
<option value="Booked"
<%=ab.getStatus().equals("Booked")?"selected":""%>>
Booked
</option>

<option value="Completed"
<%=ab.getStatus().equals("Completed")?"selected":""%>>
Completed
</option>

<option value="Cancelled"
<%=ab.getStatus().equals("Cancelled")?"selected":""%>>
Cancelled
</option>
</select>
<br><br>
<input type="submit" value="Update Appointment" class="updateBtn">
</form>
<a href="ViewAppointmentServlet" class="back" >🔙 Back to View Appointments</a>
</div>
</body>
</html>