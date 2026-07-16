<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reports</title>
<style>
body{
margin:0;
padding:0;
font-family:Arial,sans-serif;
background:linear-gradient(135deg,#4facfe,#00f2fe);
min-height:100vh;
}
.container{
width:600px;
margin:60px auto;
background:white;
padding:30px;
border-radius:15px;
box-shadow:0px 0px 15px gray;
text-align:center;
}
h1{
color:#007bff;
margin-bottom:30px;
}
a{
display:block;
text-decoration:none;
color:white;
background:#007bff;
margin:15px;
padding:15px;
border-radius:15px;
font-size:18px;
transition:.3s;
}
a:hover{
background:#0056b3;
transform:scale(1.03);
}
.back{
background:#28a745;
}
.back:hover{
background:#1e7e34;
}
</style>
</head>
<body>
<div class="container">
<h1>📈 Reports Dashboard</h1>
<a href="PatientReportServlet">🛌 Patient Report</a>
<a href="DoctorReportServlet">🧑‍⚕️ Doctor Reports</a>
<a href="AppointmentReportServlet">📆 Appointment Reports</a>
<a href="BillReportServlet">💰 Bill Reports</a>
<a href="RevenueReportServlet">💶 Revenue Reports</a>
<a href="DashboardServlet" class="back">👈 Back to Dashboard</a>
</div>
</body>
</html>