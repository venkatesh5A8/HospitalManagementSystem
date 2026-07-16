<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,p1.DoctorBean,p1.DoctorDAO" %>
 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Doctors</title>
<style>
 
body{
margin:0;
padding:20px;
font-family:Arial,Helvetica,sans-serif;
background:linear-gradient(135deg,#667eea,#764ba2);
}
.container{
width:95%;
margin:30px auto;
background:white;
padding:25px;
border-radius:15px;
box-shadow:0 0 15px rgba(0,0,0,.2);
}
h2{
text-align:center;
color:white;
font-size:32px;
margin-bottom:20px;
}
table
{
width:95%;
margin:auto;
border-collapse:collapse;
background:white;
border-radius:10px;
overflow:hidden;
box-shadow:0px 5px 20px rgba(0,0,0,0.2);
}
th{
background:#2563eb;
color:white;
padding:15px;
}
td{
padding:12px;
text-align:center;
border:1px solid #ddd;
}
tr:nth-child(even){
background:#f5f5f5;
}
 
.editBtn{
background:#16a34a;
color:white;
padding:8px 14px;
text-decoration:none;
border-radius:6px;
font-weight:bold;
}
.editBtn:hover{
background:#15803d;
}
.deleteBtn{
background:#dc2626;
color:white;
padding:8px 14px;
text-decoration:none;
border-radius:6px;
font-weight:bold;
}
.deleteBtn:hover{
background:#b91c1c;
}
.back{
display:inline-block;
margin-top:20px;
padding:10px 20px; 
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
<h2>Doctors List</h2>
<table border="1">
<tr>
<th>ID</th>
<th>Name</th>
<th>Specialization</th>
<th>Qualification</th>
<th>Experience</th>
<th>Mobile</th>
<th>Email</th>
<th>Edit</th>
<th>Delete</th>
</tr>
<%
//ArrayList<DoctorBean>list=DoctorDAO.getAllDoctors();//
// for(DoctorBean db:list){

ArrayList<DoctorBean>list=(ArrayList<DoctorBean>)request.getAttribute("list");
if(list != null){
	for(DoctorBean db:list){
%>
<tr>
<td><%=db.getDoctorId() %></td>
<td><%=db.getDoctorName() %></td>
<td><%=db.getSpecialization() %></td>
<td><%=db.getQualification() %></td>
<td><%=db.getExperience() %></td>
<td><%=db.getMobile() %></td>
<td><%=db.getEmail() %></td>
<td>
<a href="EditDoctorServlet?id=<%= db.getDoctorId() %>"class="editBtn">
Edit
</a>
</td>
<td><a href="DeleteDoctorServlet?id=<%= db.getDoctorId() %>"class="deleteBtn" onclick="return confirm('Are you sure to delete this doctor')">Delete</a></td>
</tr>
<%
}
}
%>
</table>

<div class="center">
<br>
<a class="back" href="doctorManagement.jsp">🔙 Back to Doctor Management</a>
</div>
</div>
</body>
</html>