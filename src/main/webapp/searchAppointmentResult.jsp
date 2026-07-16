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
<title>Search Appointment Result</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}
body{
background:linear-gradient(135deg,#11998e,#38ef7d);
height:100vh;
}
.container{
width:750px;
margin:40px auto;
background:white;
padding:30px;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,.3);
}
h2{
text-align:center;
color:#0f766e;
font-size:32px;
margin-bottom:25px;
}
table
{
width:100%;

border-collapse:collapse;
 
}
th{
background:#2563eb;
color:white;
padding:12px;
}
td{
padding:12px;
text-align:center;
border:1px solid #ddd;
}
 
 
.notfound{
 text-align:center;
 font-size:22px;
 color:red;
 font-weight:bold;
 margin:30px;
}

.back{
display:inline-block;
margin-top:20px;
padding:12px 22px; 
background:#f59e0b;
color:white;
text-decoration:none;
border-radius:8px;
font-weight:bold;
}
.back:hover{
background:#d97706;
}
.center{
text-align:center;
}
</style>
</head>
<body>
<div class="container">
<%
if(ab != null){
%>
<table>
<tr>
<th>Appointment Id</th>
<th>Patient Id</th>
<th>Doctor Id</th>
<th>Appointment Date</th>
<th>Appointment Time</th>
<th>Status</th>
</tr>
<tr>
<td><%=ab.getAppointmentId() %></td>
<td><%=ab.getPatientId() %></td>
<td><%=ab.getDoctorId() %></td>
<td><%=ab.getAppointmentDate() %></td>
<td><%=ab.getAppointmentTime() %></td>
<td><%=ab.getStatus() %></td>
</tr>
</table>
<%}else{ %>
<P class="notfound">Appointment Not Found!</P>
<%
}
%>
</div>
<center>
<a href="searchAppointment.jsp" class="back">Search Again</a>
</center>
</body>
</html>