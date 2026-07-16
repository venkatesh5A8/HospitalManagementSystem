package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditAppointmentServlet")
public class EditAppointmentServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		int appointmentId=Integer.parseInt(req.getParameter("id"));
		
		AppointmentBean ab=AppointmentDAO.getAppointmentById(appointmentId);
		
		req.setAttribute("appointment", ab);
		
		RequestDispatcher rd=req.getRequestDispatcher("editAppointment.jsp");
		
		rd.forward(req,res);
	}

}
