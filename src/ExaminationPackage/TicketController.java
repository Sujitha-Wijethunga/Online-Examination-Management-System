package ExaminationPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class TicketController {
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	public static boolean insertdata(String student_name,String student_id,String faculty,String contact_number,String category,String subject,String message) {
		boolean isSuccess = false;
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "insert into ticket values(0,'" + student_name + "','" + student_id + "','" + faculty + "','" + contact_number + "','" + category + "','" + subject + "','" + message + "')";
			int rs = stmt.executeUpdate(sql);
			if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	public static List<TicketModel> getById (String Id ){
		
		int convvertedID = Integer.parseInt(Id);
		
		ArrayList <TicketModel> ticket = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from ticket where id '"+convvertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String student_name = rs.getString(2);
				String student_id = rs.getString(3);
				String faculty = rs.getString(4);
				String contact_number = rs.getString(5);
				String category = rs.getString(6);
				String subject = rs.getString(7);
				String message = rs.getString(8);
				
				TicketModel tk = new TicketModel(id,student_name,student_id,faculty,contact_number,category,subject,message);
				ticket.add(tk);
				
				
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return ticket;
	}
	
	public static List<TicketModel> getAllTicket (){
		
		ArrayList <TicketModel> tickets = new ArrayList<>();
		try {
			con = DBConnection.getConnection();
			stmt = con.createStatement();
			
			String sql = "select * from ticket" ;
			
			rs = stmt.executeQuery(sql);
			

			while(rs.next()) {
				int id = rs.getInt(1);
				String student_name = rs.getString(2);
				String student_id = rs.getString(3);
				String faculty = rs.getString(4);
				String contact_number = rs.getString(5);
				String category = rs.getString(6);
				String subject = rs.getString(7);
				String message = rs.getString(8);
				
				TicketModel tk = new TicketModel(id,student_name,student_id,faculty,contact_number,category,subject,message);
				tickets.add(tk);
				
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return tickets;
	}
	
	public static boolean updatedata(String id, String student_name, String student_id, String faculty, String contact_number,String category,String subject,String message) {
	    boolean isSuccess = false;

	    try {
	        con = DBConnection.getConnection();
	        stmt = con.createStatement();

	        String sql = "UPDATE ticket SET student_name='" + student_name + 
	                     "', student_id='" + student_id + 
	                     "', faculty='" + faculty + 
	                     "', contact_number='" + contact_number + 
	                      "', category='" + category + 
	                       "', subject='" + subject + 
	                        "', message='" + message + 
	                     "' WHERE id=" + id;

	        int rs = stmt.executeUpdate(sql);
	        if (rs > 0) {
	            isSuccess = true;
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return isSuccess;
	}
	
	public static boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		try {
			 con = DBConnection.getConnection();
		     stmt = con.createStatement();
		     String sql = "delete from ticket where id='"+convID+"'";
		     int rs = stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess = true;
				}
				else {
					isSuccess = false;
				}   

		}catch (Exception e) {
	        e.printStackTrace();
	    }
		return isSuccess;

	}


}
