package p1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminDAO {
	
	public static AdminBean login(String username,String password) {
		AdminBean ab=null;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from admin where username=? and password=?");
			ps.setString(1, username);
			ps.setString(2, password);
			
			ResultSet rs=ps.executeQuery();
			
			if(rs.next()) {
				ab=new AdminBean();
				
				ab.setUsername(rs.getString("username"));
				ab.setPassword(rs.getString("password"));
				
				
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return ab;
	}

	// get Admin by using username
	
		
		public static AdminBean getAdminByUsername(String username) {
			AdminBean ab=null;
			try {
				Connection con=DBConnection.getConnection();
				PreparedStatement ps=con.prepareStatement
				("select * from admin where username=?");
				ps.setString(1, username);
				
				
				ResultSet rs=ps.executeQuery();
				
				if(rs.next()) {
					ab=new AdminBean();
					
					ab.setUsername(rs.getString("username"));
					ab.setName(rs.getString("name"));
					ab.setEmail(rs.getString("email"));
					ab.setMobile(rs.getString("mobile"));
					
					
				}
				con.close();
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return ab;
		}
}
