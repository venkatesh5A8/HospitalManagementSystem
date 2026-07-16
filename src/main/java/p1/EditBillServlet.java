package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EditBillServlet")
public class EditBillServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		int billId=Integer.parseInt(req.getParameter("id"));
		
		BillBean bb=BillDAO.getBillById(billId);
		
		req.setAttribute("bill", bb);
		
		RequestDispatcher rd=req.getRequestDispatcher("editBill.jsp");
		rd.forward(req, res);
	}

}
