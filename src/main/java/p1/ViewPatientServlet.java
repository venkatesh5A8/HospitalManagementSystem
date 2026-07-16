package p1;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ViewPatientServlet")
public class ViewPatientServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		ArrayList<PatientBean>list=PatientDAO.getAllPatients();
		
		req.setAttribute("list", list);
		
		RequestDispatcher rd=req.getRequestDispatcher("viewPatient.jsp");
		
		rd.forward(req, res);
	}
	
	protected void doPost(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		doGet(req,res);
	}
}
