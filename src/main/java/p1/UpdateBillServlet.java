package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateBillServlet")
public class UpdateBillServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		BillBean bb=new BillBean();
		
		bb.setBillId(Integer.parseInt(req.getParameter("billId")));
		bb.setPatientId(Integer.parseInt(req.getParameter("patientId")));
		bb.setDoctorId(Integer.parseInt(req.getParameter("doctorId")));
		bb.setConsultationFee(Double.parseDouble(req.getParameter("consultationFee")));
		bb.setMedicineCharges(Double.parseDouble(req.getParameter("medicineCharges")));
		bb.setRoomCharges(Double.parseDouble(req.getParameter("roomCharges")));
		bb.setTotalAmount(Double.parseDouble(req.getParameter("totalAmount")));
		bb.setPaymentStatus(req.getParameter("paymentStatus"));
		
		boolean status=BillDAO.updateBill(bb);
		
		if(status) {
			res.sendRedirect("ViewBillServlet");
		}
		else {
			res.getWriter().println("<script>alert('Bill Update Failed!);location='ViewBillServlet';</script>");
		}
	}

}
