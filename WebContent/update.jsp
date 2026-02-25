<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Page</title>
    <link rel="stylesheet" type="text/css" href="Styles/Malith/registerUpdate.css">
</head>
<body>

<%
    String studentid = request.getParameter("studentid");
    String fullname = request.getParameter("fullname");
    String email = request.getParameter("email");
    int year = Integer.parseInt(request.getParameter("year"));
    String semester = request.getParameter("semester");
    String course = request.getParameter("course");
    int phonenumber = Integer.parseInt(request.getParameter("phonenumber"));
%>

<form action="UpdateServlet2" method="post">
    <h2>Update Student Information</h2>

    <label for="studentid">Student ID:</label>
    <input type="text" id="studentid" name="studentid" value="<%=studentid%>" readonly>

    <label for="fullname">Full Name:</label>
    <input type="text" id="fullname" name="fullname" value="<%=fullname%>" required>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" value="<%=email%>" required>

    <label for="year">Year:</label>
    <input type="number" id="year" name="year" value="<%=year%>" required>

    <label for="semester">Semester:</label>
    <input type="text" id="semester" name="semester" value="<%=semester%>" required>

    <label for="course">Course:</label>
    <input type="text" id="course" name="course" value="<%=course%>" required>

    <label for="phonenumber">Phone Number:</label>
    <input type="tel" id="phonenumber" name="phonenumber" value="<%=phonenumber%>" required>

    <input type="submit" value="Update">
</form>

</body>
</html>
