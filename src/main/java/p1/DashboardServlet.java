package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		int patientCount=PatientDAO.getPatientCount();
		int doctorCount=DoctorDAO.getDoctorCount();
		int appointmentCount=AppointmentDAO.getAppointmentCount();
		int billCount=BillDAO.getBillCount();
		double totalRevenue=BillDAO.getTotalRevenue();
		
		req.setAttribute("patientCount", patientCount);
		req.setAttribute("doctorCount", doctorCount);
		req.setAttribute("appointmentCount",appointmentCount);
		req.setAttribute("billCount", billCount);
		req.setAttribute("totalRevenue", totalRevenue);
		
		RequestDispatcher rd=req.getRequestDispatcher("dashboard.jsp");
		rd.forward(req, res);
	}

}
