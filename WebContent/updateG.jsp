<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Ticket</title>
</head>
<body style="font-family: Arial, sans-serif; background-color: #e9f5ff; padding: 40px;">

<%
    String id = request.getParameter("id");
    String student_name = request.getParameter("student_name");
    String student_id = request.getParameter("student_id");
    String faculty = request.getParameter("faculty");
    String contact_number = request.getParameter("contact_number");
    String category = request.getParameter("category");
    String subject = request.getParameter("subject");
    String message = request.getParameter("message");
%>

<div style="max-width: 600px; margin: auto; background-color: #ffffff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.1);">

    <h2 style="text-align: center; color: #007BFF; margin-bottom: 30px;">Update Ticket</h2>

    <form action="UpdateServlet" method="post">
        <div style="margin-bottom: 15px;">
            <label>Ticket ID:</label>
            <input type="text" name="id" value="<%= id != null ? id : "" %>" readonly
                   style="width: 100%; padding: 8px; background-color: #f2f2f2; border: 1px solid #ccc; border-radius: 4px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label>Student Name:</label>
            <input type="text" name="student_name" value="<%= student_name != null ? student_name : "" %>" required
                   style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label>Student ID:</label>
            <input type="text" name="student_id" value="<%= student_id != null ? student_id : "" %>" required
                   style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label>Faculty:</label>
            <select name="faculty" required style="width: 103%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
                <option value="">-- Select Faculty --</option>
                <option value="Faculty of Computing" <%= "Faculty of Computing".equals(faculty) ? "selected" : "" %>>Faculty of Computing</option>
                <option value="Faculty of Engineering" <%= "Faculty of Engineering".equals(faculty) ? "selected" : "" %>>Faculty of Engineering</option>
                <option value="Faculty of Business" <%= "Faculty of Business".equals(faculty) ? "selected" : "" %>>Faculty of Business</option>
            </select>
        </div>

        <div style="margin-bottom: 15px;">
            <label>Contact Number:</label>
            <input type="text" name="contact_number" value="<%= contact_number != null ? contact_number : "" %>" required
                   style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
        </div>

        <div style="margin-bottom: 15px;">
            <label>Category:</label>
            <select name="category" required style="width: 103%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
                <option value="">-- Select Category --</option>
                <option value="OPP" <%= "OPP".equals(category) ? "selected" : "" %>>OPP</option>
                <option value="SE" <%= "SE".equals(category) ? "selected" : "" %>>SE</option>
                <option value="DMS" <%= "DMS".equals(category) ? "selected" : "" %>>DMS</option>
                <option value="CN" <%= "CN".equals(category) ? "selected" : "" %>>CN</option>
                <option value="OSSA" <%= "OSSA".equals(category) ? "selected" : "" %>>OSSA</option>
            </select>
        </div>

        <div style="margin-bottom: 15px;">
            <label>Subject:</label>
            <input type="text" name="subject" value="<%= subject != null ? subject : "" %>" required
                   style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px;">
        </div>

        <div style="margin-bottom: 25px;">
            <label>Message:</label>
            <textarea name="message" rows="4" required oninput="autoResize(this)"
                      style="width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; resize: none;"><%= message != null ? message : "" %></textarea>
        </div>

        <div style="text-align: center;">
            <input type="submit" value="Update Ticket"
                   style="background-color: #007BFF; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;">
            <a href="GetAllServlet">
                <button type="button"
                        style="margin-left: 10px; background-color: #6c757d; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;">
                    Cancel
                </button>
            </a>
        </div>
    </form>
</div>

<script>
function autoResize(textarea) {
    textarea.style.height = 'auto';
    textarea.style.height = textarea.scrollHeight + 'px';
}
</script>

</body>
</html>
