<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration</title>
    <link rel="stylesheet" type="text/css" href="Styles/Malith/registerInsert.css">
</head>

<body>
  <form action="InsertServlet2" method="post">
    <h2>Student Registration Form</h2>
    
    <label for="studentid">Student ID:</label>
    <input type="text" id="studentid" name="studentid" required>

    <label for="fullname">Full Name:</label>
    <input type="text" id="fullname" name="fullname" required>

    <label for="email">Email:</label>
    <input type="email" id="email" name="email" required>

    <label for="year">Year:</label>
    <input type="number" id="year" name="year" required>

    <label for="semester">Semester:</label>
    <input type="text" id="semester" name="semester" required>
     
    <label for="course">Course:</label>
    <input type="text" id="course" name="course" required>

    <label for="phonenumber">Phone Number:</label>
    <input type="tel" id="phonenumber" name="phonenumber" required>

    <input type="submit" value="Register">
  </form>
</body>
</html>
