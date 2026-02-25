<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Exam Timetable</title>

<link rel="stylesheet" href="./Styles/Sujitha/header3.css">
    <link rel="stylesheet" href="./Styles/Sujitha/footer3.css">
    <link rel="stylesheet" href="./Styles/Sujitha/insertstyle.css">
    
</head>
<body>
<div id="header-placeholder"></div>

<h2>Create Exam Timetable</h2>

<form action="Insertservlet1" method="post">

    <!-- Course (Dropdown) -->
    <label for="course">Course:</label>
    <select name="course" id="course" required>
        <option value="">-- Select Course --</option>
        <option value="Information Technology">Information Technology</option>
    </select><br><br>

    <!-- Subject Code (Dropdown) -->
    <label for="subjectcode">Subject Code:</label>
    <select name="subjectcode" id="subjectcode" required onchange="autoSelectSubject()">
        <option value="">-- Select Subject Code --</option>
        <option value="IT2020">IT2020</option>
        <option value="IT2030">IT2030</option>
        <option value="IT2040">IT2040</option>
        <option value="IT2050">IT2050</option>
        <option value="IT2060">IT2060</option>
    </select><br><br>

    <!-- Subject (Dropdown) -->
    <label for="subject">Subject:</label>
    <select name="subject" id="subject" required>
        <option value="">-- Select Subject --</option>
        <option value="Software Engineering">Software Engineering</option>
        <option value="Object Oriented Programming">Object Oriented Programming</option>
        <option value="Database Management Systems">Database Management Systems</option>
        <option value="Computer Networks">Computer Networks</option>
        <option value="Operating Systems and System Administration">Operating Systems and System Administration</option>
    </select><br><br>

    <!-- Exam Date -->
    <label for="date">Exam Date:</label>
    <input type="date" name="date" id="date" required><br><br>

    <!-- Start Time -->
    <label for="starttime">Start Time:</label>
    <input type="time" name="starttime" id="starttime" required><br><br>

    <!-- End Time -->
    <label for="endtime">End Time:</label>
    <input type="time" name="endtime" id="endtime" required><br><br>

    <!-- Location -->
    <label for="location">Location:</label>
    <input type="text" name="location" id="location" required><br><br>

    <!-- Instructor -->
    <label for="instructor">Instructor:</label>
    <input type="text" name="instructor" id="instructor" required><br><br>

    <!-- Exam Type -->
    <label for="examtype">Exam Type:</label>
    <input type="text" name="examtype" id="examtype" required><br><br>

    <!-- Batch -->
    <label for="batch">Batch:</label>
    <input type="text" name="batch" id="batch" required><br><br>

    <!-- Submit Button -->
    <input type="submit" value="Create Timetable">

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
</script>

<script>
        // Load header
        fetch('./Styles/Guwani/Header3.html')
            .then(response =>  response.text())
            .then(data => {
                document.getElementById('header-placeholder').innerHTML = data;
                // Initialize mobile menu functionality after header is loaded
                const mobileMenuButton = document.getElementById('mobile-menu-button');
                const mobileMenu = document.getElementById('mobile-menu');
                
                // Toggle mobile menu on button click
                mobileMenuButton.addEventListener('click', function() {
                    mobileMenu.classList.toggle('hidden');
                });

                // Close mobile menu when clicking outside
                document.addEventListener('click', function(event) {
                    if (!mobileMenu.contains(event.target) && !mobileMenuButton.contains(event.target)) {
                        mobileMenu.classList.add('hidden');
                    }
                });
            });

        // Load footer
<%--        fetch('./styles/footer3.html')
            .then(response => response.text())
            .then(data => document.getElementById('footer-placeholder').innerHTML = data);
  --%>
  
  window.addEventListener('load', function() {
      fetch('./Styles/Sujitha/footer3.html')
          .then(response => response.text())
          .then(data => {
              document.getElementById('footer-placeholder').innerHTML = data;
              // Force reflow to ensure styles are applied
              document.getElementById('footer-placeholder').offsetHeight;
          });
  });
    </script>
    
    <div id="footer-placeholder"></div>
    

</body>
</html>
