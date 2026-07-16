package p1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class DoctorDAO {
	
	public static boolean addDoctor(DoctorBean db) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("insert into doctor(doctor_id,doctor_name,specialization,qualification,experience,mobile,email) values(?,?,?,?,?,?,?)");
			
			ps.setInt(1, db.getDoctorId());
			ps.setString(2, db.getDoctorName());
			ps.setString(3, db.getSpecialization());
			ps.setString(4, db.getQualification());
			ps.setInt(5, db.getExperience());
			ps.setString(6, db.getMobile());
			ps.setString(7, db.getEmail());
			
			status=ps.executeUpdate()>0;
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// view doctors
	public static ArrayList<DoctorBean>getAllDoctors(){
		ArrayList<DoctorBean>list=new ArrayList<>();
		try {
			
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from doctor order by doctor_id");
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				DoctorBean db=new DoctorBean();
				db.setDoctorId(rs.getInt("doctor_id"));
				db.setDoctorName(rs.getString("doctor_name"));
				db.setSpecialization(rs.getString("specialization"));
				db.setQualification(rs.getString("qualification"));
				db.setExperience(rs.getInt("experience"));
				db.setMobile(rs.getString("mobile"));
				db.setEmail(rs.getString("email"));
				
				list.add(db);
				
				
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	// delete doctor
	public static boolean deleteDoctor(int doctorId) {
		boolean status=false;
		try {
			
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("delete from doctor where doctor_id=?");
			ps.setInt(1, doctorId);
			status=ps.executeUpdate()>0;
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// get doctor by id
	public static DoctorBean getDoctorById(int doctorId) {
		DoctorBean db=new DoctorBean();
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from doctor where doctor_id=?");
			ps.setInt(1,doctorId);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				db.setDoctorId(rs.getInt("doctor_id"));
				db.setDoctorName(rs.getString("doctor_name"));
				db.setSpecialization(rs.getString("specialization"));
				db.setQualification(rs.getString("qualification"));
				db.setExperience(rs.getInt("experience"));
				db.setMobile(rs.getString("mobile"));
				db.setEmail(rs.getString("email"));
				
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return db;
	}
	
	// update doctor
	public static boolean updateDoctor(DoctorBean db) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("update doctor set doctor_name=?,specialization=?,qualification=?,experience=?,mobile=?,email=? where doctor_id=?");
			ps.setString(1, db.getDoctorName());
			ps.setString(2, db.getSpecialization());
			ps.setString(3, db.getQualification());
			ps.setInt(4, db.getExperience());
			ps.setString(5, db.getMobile());
			ps.setString(6, db.getEmail());
			ps.setInt(7, db.getDoctorId());
			
			status=ps.executeUpdate()>0;
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// search doctor by id
		public static DoctorBean searchDoctorById(int doctorId) {
			DoctorBean db=null;
			try {
				Connection con=DBConnection.getConnection();
				PreparedStatement ps=con.prepareStatement
				("select * from doctor where doctor_id=?");
				ps.setInt(1,doctorId);
				ResultSet rs=ps.executeQuery();
				if(rs.next()) {
					db=new DoctorBean();
					db.setDoctorId(rs.getInt("doctor_id"));
					db.setDoctorName(rs.getString("doctor_name"));
					db.setSpecialization(rs.getString("specialization"));
					db.setQualification(rs.getString("qualification"));
					db.setExperience(rs.getInt("experience"));
					db.setMobile(rs.getString("mobile"));
					db.setEmail(rs.getString("email"));
					
				}
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return db;
		}

		// get count
		public static int getDoctorCount() {
			int count=0;
			try {
				
				Connection con=DBConnection.getConnection();
				PreparedStatement ps=con.prepareStatement
				("select count(*) from doctor");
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
