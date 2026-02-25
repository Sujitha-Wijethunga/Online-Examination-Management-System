package ExaminationPakage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/InsertServlet2")
public class InsertServlet2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String fullname= request.getParameter("fullname");
		String email= request.getParameter("email");
		int year = Integer.parseInt(request.getParameter("year"));
		String semester= request.getParameter("semester");
		String course= request.getParameter("course");
		int phonenumber = Integer.parseInt(request.getParameter("phonenumber"));
		
		
		boolean isTrue;
		
		isTrue =ExamController.insertdata(fullname, email, year, semester, course, phonenumber);
		
		if(isTrue ==true) {
		
			String alertMessage ="data insert successfully";
			response.getWriter().println("<script> alert ('"+alertMessage+"');window.location.href='GetAllServlet2'</script>");	
		}
		else {
			RequestDispatcher dis2 =request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
		
	}

}
