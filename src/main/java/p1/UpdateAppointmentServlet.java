package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateAppointmentServlet")
public class UpdateAppointmentServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		AppointmentBean ab=new AppointmentBean();
		
		ab.setAppointmentId(Integer.parseInt(req.getParameter("appointmentId")));
		ab.setPatientId(Integer.parseInt(req.getParameter("patientId")));
		ab.setDoctorId(Integer.parseInt(req.getParameter("doctorId")));
		ab.setAppointmentDate(req.getParameter("appointmentDate"));
		ab.setAppointmentTime(req.getParameter("appointmentTime"));
		ab.setStatus(req.getParameter("status"));
		
		boolean status=AppointmentDAO.updateAppointment(ab);
		
		if(status) {
			res.sendRedirect("ViewAppointmentServlet");
		}
		else{
			res.getWriter().println("<script>alert('Appointment Update Failed!);location='ViewAppointmentServlet';</script>");

		};
	}

}
