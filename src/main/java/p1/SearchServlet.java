package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		String type=req.getParameter("type");
		
		int id=Integer.parseInt(req.getParameter("id"));
		
		 if(type.equals("patient")) {
			 PatientBean pb=PatientDAO.getPatientById(id);
			 req.setAttribute("patient", pb);
			 RequestDispatcher rd=req.getRequestDispatcher("searchPatientResult.jsp");
			 rd.forward(req, res);
		 }
		 else if(type.equals("doctor")) {
			 DoctorBean db=DoctorDAO.getDoctorById(id);
			 req.setAttribute("doctor", db);
			 RequestDispatcher rd=req.getRequestDispatcher("searchResult.jsp");
			 rd.forward(req, res);
		 }
		 
		 else if(type.equals("appointment")) {
			 AppointmentBean ab=AppointmentDAO.getAppointmentById(id);
			 req.setAttribute("appointment", ab);
			 RequestDispatcher rd=req.getRequestDispatcher("searchAppointmentResult.jsp");
			 rd.forward(req, res);
		 }
		 
		 else if(type.equals("bill")) {
			 BillBean bb=BillDAO.getBillById(id);
			 req.setAttribute("bill", bb);
			 RequestDispatcher rd=req.getRequestDispatcher("searchBillResult.jsp");
			 rd.forward(req, res);
		 }
		 else {
			 res.getWriter().println("Invalid Search Type");
		 }
		
	}

}
