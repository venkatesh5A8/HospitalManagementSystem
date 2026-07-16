package p1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class AppointmentDAO {
	
	public static boolean addAppointment(AppointmentBean ab) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("insert into appointment values(?,?,?,?,?,?)");
			
			ps.setInt(1,ab.getAppointmentId());
			ps.setInt(2,ab.getPatientId());
			ps.setInt(3,ab.getDoctorId());
			ps.setDate(4,java.sql.Date.valueOf(ab.getAppointmentDate()));
			ps.setString(5,ab.getAppointmentTime());
			ps.setString(6,ab.getStatus());
			
			status=ps.executeUpdate()>0;
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// get all appointments
	public static ArrayList<AppointmentBean>getAllAppointments(){
		ArrayList<AppointmentBean>list=new ArrayList<>();
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from appointment order by appointment_id");
			
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				AppointmentBean ab=new AppointmentBean();
				
				ab.setAppointmentId(rs.getInt("appointment_id"));
				ab.setPatientId(rs.getInt("patient_id"));
				ab.setDoctorId(rs.getInt("doctor_id"));
				ab.setAppointmentDate(rs.getString("appointment_date"));
				ab.setAppointmentTime(rs.getString("appointment_time"));
				ab.setStatus(rs.getString("status"));
				
				list.add(ab);
			}
			con.close();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	// get appointment by id
	public static AppointmentBean getAppointmentById(int appointmentId) {
		AppointmentBean ab=null;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from appointment where appointment_id=?");
			
			ps.setInt(1, appointmentId);
			
			ResultSet rs=ps.executeQuery();
			
			if(rs.next()) {
				ab=new AppointmentBean();
				ab.setAppointmentId(rs.getInt("appointment_id"));
				ab.setPatientId(rs.getInt("patient_id"));
				ab.setDoctorId(rs.getInt("doctor_id"));
				ab.setAppointmentDate(rs.getString("appointment_date"));
				ab.setAppointmentTime(rs.getString("appointment_time"));
				ab.setStatus(rs.getString("status"));
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return ab;
	}
	
	// update appointment 
	
	public static boolean updateAppointment(AppointmentBean ab) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("update appointment set patient_id=?,doctor_id=?,appointment_date=?,appointment_time=?,status=? where appointment_id=?");
			ps.setInt(1,ab.getPatientId());
			ps.setInt(2, ab.getDoctorId());
			ps.setDate(3, java.sql.Date.valueOf(ab.getAppointmentDate()));
			ps.setString(4, ab.getAppointmentTime());
			ps.setString(5, ab.getStatus());
			ps.setInt(6, ab.getAppointmentId());
			
			status=ps.executeUpdate()>0;
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	// delete  appointment
	public static boolean deleteAppointment(int appointmentId) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("delete from appointment where appointment_id=?");
			ps.setInt(1, appointmentId);
			status=ps.executeUpdate()>0;
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// get count
		public static int getAppointmentCount() {
			int count=0;
			try {
				
				Connection con=DBConnection.getConnection();
				PreparedStatement ps=con.prepareStatement
				("select count(*) from appointment");
				ResultSet rs=ps.executeQuery();
				if(rs.next()) {
					count=rs.getInt(1);
				}
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return count;
		}
}
