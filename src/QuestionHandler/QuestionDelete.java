package QuestionHandler;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/delete")
public class QuestionDelete extends HttpServlet {
	private static final long serialVersionUID = 1L;


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String id = request.getParameter("id");
		boolean isTrue = QuestionDbUtil.deleteQuestion(id);
		
		if(isTrue == true) {
			
			List <Question> questionDetails = QuestionDbUtil.getInsertedDetails();
			request.setAttribute("questionDetails", questionDetails);
			
			RequestDispatcher rd = request.getRequestDispatcher("QuestionReader.jsp");
			rd.forward(request, response);
		}
		
		else {
			
//			List<Customer> cusDetails = customerDBUtil.getCustomerDetails(id);
//			request.setAttribute("cusDetails", cusDetails);
			
			RequestDispatcher rd2 = request.getRequestDispatcher("Unsuccess.jsp");
			rd2.forward(request, response);
		}
		
	}

}
