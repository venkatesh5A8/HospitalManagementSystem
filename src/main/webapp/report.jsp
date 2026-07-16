<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="p1.PatientBean" %>
<%@ page import="p1.DoctorBean" %>
<%@ page import="p1.AppointmentBean" %>
<%@ page import="p1.BillBean" %>

<%
ArrayList<PatientBean>patientList=(ArrayList<PatientBean>)request.getAttribute("patientList");
ArrayList<DoctorBean>doctorList=(ArrayList<DoctorBean>)request.getAttribute("doctorList");
ArrayList<AppointmentBean>appointmentList=(ArrayList<AppointmentBean>)request.getAttribute("appointmentList");
ArrayList<BillBean>billList=(ArrayList<BillBean>)request.getAttribute("billList");
double totalRevenue=(Double)request.getAttribute("totalRevenue");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Reports</title>
<style>
body{
font-family:Arial;
background:#f5f5f5;
margin:0;
padding:20px;
}
.container{
width:95%;
margin:auto;
}
h1{
text-align:center;
color:#0d6efd;
}
.card{
background:white;
padding:20px;
margin-top:20px;
border-radius:10px;
box-shadow:0px 0px 10px lightgray;
}
table{
width:100%;
border-collapse:collapse;
}
th,td{
border:1px solid gray;
padding:10px;
text-align:center;

}
th{
background:#0d6efd;
color:white;
}
.print{
background:green;
color:white;
padding:10px 20px;
border:none;
border-radius:5px;
cursor:pointer;
margin-bottom:20px;
}
.back{
background:#dc3545;
color:white;
padding:10px 20px;
text-decoration:none;
border-radius:5px;
}
</style>
</head>
<body>
<div class="container">
<h1>Hospital Management System Reports</h1>
<button class="print" onclick="window.print()">🖨️ Print Report</button>

<a href="DashboardServlet" class="back">🔙 Back to Dashboard</a>

<div class="card">
<h2>Total Revenue:
₹ <%=totalRevenue %></h2>
</div>

<div class="card">
<h2>Patient Report</h2>
<table>
<tr>
<th>Id</th>
<th>Name</th>
<th>Age</th>
<th>Gender</th>
<th>Disease</th>
<th>Doctor Name</th>
<th>Mobile</th>
<th>Address</th>
</tr>
<%
for(PatientBean pb:patientList){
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
</tr>
<%
}
%>
</table>
</div>

<div class="card">
<h2>Doctor Report</h2>
<table>
<tr>
<th>Id</th>
<th>Name</th>
<th>Specialization</th>
<th>Qualification</th>
<th>Experience</th>
<th>Mobile</th>
<th>Email</th>
</tr>
<%
for(DoctorBean db:doctorList){
%>
<tr>
<td><%=db.getDoctorId() %></td>
<td><%=db.getDoctorName() %></td>
<td><%=db.getSpecialization() %></td>
<td><%=db.getQualification() %></td>
<td><%=db.getExperience() %></td>
<td><%=db.getMobile() %></td>
<td><%=db.getEmail() %></td>
</tr>
<%
}
%>
</table>
</div>


<div class="card">
<h2>Appoint Report</h2>
<table>
<tr>
<th>Appointment Id</th>
<th>Patient Id</th>
<th>Doctor Id</th>
<th>Appointment Date</th>
<th>Appointment Time</th>
<th>Status</th>
</tr>
<%
for(AppointmentBean ab:appointmentList){
%>
<tr>
<td><%=ab.getAppointmentId() %></td>
<td><%=ab.getPatientId() %></td>
<td><%=ab.getDoctorId() %></td>
<td><%=ab.getAppointmentDate() %></td>
<td><%=ab.getAppointmentTime() %></td>
<td><%=ab.getStatus() %></td>
</tr>
<%
}
%>
</table>
</div>



<div class="card">
<h2>Bill Report</h2>
<table>
<tr>
<th>Bill Id</th>
<th>Patient Id</th>
<th>Doctor Id</th>
<th>Consultation Fee</th>
<th>Medicine Charges</th>
<th>Room Charges</th>
<th>Total Amount</th>
<th>Payment Status</th>
</tr>
<%
for(BillBean bb:billList){
%>
<tr>
<td><%=bb.getBillId() %></td>
<td><%=bb.getPatientId() %></td>
<td><%=bb.getDoctorId() %></td>
<td><%=bb.getConsultationFee() %></td>
<td><%=bb.getMedicineCharges() %></td>
<td><%=bb.getRoomCharges() %></td>
<td><%=bb.getTotalAmount() %></td>
<td><%=bb.getPaymentStatus() %></td>
</tr>
<%
}
%>
</table>
</div>

</div>
</body>
</html>