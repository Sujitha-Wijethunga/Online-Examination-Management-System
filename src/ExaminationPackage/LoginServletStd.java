package ExaminationPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/LoginServletStd")
public class LoginServletStd extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String userName  =  request.getParameter("uName");
		String passWord = request.getParameter("uPass");
		
		try {
			List<Student> cusDetails = studentDBUtil.validate(userName, passWord);
			request.setAttribute("cusDetails",cusDetails );   //creating preconditions for redirecting data to a new page
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		
		RequestDispatcher dis = request.getRequestDispatcher("StudentAccount.jsp");   //redirecting data to a new page
		dis.forward(request, response);
	}

		
	

}
