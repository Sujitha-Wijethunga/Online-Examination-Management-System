package QuestionHandler;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.mysql.jdbc.Connection;
import com.mysql.jdbc.Statement;

public class AdminDbUtilE {
	public static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;

	public static List<Admin> validate(String userName, String passWord){
		
		ArrayList<Admin> cus = new ArrayList<>();
		
		//Create database connection
		
		try {
			
			con = (Connection) DBConnect.getConenction();
			stmt = (Statement) con.createStatement();
			
			String sql = "SELECT * FROM admin WHERE  userName ='"+userName+"' AND passWord = '"+passWord+"' ";
			rs = stmt.executeQuery(sql);
			
			if(rs.next()) {
				
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String phone = rs.getString(4); 
				String user2 = rs.getString(5);
				String pass2 = rs.getString(6);
				
				Admin admin = new Admin(id,name,email,phone,user2,pass2);
				
				cus.add(admin);  //Adding customer to the arrayList
			}
			
		}
		
		catch(Exception e) {
			e.printStackTrace();
		}
		
		
		//Validate
		
		
		return cus;
	}
	
	//Inserting Data
	
		public static boolean insertCustomer(String name,String email,String phone,String userName,String passWrd) {
			
			boolean isSuccess = false;
			
			
			
			//create connection
			
			try{
				
				con = (Connection) DBConnect.getConenction();
				stmt = (Statement) con.createStatement();
				
				String sql = "INSERT INTO admin VALUES (0,'"+name+"','"+email+"','"+phone+"','"+userName+"','"+passWrd+"')";
				int rs = stmt.executeUpdate(sql);
				
				if(rs > 0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
				
				
			}
			
			catch(Exception e) {
				e.printStackTrace();
			}
			
			return isSuccess;
		}
		
		//Update Data
		
		public static boolean updateCustomer(String id,String name,String phone,String email,String userName,String passwrd) {
			
			try {
				
				con = (Connection) DBConnect.getConenction();
				stmt = (Statement) con.createStatement();
				String sql = "UPDATE admin set name='"+name+"',email='"+email+"',phone='"+phone+"',userName='"+userName+"',passWord='"+passwrd+"' WHERE id='"+id+"'";
				
				int rs = stmt.executeUpdate(sql);   //returning 0 or 1
				
				if(rs>0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
				
			}
			
			catch(Exception e) {
				e.printStackTrace();
			}
			
			return isSuccess;
		}
		
		//Retreiving data
		
		public static List<Admin> getCustomerDetails(String id){
			
			int convertedID = Integer.parseInt(id);
			
			ArrayList<Admin> cus = new ArrayList<>();
		
		
		try {
			
			con = (Connection) DBConnect.getConenction();
			stmt = (Statement) con.createStatement();
			String sql = "SELECT * FROM admin WHERE id='"+convertedID+"'";
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {  //next() will return a boolean value
				
				int Id = rs.getInt(1);
				String name = rs.getString(2);
				String email = rs.getString(3);
				String phone = rs.getString(4);
				String userName = rs.getString(5);
				String passWord = rs.getString(6);
				
				Admin c = new Admin(Id,name,email,phone,userName,passWord);
				
				cus.add(c);
				
			}
			
		}
		
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return cus;
		
		}
		
		
		//Deleting account
		
		public static boolean deleteCustomer(String id) {
			
			int convertedID = Integer.parseInt(id);
			
			try {
				
				con = (Connection) DBConnect.getConenction();
				stmt = (Statement) con.createStatement();
				
				String sql = "DELETE FROM admin WHERE id='"+convertedID+"'";
				int rs = stmt.executeUpdate(sql);   //returning 1 or 0
				
				
				if(rs>0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}
				
			}
			
			catch(Exception e) {
				e.printStackTrace();
			}
			
			return isSuccess;
		}


}
