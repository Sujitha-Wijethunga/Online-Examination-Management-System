<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Question</title>
    
    <link rel="stylesheet" href="./Styles/QuestionDelete.css">
    <link rel="stylesheet" href="./Styles/header3.css">
    <link rel="stylesheet" href="./Styles/footer3.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="navbar.js" defer></script>
</head>
<body>
   <div><br></div>
    <div class="header-placeholder"></div>
    <div id="header-placeholder"></div>
    
    <%
		String id = request.getParameter("id");		
		String title = request.getParameter("title");
		String type = request.getParameter("type");
		String users = request.getParameter("users");
		String question = request.getParameter("question");
		String difficulty = request.getParameter("difficulty");
		String answer = request.getParameter("answer");
		String marks = request.getParameter("marks");
		String subject = request.getParameter("subject");
		String used = request.getParameter("used");
	%>

    <div class="content-container">
        <div class="delete-form-container">
            <div class="form-header">
                <i class="fas fa-exclamation-triangle warning-icon"></i>
                <h1>Delete Question</h1>
                <p class="warning-text">Are you sure you want to delete this question? This action cannot be undone.</p>
            </div>

            <form action="delete" method="post" class="delete-form">
                <div class="form-group">
                    <label>Question ID</label>
                    <input type="text" name="id" value="<%=id %>" readonly>
                </div>

                <div class="form-group">
                    <label>Title</label>
                    <input type="text" name="title" value="<%=title %>" readonly>
                </div>

                <div class="form-group">
                    <label>Type</label>
                    <input type="text" name="type" value="<%=type %>" readonly>
                </div>

                <div class="form-group">
                    <label>Target Users</label>
                    <input type="text" name="users" value="<%=users %>" readonly>
                </div>

                <div class="form-group">
                    <label>Question</label>
                    <textarea name="question" readonly><%=question %></textarea>
                </div>

                <div class="form-group">
                    <label>Difficulty</label>
                    <input type="text" name="difficulty" value="<%=difficulty %>" readonly>
                </div>

                <div class="form-group">
                    <label>Answer</label>
                    <input type="text" name="answer" value="<%=answer %>" readonly>
                </div>

                <div class="form-group">
                    <label>Marks</label>
                    <input type="text" name="marks" value="<%=marks %>" readonly>
                </div>

                <div class="form-group">
                    <label>Subject</label>
                    <input type="text" name="subject" value="<%=subject %>" readonly>
                </div>

                <div class="form-group">
                    <label>Used</label>
                    <input type="text" name="used" value="<%=used %>" readonly>
                </div>

                <div class="form-actions">
                    <a href="QuestionReader.jsp" class="cancel-btn">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <button type="submit" class="delete-btn">
                        <i class="fas fa-trash-alt"></i> Delete Question
                    </button>
                </div>
            </form>
        </div>
    </div>
    
     <div id="footer-placeholder"></div>

    <script>
        // Load header
        fetch('./Styles/Header3.html')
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