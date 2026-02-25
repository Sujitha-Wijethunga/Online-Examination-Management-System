<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="./Styles/Sujitha/displaystyle.css">
<link rel="stylesheet" href="./Styles/Sujitha/header3.css">
    <link rel="stylesheet" href="./Styles/Sujitha/footer3.css">


</head>
<body>
<div id="header-placeholder"></div>


<h2>Exam Timetable</h2>

<table>
    <tr>
    	<th>ID</th>
        <th>Course</th>
        <th>Subject Code</th>
        <th>Subject</th>
        <th>Date</th>
        <th>Start Time</th>
        <th>End Time</th>
        <th>Location</th>
        <th>Instructor</th>
        <th>Exam Type</th>
        <th>Batch</th>
        <th>Action</th>
    </tr>
    
    <c:forEach var="exam" items="${allexams}">
        <tr>
        
        	<td>${exam.id}</td>
            <td>${exam.course}</td>
            <td>${exam.subjectcode}</td>
            <td>${exam.subject}</td>
            <td>${exam.date}</td>
            <td>${exam.starttime}</td>
            <td>${exam.endtime}</td>
            <td>${exam.location}</td>
            <td>${exam.instructor}</td>
            <td>${exam.examtype}</td>
            <td>${exam.batch}
            
            <td>
            <a href="update1.jsp?id=${exam.id}&course=${exam.course}&subjectcode=${exam.subjectcode}&subject=${exam.subject}&date=${exam.date}&starttime=${exam.starttime}&endtime=${exam.endtime}&location=${exam.location}&instructor=${exam.instructor}&examtype=${exam.examtype}&batch=${exam.batch}">
					<button>Update</button>
					
					</a>
					
					<form action="Deleteservlet1" method="post">
    <input type="hidden" name="id" value="${exam.id}" />
    <button type="submit">Delete</button>
</form>


            </td>
            
        </tr>
    </c:forEach>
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
    
    <div id="footer-placeholder"></div>
    

</body>
</html>