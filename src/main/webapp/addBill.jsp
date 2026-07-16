<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Bill</title>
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
<h2> Add Bill</h2>
<form action="AddBillServlet" method="post">
Bill Id<input type="number" name="billId" required>
Patient Id<input type="number" name="patientId" required>
Doctor Id<input type="number" name="doctorId" required>
Consultation Fee<input type="number" id="consultationFee" name="consultationFee" onkeyup="calculateTotal()" required>
medicine Charges<input type="number"
id="medicineCharges" name="medicineCharges"
onkeyup="calculateTotal()" required>

Room Charges<input type="number"
id="roomCharges" name="roomCharges"
onkeyup="calculateTotal()" required>

Total Amount
<input type="number" id="totalAmount" name="totalAmount" readonly>

Payment Status
<select name="paymentStatus">
<option value="paid">paid</option>
<option value="Pending">Pending</option>
</select>
<input type="submit" value="Save Bill">
</form>
<br>
<center>
<a href="billingManagement.jsp" class="back">🔙 Back to Billing Management</a>
</center>
</div>
</body>
</html>