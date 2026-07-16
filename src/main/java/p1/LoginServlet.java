package p1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet{
	
	protected void doPost(HttpServletRequest req, HttpServletResponse res)
	throws ServletException,IOException{
		
		String username=req.getParameter("username");
		String password=req.getParameter("password");
		
		AdminBean ab=AdminDAO.login(username, password);
		
		if(ab != null) {
			HttpSession session=req.getSession();
			
			session.setAttribute("admin",ab);
			
			res.sendRedirect("DashboardServlet");
		}
		else {
			
			res.getWriter().println("<h2 style='color:red;text-align:center;'>Invalid Username or password!</h2>");
			
		}
	}

}
