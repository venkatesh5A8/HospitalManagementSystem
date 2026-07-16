package p1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewDoctorsServlet")
public class ViewDoctorsServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		ArrayList<DoctorBean>list=DoctorDAO.getAllDoctors();
		req.setAttribute("list",list);
		RequestDispatcher rd=req.getRequestDispatcher("viewDoctors.jsp");
		rd.forward(req, res);
	}

}
