package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditPatientServlet")
public class EditPatientServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		// get patient id from url
		int patientId=Integer.parseInt(req.getParameter("id"));
		
		// fetch doctor detailes from database
		PatientBean pb=PatientDAO.getPatientById(patientId);
		
		// send doctor object to jsp
		req.setAttribute("patient",pb);
		
		// forward to edit jsp
		RequestDispatcher rd=req.getRequestDispatcher("editPatient.jsp");
		rd.forward(req, res);
	}

}
