<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Patient</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sams-serif;
}
body{
background:linear-gradient(135deg,#00c9a7,#1e90ff);
min-height:100vh;
}
.container{
width:90%;
max-width:1100px;
margin:40px auto;
background:white;
border-radius:15px;
box-shadow:0 10px 25px rgba(0,0,0,.3);
padding:30px;
}
h2{
text-align:center;
color:#0f766e;
margin-bottom:35px;
font-size:34px;
}
.cards{
display:flex;
justify-content:center;
gap:30px;
flex-wrap:wrap;
}
.card{
width:220px;
padding:30px;
text-align:center;
text-decoration:none;
background:linear-gradient(135deg,#4facfe,#6a11cb);
color:white;
border-radius:15px;
transition:.3s;
box-shadow:0 6px 15px rgba(0,0,0,.2);
}
.card:hover{
transform:translateY(-8px);
}
.card h1{
font-size:45px;
margin-bottom:15px;
}
.card h3{
font-size:22px;
}
.back{
display:block;
width:250px;
margin:40px auto 0;
text-align:center;
padding:14px;
background:#f59e0b;
color:white;
text-decoration:none;
border-radius:10px;
font-weight:bold;
}
.back:hover{
background:#d97706;
}
</style>
</head>
<body>
<div class="container">
<h2>🛌 Patient Management</h2>
<div class="cards">

<a href="addPatient.jsp" class="card">
<h1>➕</h1>
<h3>Add Patient</h3>
</a>

<a href="ViewPatientServlet" class="card">
<h1>🪟</h1>
<h3>View Patients</h3>
</a>

<a href="searchPatient.jsp" class="card">
<h1>🔍</h1>
<h3>Search Patient</h3>
</a>

</div>

<a href="DashboardServlet" class="back">
← Back to Dashboard
</a>
</div>
</body>
</html>