package ExaminationPakage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServlet2")
public class UpdateServlet2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
 

	
	

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String studentid = request.getParameter("studentid");
	    String fullname = request.getParameter("fullname");
	    String email = request.getParameter("email");
	    int year = Integer.parseInt(request.getParameter("year"));
	    String semester = request.getParameter("semester");
	    String course = request.getParameter("course");
	    int phonenumber = Integer.parseInt(request.getParameter("phonenumber"));
	    
	    boolean isTrue;
	    isTrue= ExamController.updatedata(studentid, fullname, email, year, semester, course, phonenumber);
	    
	    if(isTrue) {
	       
	        List<ExamModel> examdetails = ExamController.getById(studentid);
	        request.setAttribute("examdetails", examdetails);
	        
	       
	        String alertMessage = "Data updated successfully!";
	        response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='GetAllServlet2';</script>");
	    } else {
	        
	    	
	        RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
	        dispatcher.forward(request, response);
	    }
	}


}
