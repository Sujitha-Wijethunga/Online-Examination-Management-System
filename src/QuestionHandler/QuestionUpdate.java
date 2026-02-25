package QuestionHandler;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/update")
public class QuestionUpdate extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String id = request.getParameter("id");
		String title = request.getParameter("qName");
		String type = request.getParameter("type");
		String users = request.getParameter("users");
		String question = request.getParameter("question");
		String difficulty = request.getParameter("difficulty");
		String answer = request.getParameter("answer");
		String marks = request.getParameter("marks");
		String subject = request.getParameter("subject");
		String used = request.getParameter("used");
		
		boolean isTrue = QuestionDbUtil.updateQuestion(id, title, type, users, question, difficulty,answer,marks,subject,used);
		
		if(isTrue== true) {
			List <Question> questionDetails = QuestionDbUtil.getInsertedDetails();
			request.setAttribute("questionDetails", questionDetails);
			
			
			//List <Event> eventDetails = EventDbUtil.getEventDetails(id);
			//request.setAttribute("eventDetails", eventDetails);
					
			RequestDispatcher dis = request.getRequestDispatcher("QuestionReader.jsp");
			dis.forward(request, response);
		}
		
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("Unsuccess.jsp");
			dis2.forward(request, response);
		}
		
		
	}

}
