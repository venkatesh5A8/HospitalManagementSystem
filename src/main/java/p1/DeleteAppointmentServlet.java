package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteAppointmentServlet")
public class DeleteAppointmentServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		int appointmentId=Integer.parseInt(req.getParameter("id"));
		
		boolean status=AppointmentDAO.deleteAppointment(appointmentId);
		
		if(status) {
			res.sendRedirect("ViewAppointmentServlet");
		}
		else {
			res.getWriter().println("<script>alter('Delete Failed!');location='ViewAppointmentServlet';</script>");
		}
	}

}
