<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.AppointmentBean" %>
<%@ page import="java.util.ArrayList"%>
<%
ArrayList<AppointmentBean>list=(ArrayList<AppointmentBean>)request.getAttribute("appointmentList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Appointments</title>
<style>
body{
margin:0;
font-family:Arial,sans-serif;
background:linear-gradient(135deg,#4facfe,#00f2fe);
min-height:100vh;
}
.container{
width:95%;
margin:40px auto;
}
h2{
color:white;
text-align:center;
margin-bottom:25px;
}
table{
width:100%;
border-collapse:collapse;
background:white;
margin:auto;
border:1px solid #333;
overflow:hidden;
}
th{
background:#007bff;
color:white;
padding:12px;
margin:1px sloid #333;
}
td{
padding:12px;
text-align:center;

}
tr:nth-child(even){
background:#f2f2f2;
}
.edit{
background:orange;
color:white;
padding:8px 15px;
text-decoration:none;
border-radius:5px;
}
.delete{
background:red;
color:white;
padding:8px 15px;
text-decoration:none;
border-radius:5px;
}
.back{
display:inline-block;
margin-top:25px;
background:green;
color:white;
padding:12px 25px;
text-decoration:none;
border-radius:6px;
}
.back:hover{
background:pale green;
}
</style>
</head>
<body>
<div class="container">
<h2>Appointments List</h2>
<table border="1">
<tr>
<th>Id</th>
<th>Patient Id</th>
<th>Doctor Id</th>
<th>Date</th>
<th>Time</th>
<th>Status</th>
<th>Edit</th>
<th>Delete</th>
</tr>
<%
if(list!=null){
	
for(AppointmentBean ab:list){
%>
<tr>
<td><%=ab.getAppointmentId() %></td>
<td><%=ab.getPatientId() %></td>
<td><%=ab.getDoctorId() %></td>
<td><%=ab.getAppointmentDate() %></td>
<td><%=ab.getAppointmentTime() %></td>
<td><%=ab.getStatus() %></td>
<td>
<a class="edit" href="EditAppointmentServlet?id=<%=ab.getAppointmentId() %>">
Edit
</a>
</td>
<td>
<a class="delete" href="DeleteAppointmentServlet?id=<%=ab.getAppointmentId() %>">
Delete
</a>
</td>
</tr>
<%
}
}
%>
</table>
<center>
<a class="back" href="appointmentManagement.jsp">🔙 Back to Appointment Management</a>
</center>
</div>
</body>
</html>