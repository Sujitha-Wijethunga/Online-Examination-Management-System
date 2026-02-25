package onlineexamination;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Deleteservlet1")
public class Deleteservlet1 extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
   
    

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		
		 if (id == null || id.isEmpty()) {
		        response.getWriter().println("<script>alert('ID is missing'); window.location.href='Getallsavelet1';</script>");
		        return;
		    }
		
		boolean isTrue;
		isTrue=Examcontrol.deletedata(id);
		
if(isTrue==true) {
			
			
			
			String alertMessage="Data Delete Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"');window.location.href='Getallsavelet1'</script>");
					
		}
		
		else {
			
			List<Exammodel> examdetails=Examcontrol.getById(id);
			request.setAttribute("examdetails", examdetails);
			
			RequestDispatcher dis2=request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
	
	}

}
