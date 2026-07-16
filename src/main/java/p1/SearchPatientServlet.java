package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchPatientServlet")
public class SearchPatientServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		int patientId=Integer.parseInt(req.getParameter("patientId"));
		
		PatientBean pb=PatientDAO.getPatientById(patientId);
		
		req.setAttribute("patient", pb);
		
		req.getRequestDispatcher("searchPatientResult.jsp").
		forward(req,res);
				
	}

}
