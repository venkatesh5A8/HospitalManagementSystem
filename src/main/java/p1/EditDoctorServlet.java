package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditDoctorServlet")
public class EditDoctorServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		// get doctor Id from url
		int doctorId=Integer.parseInt(req.getParameter("id"));
		
		// fetch doctor details form database
		DoctorBean db=DoctorDAO.getDoctorById(doctorId);
		
		
		// send doctor object to jsp
		req.setAttribute("doctor", db);
		
		// forward to Edit jsp
		RequestDispatcher rd=req.getRequestDispatcher("editDoctor.jsp");
		rd.forward(req, res);
	}

}
