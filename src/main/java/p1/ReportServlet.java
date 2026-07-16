package p1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ReportServlet")
public class ReportServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		ArrayList<PatientBean>patientList=PatientDAO.getAllPatients();
		ArrayList<DoctorBean>doctorList=DoctorDAO.getAllDoctors();
		ArrayList<AppointmentBean>appointmentList=AppointmentDAO.getAllAppointments();
		ArrayList<BillBean>billList=BillDAO.getAllBills();
		
		double totalRevenue=BillDAO.getTotalRevenue();
		
		req.setAttribute("patientList", patientList);
		req.setAttribute("doctorList", doctorList);
		req.setAttribute("appointmentList", appointmentList);
		req.setAttribute("billList", billList);
		req.setAttribute("totalRevenue", totalRevenue);
		
		RequestDispatcher rd=req.getRequestDispatcher("report.jsp");
		rd.forward(req, res);
	}

}
