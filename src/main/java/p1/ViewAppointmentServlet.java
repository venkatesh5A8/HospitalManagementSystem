package p1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewAppointmentServlet")
public class ViewAppointmentServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		ArrayList<AppointmentBean>list=AppointmentDAO.getAllAppointments();
		
		req.setAttribute("appointmentList", list);
		
		RequestDispatcher rd=req.getRequestDispatcher("viewAppointment.jsp");
		rd.forward(req, res);
	}
	protected void doPost(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		doGet(req,res);
	}

}
