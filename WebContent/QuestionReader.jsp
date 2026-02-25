<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
	<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	
	<%@ page import="java.util.*, QuestionHandler.Question, QuestionHandler.QuestionDbUtil" %>
    
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Question Bank</title>
    <link rel="stylesheet" href="Home Page.css">
    <link rel="stylesheet" href="./Styles/Guwani/header3.css">
    <link rel="stylesheet" href="./Styles/footer3.css">
    <link rel="stylesheet" href="./Styles/QuestionReader.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="navbar.js" defer></script>
</head>
<body>
   
    <div id="header-placeholder"></div>

    <div class="content-container">
        <div class="page-header">
            <h1><i class="fas fa-book"></i> Question Bank</h1>
            <p class="subtitle">Browse and manage your questions</p>
            <a href="AddQuestion.jsp" class="add-btn">
                <i class="fas fa-plus"></i> Add New Question
            </a>
        </div>
        
        <%
        List<Question> questionDetails = QuestionDbUtil.getInsertedDetails();
        request.setAttribute("questionDetails", questionDetails);
        %>
        

        <div class="questions-grid">
        
            <c:forEach var="quest" items="${questionDetails}">
                <c:set var="id" value="${quest.id}"/>
                <c:set var="title" value="${quest.title}"/>
                <c:set var="type" value="${quest.type}"/>
                <c:set var="users" value="${quest.users}"/>
                <c:set var="question" value="${quest.question}"/>
                <c:set var="difficulty" value="${quest.difficulty}"/>
                <c:set var="answer" value="${quest.answer}"/>
                <c:set var="marks" value="${quest.marks}"/>
                <c:set var="subject" value="${quest.subject}"/>
                <c:set var="used" value="${quest.used}"/>

                <div class="question-card">
                    <div class="question-header">
                        <h2 class="question-title">${quest.title}</h2>
                        <span class="question-id">#${quest.id}</span>
                    </div>

                    <div class="question-content">
                        <div class="question-text">
                            <p><strong>Question:</strong></p>
                            <p>${quest.question}</p>
                        </div>

                        <div class="question-answer">
                            <p><strong>Answer:</strong></p>
                            <p>${quest.answer}</p>
                        </div>

                        <div class="question-details">
                            <p><i class="fas fa-list"></i> <strong>Type:</strong> ${quest.type}</p>
                            <p><i class="fas fa-users"></i> <strong>Target Users:</strong> ${quest.users}</p>
                            <p><i class="fas fa-gauge-high"></i> <strong>Difficulty:</strong> ${quest.difficulty}</p>
                            <p><i class="fas fa-star"></i> <strong>Marks:</strong> ${quest.marks}</p>
                            <p><i class="fas fa-book"></i> <strong>Subject:</strong> ${quest.subject}</p>
                            <p><i class="fas fa-rotate"></i> <strong>Used 5 times:</strong> ${quest.used}</p>
                        </div>
                    </div>

                    <div class="question-actions">
                        <c:url value="UpdateQuestion.jsp" var="questionUpdate">
                            <c:param name="id" value="${id}"/>
                            <c:param name="title" value="${title}"/>
                            <c:param name="type" value="${type}"/>
                            <c:param name="users" value="${users}"/>
                            <c:param name="question" value="${question}"/>
                            <c:param name="difficulty" value="${difficulty}"/>
                            <c:param name="answer" value="${answer}"/>
                            <c:param name="marks" value="${marks}"/>
                            <c:param name="subject" value="${subject}"/>
                            <c:param name="used" value="${used}"/>
                        </c:url>

                        <c:url value="QuestionDelete.jsp" var="questionDelete">
                            <c:param name="id" value="${id}"/>
                            <c:param name="title" value="${title}"/>
                            <c:param name="type" value="${type}"/>
                            <c:param name="users" value="${users}"/>
                            <c:param name="question" value="${question}"/>
                            <c:param name="difficulty" value="${difficulty}"/>
                            <c:param name="answer" value="${answer}"/>
                            <c:param name="marks" value="${marks}"/>
                            <c:param name="subject" value="${subject}"/>
                            <c:param name="used" value="${used}"/>
                        </c:url>

                        <a href="${questionUpdate}" class="edit-btn">
                            <i class="fas fa-edit"></i> Edit
                        </a>
                        <a href="${questionDelete}" class="delete-btn">
                            <i class="fas fa-trash-alt"></i> Delete
                        </a>
                    </div>
                </div>
            </c:forEach>
            
        </div>
		

        </div>

    
    <div id="footer-placeholder"></div>

    <script>
        // Load header
        fetch('./Styles/Guwani/Header3.html')
            .then(response =>   response.text())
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
<%--        fetch('./Styles/Footer3.html')
            .then(response => response.text())
            .then(data => document.getElementById('footer-placeholder').innerHTML = data);
  --%>
  
  window.addEventListener('load', function() {
      fetch('./Styles/Footer3.html')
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