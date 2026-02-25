package ExaminationPackage;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/InsertServlet")
public class InsertServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String student_name = request.getParameter("student_name");
        String student_id = request.getParameter("student_id");
        String faculty = request.getParameter("faculty");
        String contact_number = request.getParameter("contact_number");
        String category = request.getParameter("category");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        boolean isTrue = TicketController.insertdata(student_name, student_id, faculty,contact_number,category,subject,message);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><head>");
        out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
        out.println("</head><body>");
        
        

        if (isTrue) {
            out.println("<script>");
            out.println("Swal.fire({");
            out.println("  icon: 'success',");
            out.println("  title: 'Ticket Created',");
            out.println("  text: 'Your ticket has been submitted successfully!',");
            out.println("  timer: 2500,");
            out.println("  showConfirmButton: false,");
            out.println("  timerProgressBar: true");
            out.println("}).then(() => {");
            out.println("  window.location = 'GetAllServlet';");
            out.println("});");
            out.println("</script>");
        } else {
            out.println("<script>");
            out.println("Swal.fire({");
            out.println("  icon: 'error',");
            out.println("  title: 'Insert Failed',");
            out.println("  text: 'Unable to insert the ticket. Please try again.',");
            out.println("  confirmButtonColor: '#dc3545'");
            out.println("}).then(() => {");
            out.println("  window.location = 'InsertServlet';");
            out.println("});");
            out.println("</script>");
        }

        out.println("</body></html>");
    }
}
