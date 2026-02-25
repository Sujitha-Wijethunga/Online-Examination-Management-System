package QuestionHandler;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/insert")
public class QuestionInsert extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String title = request.getParameter("qName");   //Catching form details
		String type = request.getParameter("type");
		String target = request.getParameter("users");
		String question = request.getParameter("question");
		String difficulty = request.getParameter("difficulty");
		String answer = request.getParameter("answer");
		String marks = request.getParameter("marks");
		String subject = request.getParameter("subject");
		String used = request.getParameter("used");
		
		try {
			Validate(title);
		
		boolean isTrue = QuestionDbUtil.insertQuestion(title, type, target, question,difficulty,answer,marks,subject,used);
		
		
		if(isTrue == true) {
			
			//navigate to another jsp page
			
			List <Question> questionDetails = QuestionDbUtil.getInsertedDetails();
			request.setAttribute("questionDetails", questionDetails);
			
			RequestDispatcher rd = request.getRequestDispatcher("QuestionReader.jsp");
			
			rd.forward(request, response);
		}
		else {
			RequestDispatcher rd2 = request.getRequestDispatcher("Unseccess.jsp");
			rd2.forward(request, response);
		}
		
		}
		catch(TitleLength e) {
			request.setAttribute("errorMessage", e.getMessage());
			RequestDispatcher dis = request.getRequestDispatcher("AddQuestion.jsp");
			dis.forward(request,response);
		}
		
		
	}
	
	
	public static void Validate(String title) throws TitleLength{
		
		if(title.length()<5) {
			throw new TitleLength("The question title length should be greater than 5 letters.");
		}
		
	}

}
