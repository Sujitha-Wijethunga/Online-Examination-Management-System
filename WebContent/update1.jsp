<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate, java.time.LocalTime" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Page</title>
<link rel="stylesheet" type="text/css" href="./Styles/Sujitha/updatestyle.css">
</head>
<body>
<%
    String id = request.getParameter("id");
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
%>

<form action="Updateservlet1" method="post">

    <!-- ID (Readonly) -->
    <label for="id">ID:</label>
    <input type="text" name="id" id="id" value="<%= id %>" readonly><br><br>

    <!-- Course -->
    <label for="course">Course:</label>
    <select name="course" id="course" required>
        <option value="">-- Select Course --</option>
        <option value="Software Engineering" <%= "Software Engineering".equals(course) ? "selected" : "" %>>Software Engineering</option>
    </select><br><br>

    <!-- Subject Code -->
    <label for="subjectcode">Subject Code:</label>
    <select name="subjectcode" id="subjectcode" required onchange="autoSelectSubject()">
        <option value="">-- Select Subject Code --</option>
        <option value="IT2020" <%= "IT2020".equals(subjectcode) ? "selected" : "" %>>IT2020</option>
        <option value="IT2030" <%= "IT2030".equals(subjectcode) ? "selected" : "" %>>IT2030</option>
        <option value="IT2040" <%= "IT2040".equals(subjectcode) ? "selected" : "" %>>IT2040</option>
        <option value="IT2050" <%= "IT2050".equals(subjectcode) ? "selected" : "" %>>IT2050</option>
        <option value="IT2060" <%= "IT2060".equals(subjectcode) ? "selected" : "" %>>IT2060</option>
    </select><br><br>

    <!-- Subject -->
    <label for="subject">Subject:</label>
    <select name="subject" id="subject" required>
        <option value="">-- Select Subject --</option>
        <option value="Software Engineering" <%= "Software Engineering".equals(subject) ? "selected" : "" %>>Software Engineering</option>
        <option value="Object Oriented Programming" <%= "Object Oriented Programming".equals(subject) ? "selected" : "" %>>Object Oriented Programming</option>
        <option value="Database Management Systems" <%= "Database Management Systems".equals(subject) ? "selected" : "" %>>Database Management Systems</option>
        <option value="Computer Networks" <%= "Computer Networks".equals(subject) ? "selected" : "" %>>Computer Networks</option>
        <option value="Operating Systems and System Administration" <%= "Operating Systems and System Administration".equals(subject) ? "selected" : "" %>>Operating Systems and System Administration</option>
    </select><br><br>

    <!-- Date -->
    <label for="date">Exam Date:</label>
    <input type="date" name="date" id="date" value="<%= date %>" required><br><br>

    <!-- Start Time -->
    <label for="starttime">Start Time:</label>
    <input type="time" name="starttime" id="starttime" value="<%= starttime %>" required><br><br>

    <!-- End Time -->
    <label for="endtime">End Time:</label>
    <input type="time" name="endtime" id="endtime" value="<%= endtime %>" required><br><br>

    <!-- Location -->
    <label for="location">Location:</label>
    <input type="text" name="location" id="location" value="<%= location %>" required><br><br>

    <!-- Instructor -->
    <label for="instructor">Instructor:</label>
    <input type="text" name="instructor" id="instructor" value="<%= instructor %>" required><br><br>

    <!-- Exam Type -->
    <label for="examtype">Exam Type:</label>
    <input type="text" name="examtype" id="examtype" value="<%= examtype %>" required><br><br>

    <!-- Batch -->
    <label for="batch">Batch:</label>
    <input type="text" name="batch" id="batch" value="<%= batch %>" required><br><br>

    <input type="submit" value="Update Timetable">

</form>

<!-- JavaScript to auto-select subject -->
<script>
    function autoSelectSubject() {
        const subjectMap = {
            "IT2020": "Software Engineering",
            "IT2030": "Object Oriented Programming",
            "IT2040": "Database Management Systems",
            "IT2050": "Computer Networks",
            "IT2060": "Operating Systems and System Administration"
        };

        const code = document.getElementById("subjectcode").value;
        const subjectDropdown = document.getElementById("subject");

        if (subjectMap[code]) {
            subjectDropdown.value = subjectMap[code];
        }
    }

    // Call on page load to auto-set subject
    window.onload = autoSelectSubject;
</script>

</body>
</html>
