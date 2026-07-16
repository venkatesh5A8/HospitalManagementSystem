<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.AdminBean" %>
<%
AdminBean ab=(AdminBean)request.getAttribute("admin");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Profile</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}
body{
background:linear-gradient(135deg,#4facfe,#6a11cb);
}
.container{
width:500px;
margin:60px auto;
background:#fff;
border-radius:15px;
padding:30px;
box-shadow:0 10px 25px rgba(0,0,0,.3);
}
h2{
text-align:center;
color:#2563eb;
margin-bottom:25px;
}
table{
width:100%;
border-collapse:collapse;
}
td{
padding:12px;
border-bottom:1px solid #ddd;
}
.label{
font-weight:bold;
width:40%;
}
.back{
display:block;
text-align:center;
margin-top:25px;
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
<h2>👲 Admin Profile</h2>
<table>
<tr>
<td class="label">Username</td>
<td><%=ab.getUsername() %></td>
</tr>

<tr>
<td class="label">Name</td>
<td><%=ab.getName() %></td>
</tr>

<tr>
<td class="label">Email</td>
<td><%=ab.getEmail() %></td>
</tr>

<tr>
<td class="label">Mobile</td>
<td><%=ab.getMobile() %></td>
</tr>


</table>

<a href="dashboard.jsp" class="back">🔙 Back to Dashboard</a>
</div>
</body>
</html>