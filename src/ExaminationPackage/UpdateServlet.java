package ExaminationPackage;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        String student_name = request.getParameter("student_name");
        String student_id = request.getParameter("student_id");
        String faculty = request.getParameter("faculty");
        String contact_number = request.getParameter("contact_number");
        String category = request.getParameter("category");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        boolean isTrue = TicketController.updatedata(id, student_name, student_id, faculty, contact_number,category,subject,message);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><head>");
        out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
        out.println("</head><body>");

        if (isTrue) {
            out.println("<script>");
            out.println("Swal.fire({");
            out.println("  icon: 'success',");
            out.println("  title: 'Ticket Updated',");
            out.println("  text: 'The ticket was updated successfully!',");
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
            out.println("  title: 'Update Failed',");
            out.println("  text: 'Unable to update the ticket. Please try again.',");
            out.println("  confirmButtonColor: '#dc3545'");
            out.println("}).then(() => {");
            out.println("  window.location = 'UpdateServlet?id=" + id + "';");
            out.println("});");
            out.println("</script>");
        }

        out.println("</body></html>");
    }
}
