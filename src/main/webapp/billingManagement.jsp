<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Billing Management</title>
<style>
body{
margin:0;
font-family:Arial,sans-serif;
background:linear-gradient(135deg,#11998e,#38ef7d);
min-height:100vh;
}
.container{
width:500px;
margin:80px auto;
background:white;
padding:30px;
border-radius:10px;
text-align:center;
box-shadow:0 0 15px gray;
}
h2{
color:#333;
}
a{
display:block;
text-decoration:none;
background:#007Bff;
color:white;
padding:15px;
margin:15px;
border-radius:8px;
font-size:18px;
}
a:hover{
background:#0056b3;
}
.back{
background:green;
}
</style>
</head>
<body>
<div class="container">
<h2>Billing Management</h2>
<a href="addBill.jsp">➕ Add Bill</a>
<a href="ViewBillServlet">🪟 View Bills</a>
<a href="searchBill.jsp">🔍 Search Bill</a>
<a class="back" href="DashboardServlet">🔙 Back to Dashboard</a>
</div>
</body>
</html>