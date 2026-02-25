package QuestionHandler;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;




@WebServlet("/loginE")
public class LoginServletE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
		
		
		String userName  =  request.getParameter("uName");
		String passWord = request.getParameter("uPass");
		
	
		List<Admin> cusDetails = AdminDbUtilE.validate(userName, passWord);
		request.setAttribute("cusDetails",cusDetails );   //creating preconditions for redirecting data to a new page
		
		RequestDispatcher dis = request.getRequestDispatcher("AdminAccountE.jsp");   //redirecting data to a new page
		dis.forward(request, response);
	}
	
	
	public static void Validate(String userName) throws UsernameLengthE {
		
		if(userName.length() < 5) {
			
			throw new UsernameLengthE("The Username length must be more than 5 characters.");
		}
		
		
	}
	

}
