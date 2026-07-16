package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DeleteBillServlet")
public class DeleteBillServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		int billId=Integer.parseInt(req.getParameter("id"));
		
		boolean status=BillDAO.deleteBill(billId);
		
		if(status) {
			res.sendRedirect("ViewBillServlet");
		}
		else {
			res.getWriter().println("<h2 style='color:red'>Delete Failed!</h2>");
		}
	}

}
