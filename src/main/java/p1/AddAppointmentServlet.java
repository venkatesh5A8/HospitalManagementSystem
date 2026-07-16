package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddAppointmentServlet")
public class AddAppointmentServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		AppointmentBean ab=new AppointmentBean();
		
		ab.setAppointmentId(Integer.parseInt(req.getParameter("appointmentId")));
		ab.setPatientId(Integer.parseInt(req.getParameter("patientId")));
		ab.setDoctorId(Integer.parseInt(req.getParameter("doctorId")));
		ab.setAppointmentDate(req.getParameter("appointmentDate"));
		ab.setAppointmentTime(req.getParameter("appointmentTime"));
		ab.setStatus(req.getParameter("status"));
		
		boolean status=AppointmentDAO.addAppointment(ab);
		
		if(status) {
			res.getWriter().println("<script>"+"alert('Appointment Booked Successfully');"+"location='appointmentManagement.jsp';"+"</script>");
		}
		else {
			
			res.getWriter().println("<script>"+"alert('Failed to Booked Appointment');"+"location='addAppointment.jsp';"+"</script>");
		}
	}

}
