package QuestionHandler;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/AdminUpdateE")
public class AdminUpdateE extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String id = request.getParameter("cusID");
		String name = request.getParameter("name");
		String phone = request.getParameter("phone");
		String email = request.getParameter("mail");
		String userName = request.getParameter("uName");
		String passWord = request.getParameter("psw");
		
		boolean isTrue = AdminDbUtilE.updateCustomer(id, name, phone, email, userName, passWord);
		
		if(isTrue== true) {
			
			List <Admin> cusDetails = AdminDbUtilE.getCustomerDetails(id);
			request.setAttribute("cusDetails", cusDetails);
					
			RequestDispatcher dis = request.getRequestDispatcher("AdminAccountE.jsp");
			dis.forward(request, response);
		}
		
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("Unsuccess.jsp");
			dis2.forward(request, response);
		}

		
	}
	

}
