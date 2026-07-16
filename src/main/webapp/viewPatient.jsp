<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,p1.PatientBean" %>
<%
ArrayList<PatientBean>list=(ArrayList<PatientBean>)request.getAttribute("list");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Patients</title>
<style>
*{
margin:0;
padding:20px;
font-family:Arial,Helvetica,sans-serif;
box-sizing:border-box;
}
body{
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
color:#2563eb;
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
padding:10px;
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
.edit:hover{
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
text-align:center;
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
<h2>All Patients</h2>
<table border="1">
<tr>
<th>Id</th>
<th>Patient Name</th>
<th>Age</th>
<th>Gender</th>
<th>Disease</th>
<th>Doctor Name</th>
<th>Mobile</th>
<th>Address</th>
<th>Edit</th>
<th>Delete</th>
</tr>
<%
//ArrayList<PatientBean>list=PatientDAO.getAllPatients();
//for(PatientBean pb:list){
	
//ArrayList<PatientBean>list=(ArrayList<PatientBean>)request.getAttribute("list");
//if(list != null){
	
for(PatientBean pb:list){
%>
<tr>
<td><%=pb.getPatientId() %></td>
<td><%=pb.getPatientName() %></td>
<td><%=pb.getAge() %></td>
<td><%=pb.getGender() %></td>
<td><%=pb.getDisease() %></td>
<td><%=pb.getDoctorName() %></td>
<td><%=pb.getMobile() %></td>
<td><%=pb.getAddress() %></td>
<td>
<a href="EditPatientServlet?id=<%=pb.getPatientId() %>" class="editBtn">
Edit
</a>
</td>

<td>
<a href="DeletePatientServlet?id=<%=pb.getPatientId() %>" class="deleteBtn" onclick="return confirm('Are you sure you want to delete this patient?')">
Delete
</a>
</td>
</tr>
<%
}

%>
</table>
<center>
<a href="patientManagement.jsp" class="back">👈 Back to Patient Management</a>
</center>
</div>
</body>
</html>