package p1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class PatientDAO {
	
	public static boolean addPatient(PatientBean pb) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("insert into patient(patient_id,patient_name,age,gender,disease,doctor_name,mobile,address)values(?,?,?,?,?,?,?,?)");
			
			ps.setInt(1, pb.getPatientId());
			ps.setString(2, pb.getPatientName());
			ps.setInt(3, pb.getAge());
			ps.setString(4,pb.getGender());
			ps.setString(5, pb.getDisease());
			ps.setString(6, pb.getDoctorName());
			ps.setString(7, pb.getMobile());
			ps.setString(8, pb.getAddress());
			
			status=ps.executeUpdate()>0;
			
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// get all patients
	public static ArrayList<PatientBean>getAllPatients(){
		ArrayList<PatientBean>list=new ArrayList<>();
		
		try {
			
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from patient order by patient_id");
			
			ResultSet rs=ps.executeQuery();
			
			while(rs.next()) {
				PatientBean pb=new PatientBean();
				pb.setPatientId(rs.getInt("patient_id"));
				pb.setPatientName(rs.getString("patient_name"));
				pb.setAge(rs.getInt("age"));
				pb.setGender(rs.getString("gender"));
				pb.setDisease(rs.getString("disease"));
				pb.setDoctorName(rs.getString("doctor_name"));
				pb.setMobile(rs.getString("mobile"));
				pb.setAddress(rs.getString("address"));
				
				list.add(pb);
			}
			con.close();
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	// delete patient
	public static boolean deletePatient(int patientId) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("delete from patient where patient_id=?");
			
			ps.setInt(1, patientId);
			
			status=ps.executeUpdate()>0;
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	// get patient by id
	public static PatientBean getPatientById(int patientId) {
		PatientBean pb=new PatientBean();
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from patient where patient_id=?");
			ps.setInt(1, patientId);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				pb.setPatientId(rs.getInt("patient_id"));
				pb.setPatientName(rs.getString("patient_name"));
				pb.setAge(rs.getInt("age"));
				pb.setGender(rs.getString("gender"));
				pb.setDisease(rs.getString("disease"));
				pb.setDoctorName(rs.getString("doctor_name"));
				pb.setMobile(rs.getString("mobile"));
				pb.setAddress(rs.getString("address"));
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return pb;
	}
	
	//update patient
	public static boolean updatePatient(PatientBean pb) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("update patient set patient_name=?,age=?,gender=?,disease=?,doctor_name=?,mobile=?,address=? where patient_id=?");
			ps.setString(1, pb.getPatientName());
			ps.setInt(2, pb.getAge());
			ps.setString(3, pb.getGender());
			ps.setString(4, pb.getDisease());
			ps.setString(5,pb.getDoctorName());
			ps.setString(6, pb.getMobile());
			ps.setString(7, pb.getAddress());
			ps.setInt(8, pb.getPatientId());
			
			status=ps.executeUpdate()>0;
			
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	// get count
	public static int getPatientCount() {
		int count=0;
		try {
			
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select count(*) from patient");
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
