<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Information</title>
    <link rel="stylesheet" type="text/css" href="Styles/Malith/registerDisplay.css">
    <link rel="stylesheet" href="./Styles/Guwani/header3.css">
</head>
<body>

<div id="header-placeholder"></div>

    <h2>Student Information</h2>

    <table>
        <thead>
            <tr>
                <th>Student ID</th>
                <th>Full Name</th>
                <th>Email</th>
                <th>Year</th>
                <th>Semester</th>
                <th>Course</th>
                <th>Phone Number</th>
                <th>Action</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="student" items="${allExams}">
                <tr>
                    <td>${student.studentid}</td>
                    <td>${student.fullname}</td>
                    <td>${student.email}</td>
                    <td>${student.year}</td>
                    <td>${student.semester}</td>
                    <td>${student.course}</td>
                    <td>${student.phonenumber}</td>
                    <td>
                        <a href="update.jsp?studentid=${student.studentid}&fullname=${student.fullname}&email=${student.email}&year=${student.year}&semester=${student.semester}&course=${student.course}&phonenumber=${student.phonenumber}">
                            <button type="button" class="btn-update">Update</button>
                        </a>

                        <form action="DeleteServlet2" method="post" style="display:inline;">
                            <input type="hidden" name="studentid" value="${student.studentid}" />
                            <button type="submit" class="btn-delete">Delete</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    
    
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

</body>
</html>
