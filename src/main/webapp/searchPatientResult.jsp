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
<title>Search Result</title>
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
<h2>Patient Details</h2>
<%
if(pb != null){
%>
<table>
<tr>
<th> Patient ID</th>
<th> Patient Name</th>
<th> Age</th>
<th> Gender</th>
<th> Disease</th>
<th> Doctor Name</th>
<th> Mobile</th>
<th> Address</th>
</tr>
<tr>
<td><%=pb.getPatientId() %></td>
<td><%=pb.getPatientName() %></td>
<td><%=pb.getAge() %></td>
<td><%=pb.getGender() %></td>
<td><%=pb.getDisease() %></td>
<td><%=pb.getDoctorName() %></td>
<td><%=pb.getMobile() %></td>
<td><%=pb.getAddress() %></td>

</tr>

</table>
<%}else{ %>
<p class="notfound">
Doctor Not Found</p>
<%
}
%>
</div>
<center>
<a href="searchPatient.jsp" class="back"> Search again</a>
</center>
</body>
</html>