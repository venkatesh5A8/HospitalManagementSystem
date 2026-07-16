package p1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class BillDAO {
	
	// add bill
	public static boolean addBill(BillBean bb) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("insert into bill(bill_id,patient_id,doctor_id,consultation_fee,medicine_charges,room_charges,total_amount,payment_status)values(?,?,?,?,?,?,?,?)");
			ps.setInt(1, bb.getBillId());
			ps.setInt(2, bb.getPatientId());
			ps.setInt(3, bb.getDoctorId());
			
			ps.setDouble(4, bb.getConsultationFee());
			ps.setDouble(5,bb.getMedicineCharges());
			ps.setDouble(6, bb.getRoomCharges());
			ps.setDouble(7,	bb.getTotalAmount());
			
			ps.setString(8, bb.getPaymentStatus());
			
			status=ps.executeUpdate()>0;
					
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	//get all bills
	public static ArrayList<BillBean>getAllBills(){
		ArrayList<BillBean>list=new ArrayList<>();
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from bill order by bill_id");
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				BillBean bb=new BillBean();
				bb.setBillId(rs.getInt("bill_id"));
				bb.setPatientId(rs.getInt("patient_id"));
				bb.setDoctorId(rs.getInt("doctor_id"));
				bb.setConsultationFee(rs.getDouble("consultation_fee"));
				bb.setMedicineCharges(rs.getDouble("medicine_charges"));
				bb.setRoomCharges(rs.getDouble("room_charges"));
				bb.setTotalAmount(rs.getDouble("total_amount"));
				bb.setPaymentStatus(rs.getString("payment_status"));
				
				list.add(bb);
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return list;
	}
	
	// get bill by id
	public static BillBean getBillById(int billId) {
		BillBean bb=null;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("select * from bill where bill_id=?");
			ps.setInt(1, billId);
			ResultSet rs=ps.executeQuery();
			if(rs.next()) {
				bb=new BillBean();
				bb.setBillId(rs.getInt("bill_id"));
				bb.setPatientId(rs.getInt("patient_id"));
				bb.setDoctorId(rs.getInt("doctor_id"));
				bb.setConsultationFee(rs.getDouble("consultation_fee"));
				bb.setMedicineCharges(rs.getDouble("medicine_charges"));
				bb.setRoomCharges(rs.getDouble("room_charges"));
				bb.setTotalAmount(rs.getDouble("total_amount"));
				bb.setPaymentStatus(rs.getString("payment_status"));
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return bb;
	}
	
	// update bill
	public static boolean updateBill(BillBean bb) {
		
		boolean status=false;
		
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("update bill set patient_id=?,doctor_id=?,consultation_fee=?,medicine_charges=?,room_charges=?,total_amount=?,payment_status=? where bill_id=?");
			
			ps.setInt(1, bb.getPatientId());
			ps.setInt(2, bb.getDoctorId());
			ps.setDouble(3, bb.getConsultationFee());
			ps.setDouble(4, bb.getMedicineCharges());
			ps.setDouble(5, bb.getRoomCharges());
			ps.setDouble(6, bb.getTotalAmount());
			ps.setString(7, bb.getPaymentStatus());
			ps.setInt(8, bb.getBillId());
			status=ps.executeUpdate()>0;
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
		
	}
	
	// delete Bill
	public static boolean deleteBill(int billId) {
		boolean status=false;
		try {
			Connection con=DBConnection.getConnection();
			PreparedStatement ps=con.prepareStatement
			("delete from bill where bill_id=?");
			ps.setInt(1, billId);
			status=ps.executeUpdate()>0;
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
	// get count
		public static int getBillCount() {
			int count=0;
			try {
				
				Connection con=DBConnection.getConnection();
				PreparedStatement ps=con.prepareStatement
				("select count(*) from bill");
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
		
		// total revenue
		public static double getTotalRevenue() {
			double total=0;
			try {
				
				Connection con=DBConnection.getConnection();
				PreparedStatement ps=con.prepareStatement
				("select sum(total_amount)from bill");
				
				ResultSet rs=ps.executeQuery();
				
				if(rs.next()) {
					total=rs.getDouble(1);
				}
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return total;
		}

}
