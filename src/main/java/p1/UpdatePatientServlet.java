package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdatePatientServlet")
public class UpdatePatientServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		PatientBean pb=new PatientBean();
		
		pb.setPatientId(Integer.parseInt(req.getParameter("patientId")));
		pb.setPatientName(req.getParameter("patientName"));
		pb.setAge(Integer.parseInt(req.getParameter("age")));
		pb.setGender(req.getParameter("gender"));
		pb.setDisease(req.getParameter("disease"));
		pb.setDoctorName(req.getParameter("doctorName"));
		pb.setMobile(req.getParameter("mobile"));
		pb.setAddress(req.getParameter("address"));
		
		boolean status=PatientDAO.updatePatient(pb);
		
		if(status) {
			res.sendRedirect("ViewPatientServlet");
		}
		else {
			res.getWriter().println("<script>alert('Patient Update Failed!);location='ViewPatientServlet';</script>");
		}
	}

}
