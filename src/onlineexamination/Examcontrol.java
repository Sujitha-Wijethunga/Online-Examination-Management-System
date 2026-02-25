package onlineexamination;

import java.sql.Connection;
import java.sql.Date;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class Examcontrol {
	
	//DB connection
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs=null;
	
	//Insert data function
	
	public static boolean insertdata(String course, String subjectcode, String subject, LocalDate date, LocalTime starttime,
			LocalTime endtime, String location, String instructor, String examtype, String batch) {
		
		boolean isSuccess=false;
		try {
			//DB CONNECTION CALL
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			//SQL query
			
			String sql = "INSERT INTO timetable (course,subjectcode, subject, date, starttime, endtime, location, instructor, examtype, batch) " +
		             "VALUES ('" + course + "', '" + subjectcode + "', '" + subject + "', '" + date + "', '" 
		             + starttime + "', '" + endtime + "', '" + location + "', '" + instructor + "', '" 
		             + examtype + "', '" + batch + "')";

			
			int rs=stmt.executeUpdate(sql);
			if(rs>0) {
				isSuccess=true;
			}
			else {
				isSuccess=false;
			}

		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return isSuccess;
	}
	//GetById
	public static List<Exammodel>getById(String Id){
		
		int convertedID=Integer.parseInt(Id);
		
		ArrayList <Exammodel> ex= new ArrayList<>();
		
		try {
			//DB COnnection
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "SELECT * FROM timetable WHERE id = " + convertedID ;

			
			rs=stmt.executeQuery(sql);
			
			while (rs.next()) {
				int id=rs.getInt(1);
				String course=rs.getString(2);
				String subjectcode = rs.getString(3);
				String subject = rs.getString(4);
				Date date = rs.getDate(5);
				Time starttime = rs.getTime(6);
				Time endtime = rs.getTime(7);
				String location = rs.getString(8);
				String instructor = rs.getString(9);
				String examtype = rs.getString(10);
				String batch = rs.getString(11);
				
				Exammodel em = new Exammodel(id,course,subjectcode, subject, date, starttime, endtime, location, instructor, examtype, batch);
				ex.add(em);

			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return ex;
		
	}

	//GetAll Data
	public static List<Exammodel>getAllexam(){
		
		ArrayList <Exammodel> exs= new ArrayList<>();
		
		try {
			//DB COnnection
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql ="select * from timetable";
			
			rs=stmt.executeQuery(sql);
			
			while (rs.next()) {
				int id=rs.getInt(1);
				String course=rs.getString(2);
				String subjectcode = rs.getString(3);
				String subject = rs.getString(4);
				Date date = rs.getDate(5);
				Time starttime = rs.getTime(6);
				Time endtime = rs.getTime(7);
				String location = rs.getString(8);
				String instructor = rs.getString(9);
				String examtype = rs.getString(10);
				String batch = rs.getString(11);
				
				Exammodel em = new Exammodel(id,course,subjectcode, subject, date, starttime, endtime, location, instructor, examtype, batch);
				exs.add(em);

			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		return exs;
		
	}
	
	//Update Data
	 public static boolean updatedata(String id,String course, String subjectcode, String subject, LocalDate date, LocalTime starttime,
				LocalTime endtime, String location, String instructor, String examtype, String batch) {
		 
		 try {
			//DB COnnection
				con=DBconnection.getConnection();
				stmt=con.createStatement();
				
				//SQL Query
				
				String sql = "UPDATE timetable SET course='" + course + "', subjectcode='" + subjectcode + "', subject='" + subject + "', date='" + date + "', starttime='" + starttime + "', endtime='" + endtime + "', location='" + location + "', instructor='" + instructor + "', examtype='" + examtype + "', batch='" + batch + "' WHERE id=" + id;

				int rs=stmt.executeUpdate(sql);
				
				if(rs>0) {
					isSuccess=true;
				}
				else {
					isSuccess=false;
				}

		 }
		 catch(Exception e) {
			 e.printStackTrace();
		 }
		 return isSuccess;
	 }
	//Delete Data
	 
	 public static boolean deletedata(String id) {
		 
		 int convID=Integer.parseInt(id);
		 
		 try {
				//DB COnnection
					con=DBconnection.getConnection();
					stmt=con.createStatement();
					
					
					
					String sql = "DELETE from timetable where id='" + convID + "'";

					int rs=stmt.executeUpdate(sql);
					
					if(rs>0) {
						isSuccess=true;
					}
					else {
						isSuccess=false;
					}

			 }
			 catch(Exception e) {
				 e.printStackTrace();
			 }
		 
		 return isSuccess;
	 }
	 
}
