package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateDoctorServlet")
public class UpdateDoctorServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		DoctorBean db=new DoctorBean();
		
		db.setDoctorId(Integer.parseInt(req.getParameter("doctorId")));
		db.setDoctorName(req.getParameter("doctorName"));
		db.setSpecialization(req.getParameter("specialization"));
		db.setQualification(req.getParameter("qualification"));
		db.setExperience(Integer.parseInt(req.getParameter("experience")));
		db.setMobile(req.getParameter("mobile"));
		db.setEmail(req.getParameter("email"));
		
		boolean status=DoctorDAO.updateDoctor(db);
		
		if(status) {
			res.sendRedirect("ViewDoctorsServlet");
		}
		else {
			res.getWriter().println("<script>alert('Doctor Update Failed!);location='ViewDoctorsServlet';</script>");
		}
	}

}
