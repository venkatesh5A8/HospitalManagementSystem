package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchAppointmentServlet")
public class SearchAppointmentServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		int appointmentId=Integer.parseInt(req.getParameter("appointmentId"));
		
		AppointmentBean ab=AppointmentDAO.getAppointmentById(appointmentId);
		
		req.setAttribute("appointment", ab);
		
		req.getRequestDispatcher("searchAppointmentResult.jsp").forward(req, res);
	}

}
