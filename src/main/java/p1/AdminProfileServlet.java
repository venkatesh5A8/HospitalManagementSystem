package p1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminProfileServlet")
public class AdminProfileServlet extends HttpServlet{
	
	protected void doGet(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		HttpSession session=req.getSession(false);
		
		if(session == null || session.getAttribute("username")==null) {
			res.sendRedirect("login.jsp");
			return;
		}
		
		String username=(String)session.getAttribute("username");
		
		AdminBean ab=AdminDAO.getAdminByUsername(username);
		
		req.setAttribute("admin", ab);
		
		RequestDispatcher rd=req.getRequestDispatcher("profile.jsp");
		rd.forward(req, res);
	}
	
	protected void doPost(HttpServletRequest req,HttpServletResponse res)
	throws ServletException,IOException{
		
		doGet(req,res);
	}

}
