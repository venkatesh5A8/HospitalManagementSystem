<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="p1.BillBean" %>
<%
BillBean bb=(BillBean)request.getAttribute("bill");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Doctor</title>
<style>
body{
font-family:Arial;
background:#f4f4f4;
}
.container{
width:500px;
margin:30px auto;
background:white;
padding:25px;
border-radius:10px;
box-shadow:0px 0px 10px gray;
}

h2{
text-align:center;
color:#0066cc;
}

input,select{
width:100%;
padding:10px;
margin-top:8px;
margin-bottom:15px;
box-sizing:border-box;
}
input[type=submit]{
background:#28a745;
color:white;
border:none;
cursor:pointer;
font-size:16px;
}
input[type=submit]:hover{
background:#218838;
}
a{
text-decoration:none;
text-align:center;
}
</style>
<script>
function calculateTotal(){
	
	var c=parseFloat(document.getElementById("consultationFee").value)||0;
	var m=parseFloat(document.getElementById("medicineCharges").value)||0;
	var r=parseFloat(document.getElementById("roomCharges").value)||0;
	document.getElementById("totalAmount").value=c+m+r;
}
</script>
</head>
<body>
<div class="container">
<h2>Edit Bill</h2>
<form action="UpdateBillServlet" method="post">
Bill Id<input type="number" name="billId" value="<%=bb.getBillId()%>"required>
Patient Id<input type="number" name="patientId" value="<%=bb.getPatientId()%>"required>
Doctor Id<input type="number" name="doctorId" value="<%=bb.getDoctorId()%>"required>
Consultation Fee<input type="number" id="consultationFee" name="consultationFee" onkeyup="calculateTotal()" value="<%=bb.getConsultationFee()%>"required>
medicine Charges<input type="number"
id="medicineCharges" name="medicineCharges"
onkeyup="calculateTotal()" value="<%=bb.getMedicineCharges()%>"required>

Room Charges<input type="number"
id="roomCharges" name="roomCharges"
onkeyup="calculateTotal()" value="<%=bb.getRoomCharges()%>"required>

Total Amount
<input type="number" id="totalAmount" name="totalAmount" value="<%=bb.getTotalAmount()%>"readonly>

Payment Status
<select name="paymentStatus" value="<%=bb.getPaymentStatus()%>">
<option value="paid">paid</option>
<option value="Pending">Pending</option>
</select>
<input type="submit" value="Update Bill">
</form>
<center>
<a href="ViewBillServlet" class="back">🔙 Back to View Bills</a>
</center>
</div>
</body>
</html>