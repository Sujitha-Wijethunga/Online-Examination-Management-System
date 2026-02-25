package onlineexamination;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalTime;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Insertservlet1")
public class Insertservlet1 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String course = request.getParameter("course");
		String subjectcode = request.getParameter("subjectcode");
		String subject = request.getParameter("subject");
		LocalDate date = LocalDate.parse(request.getParameter("date"));
		LocalTime starttime = LocalTime.parse(request.getParameter("starttime"));
		LocalTime endtime = LocalTime.parse(request.getParameter("endtime"));
		String location = request.getParameter("location");
		String instructor = request.getParameter("instructor");
		String examtype = request.getParameter("examtype");
		String batch = request.getParameter("batch");
		
		boolean isTrue;
		
		isTrue=Examcontrol.insertdata(course,subjectcode, subject, date, starttime, endtime, location, instructor, examtype, batch);
		
		if(isTrue==true) {
			String alertMessage="Data Insert Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"');window.location.href='Getallsavelet1'</script>");
					
		}
		
		else {
			RequestDispatcher dis2=request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}

	}

}
