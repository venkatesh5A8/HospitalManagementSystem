<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.BillBean,java.util.ArrayList,p1.BillDAO" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Bills</title>
<style>
body{
margin:0;
font-family:Arial,sans-serif;
background:linear-gradient(135deg,#4facfe,#00f2fe);
min-height:100vh;
}
.container{
width:95%;
margin:40px auto;
}
h2{
color:white;
text-align:center;
margin-bottom:25px;
}
table{
width:100%;
border-collapse:collapse;
background:white;
margin:auto;
border:1px solid #333;
overflow:hidden;
}
th{
background:#007bff;
color:white;
padding:12px;
margin:1px sloid #333;
}
td{
padding:12px;
text-align:center;

}
tr:nth-child(even){
background:#f2f2f2;
}
.edit{
background:orange;
color:white;
padding:8px 15px;
text-decoration:none;
border-radius:5px;
}
.edit:hover{
background:#15803d;
}
.delete{
background:red;
color:white;
padding:8px 15px;
text-decoration:none;
border-radius:5px;
}
.delete:hover{
background:#b91c1c;
}
.back{
display:inline-block;
margin-top:25px;
background:green;
color:white;
padding:12px 25px;
text-decoration:none;
border-radius:6px;
}
.back:hover{
background:pale green;
}
</style>
</head>
<body>
<div class="conatiner">
<h2>View Bills</h2>
<table border="1">
<tr>
<th>Bill Id</th>
<th>Patient Id</th>
<th>Doctor Id</th>
<th>Consultation Fee</th>
<th>Medicine charges</th>
<th>Room Charges</th>
<th>Total Amount</th>
<th>Payment Status</th>
<th>Edit</th>
<th>Delete</th>
</tr>
<%
ArrayList<BillBean>list=(ArrayList<BillBean>)request.getAttribute("list");
if(list != null){
	
for(BillBean bb:list){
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
<td>
<a href="EditBillServlet?id=<%=bb.getBillId() %>"class="edit"> Edit</a>
</td>

<td><a href="DeleteBillServlet?id=<%=bb.getBillId() %>"class="delete" onclick="return confirm('Are you sure to delete this Bill')">Delete</a></td>
</tr>
<%
}
}
%>
</tr>
</table>
<center>
<a href="billingManagement.jsp" class="back">🔙 Back to Bill Management</a>
</center>
</div>
</body>
</html>