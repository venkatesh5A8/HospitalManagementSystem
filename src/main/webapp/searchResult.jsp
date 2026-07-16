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
<title>Search Result</title>
<style>
body{
margin:0;
padding:20px;
font-family:Arial,Helvetica,sans-serif;
background:#eef2ff;
}
h2{
text-align:center;
color:orange;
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
 
 
.notfound{
 text-align:center;
 font-size:22px;
 color:red;
 font-weight:bold;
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
<h2>Search Result</h2>
<%
if(db != null){
	

%>
<table>
<tr>
<th>ID</th>
<th>Name</th>
<th>Specialization</th>
<th>Qualification</th>
<th>Experience</th>
<th>Mobile</th>
<th>Email</th>
</tr>
<tr>
<td><%= db.getDoctorId()%></td>
<td><%= db.getDoctorName()%></td>
<td><%= db.getSpecialization()%></td>
<td><%= db.getQualification()%></td>
<td><%= db.getExperience()%></td>
<td><%= db.getMobile()%></td>
<td><%= db.getEmail()%></td>
</tr>
</table>
<%
}else{
%>
<p class="notfound">
Doctor Not Found</p>
<%
}
%>
<center>
<a href="searchDoctor.jsp" class="back">Search Again</a>
</center>
</div>
</body>
</html>