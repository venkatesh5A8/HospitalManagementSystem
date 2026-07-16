<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.AdminBean"%>
<%
AdminBean ab=(AdminBean)session.getAttribute("admin");
if(ab==null){
	response.sendRedirect("login.jsp");
	return;
}
%>
<%
int patientCount=(Integer)request.getAttribute("patientCount");
int doctorCount=(Integer)request.getAttribute("doctorCount");
int appointmentCount=(Integer)request.getAttribute("appointmentCount");
int billCount=(Integer)request.getAttribute("billCount");
double totalRevenue=(Double)request.getAttribute("totalRevenue");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI,sans-serif;
}
body{
background:linear-gradient(135deg,#141E30,#243B55);
min-height:100vh;
}
.header{
width:100%;
background:white;
padding:20px 40px;
display:flex;
justify-content:space-between;
align-items:center;
box-shadow:0 3px 10px rgba(0,0,0,.3);
}
.header h2{
color:#243B55;
}
.logout{
background:#e74c3c;
color:white;
padding:10px 20px;
text-decoration:none;
border-radius:8px;
font-weight:bold;
}
.logout:hover{
background:#c0392b;
}
.container{
width:90%;
margin:40px auto;
display:grid;
grid-template-columns:repeat(3,1fr);
gap:25px;
margin-left:120px;
}
.card{
background:white;
padding:30px;
border-radius:15px;
text-align:center;
box-shadow:0 5px 15px rgba(0,0,0,.2);
transition:.3s;
}
.card:hover{
transform:translateY(-8px);
}
.card h3{
margin-bottom:15px;
color:#243B55;
}
.card a{
display:inline-block;
margin-top:10px;
padding:12px 20px;
background:#00b894;
color:white;
text-decoration:none;
border-radius:8px;
font-weight:bold;
}
.card a:hover{
background:#0984e3;
}
.btn{
display:inline;
padding:12px 25px;
margin:10px;
text-align:center;
background:linear-gradient(135deg,#36D1DC,#5B86E5);
color:white;
text-decoration:none;
border-radius:8px;
font-size:18px;
font-weight:bold;
transition:.3s;
}
.btn:hover{
transform:scale(1.05);
box-shadow:0 0 15px rgba(0,0,0,.3);
}

.status-container{
display:flex;
flex-wrap:wrap;
jusifify-content:center;
gap:25px;
margin-top:30px;
margin-left:40px;
}

.card{
width:240px;
heigh:140px;
border-radius:15px;
color:white;
text-align:center;
box-shadow:0px 5px 15px rgba(0,0,0,0.3);
transition:0.3s;
}
.card:hover{
transform:scale(1.05);
}
.card h2{
margin-top:25px;
font-size:22px;
}
.card h1{
font-size:40px;
margin-top:10px;
}
.patient{
background:#3498db;

}
.doctor{
background:#27ae60;
}
.appointment{
background:#f39c12;
}
.bill{
background:#e74c3c;
}
.revenue{
background:#8e44ad;
}
</style>
</head>
<body>
<div class="header">
<h2>🏥 Hospital Management System</h2>
<div>
Welcome,<b><%=ab.getUsername() %></b>
&nbsp;&nbsp;
<a href="LogoutServlet" class="logout">Logout</a>
</div>
</div>
<div class="status-container">
<div class="card patient">
<h2>🛌 Patients</h2>
<h1><%=patientCount %></h1>
</div>
<div class="card doctor">
<h2>🧑‍⚕️ Doctor</h2>
<h1><%=doctorCount %></h1>
</div>
<div class="card appointment">
<h2>📆 Appointments</h2>
<h1><%=appointmentCount %></h1>
</div>
<div class="card bill">
<h2>💰 Bill</h2>
<h1><%=billCount %></h1>
</div>
<div class="card revenue">
<h2>💶 Revenue</h2>
<h1>₹ <%=totalRevenue %></h1>

</div>
</div>
<div class="container">
<div class="card">
<h3>🧑‍⚕️ Doctor Management</h3>
<a href="doctorManagement.jsp">Open</a>
</div>
<div class="card">
<h3>🛌 Patient Management</h3>
<a href="patientManagement.jsp">Open</a>
</div>
<div class="card">
<h3>📆 Appointments </h3>
<a href="appointmentManagement.jsp">Open</a>
</div>
<div class="card">
<h3>💰 Billing</h3>
<a href="billingManagement.jsp">Open</a>
</div>
<div class="card">
<h3>🔍 Search</h3>
<a href="searchManagement.jsp">Open</a>
</div>
<div class="card">
<h3>📈 Reports</h3>
<a href="ReportServlet">Open</a>
</div>
</div>
</body>
</html>