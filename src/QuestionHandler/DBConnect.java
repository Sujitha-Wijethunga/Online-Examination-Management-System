package QuestionHandler;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {
	
	private static String url = "jdbc:mysql://localhost:3306/onlineexam";
	private static String userName = "root";
	private static String passWord = "Kalee#133";
	private static Connection con;
	
	public static Connection getConenction() {
		
		try {
			
			Class.forName("com.mysql.jdbc.Driver");
			
			con = DriverManager.getConnection(url,userName,passWord);
		}
		
		catch(Exception e) {
			System.out.println("Database Connection is not success.");
		}
		
		return con;
		
	}

}
