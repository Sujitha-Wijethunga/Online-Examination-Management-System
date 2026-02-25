package ExaminationPackage;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");

        boolean isTrue = TicketController.deletedata(id);

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html><head>");
        out.println("<script src='https://cdn.jsdelivr.net/npm/sweetalert2@11'></script>");
        out.println("</head><body>");

        if (isTrue) {
            out.println("<script>");
            out.println("Swal.fire({");
            out.println("  icon: 'success',");
            out.println("  title: 'Ticket Deleted',");
            out.println("  text: 'The ticket has been deleted successfully!',");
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
            out.println("  title: 'Delete Failed',");
            out.println("  text: 'Unable to delete the ticket. Please try again.',");
            out.println("  confirmButtonColor: '#dc3545'");
            out.println("}).then(() => {");
            out.println("  window.location = 'DeleteServlet';");
            out.println("});");
            out.println("</script>");
        }

        out.println("</body></html>");
    }
}
