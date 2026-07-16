package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AddDoctorServlet")
public class AddDoctorServlet extends HttpServlet{
	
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
		
		boolean status=DoctorDAO.addDoctor(db);
		
		if(status) {
			res.getWriter().println("<script>alert('Docter Added Successfully');location='doctorManagement.jsp';</script>");
			
		}
		else {
			res.getWriter().println("<script>alert('Failed to Add Doctor);location='doctorManagement.jsp';</script>");
		}
	}

}
