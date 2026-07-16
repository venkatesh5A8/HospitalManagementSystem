package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteDoctorServlet")
public class DeleteDoctorServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		int doctorId=Integer.parseInt(req.getParameter("id"));
		boolean status=DoctorDAO.deleteDoctor(doctorId);
		if(status) {
			res.sendRedirect("ViewDoctorsServlet");
		}
		else {
			res.getWriter().println("<script>alter('Delete Failed!');location='ViewDoctorsServlet';</script>");
		}
	}

}
