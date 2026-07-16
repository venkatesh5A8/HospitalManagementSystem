package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchBillServlet")
public class SearchBillServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		int billId=Integer.parseInt(req.getParameter("billId"));
		
		BillBean bb=BillDAO.getBillById(billId);
		
		req.setAttribute("bill", bb);
		
		req.getRequestDispatcher("searchBillResult.jsp").
				forward(req,res);
	}

}
