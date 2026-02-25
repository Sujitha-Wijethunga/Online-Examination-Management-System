package QuestionHandler;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import QuestionHandler.Question;
import QuestionHandler.DBConnect;

public class QuestionDbUtil {
	
	
	public static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	
	public static boolean insertQuestion(String title,String type,String target,String question,String difficulty,String answer,String marks,String subject,String used) {
		
		boolean isSuccess = false;
		
		try{
			
			con = DBConnect.getConenction();
			stmt = con.createStatement();
			
			String sql = "INSERT INTO questions VALUES (0,'"+title+"','"+type+"','"+target+"','"+question+"','"+difficulty+"','"+answer+"','"+marks+"','"+subject+"','"+used+"')";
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
	
	public static boolean updateQuestion(String id,String title,String type,String users,String question,String difficulty,String answer,String marks,String subject,String used) {
					
		int convertedID = Integer.parseInt(id);
		
					try {
						
						con = DBConnect.getConenction();
						stmt = con.createStatement();
						String sql = "UPDATE questions set Title='"+title+"',Type='"+type+"',TargetUsers='"+users+"',Question='"+question+"',Difficulty='"+difficulty+"',"
								+ "Answer='"+answer+"',Marks='"+marks+"',Subject='"+subject+"',Used='"+used+"' WHERE qID='"+convertedID+"'";
						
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
			
	
	
	//Retrieve inserted data
	
	
	//Retrieving inserted data
	
			public static List<Question> getInsertedDetails(){
				
//				int convertedID = Integer.parseInt(id);
				
				ArrayList<Question> question = new ArrayList<>();
			
			
			try {
				
				con = DBConnect.getConenction();
				stmt = con.createStatement();
				String sql = "SELECT * FROM questions ";  //WHERE Title ='"+title2+"'"
				rs = stmt.executeQuery(sql);
				
				while(rs.next()) {  //next() will return a boolean value
					
					int Id = rs.getInt(1);
					String title = rs.getString(2);
					String type = rs.getString(3);
					String users = rs.getString(4);
					String quest = rs.getString(5);
					String difficulty = rs.getString(6);
					String answer = rs.getString(7);
					String marks = rs.getString(8);
					String subject = rs.getString(9);
					String used = rs.getString(10);
					
					Question c = new Question(Id,title,type,users,quest,difficulty,answer,marks,subject,used);
					
					question.add(c);
					
				}
				
			}
			
			catch(Exception e) {
				e.printStackTrace();
			}
			
			return question;
			
			}
			
			
		//Delete Question
			
			public static boolean deleteQuestion(String id) {
				
				int convertedID = Integer.parseInt(id);
						
				try {
							
					con = DBConnect.getConenction();
					stmt = con.createStatement();
							
					String sql = "DELETE FROM questions WHERE qID='"+convertedID+"'";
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
