<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add New Question</title>
        <link rel="stylesheet" href="./Styles/header3.css">
        <link rel="stylesheet" href="./Styles/footer3.css">
        <link rel="stylesheet" href="./Styles/insertQ.css">
    <link href="https://fonts.googleapis.com/css2?family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
</head>
<body>

	<div><br></div>
    <div class="header-placeholder"></div>
    <div id="header-placeholder"></div>
    
	<div class="question-form-wrapper">
    <div class="container">
        <h1 class="form-title">Add New Question</h1>
        <form action="insert" method="post">
            
            <div class="form-group">
                <label class="form-label">Question Title:</label>
                <input type="text" name="qName" class="form-control" required >
            </div>
            
            <div class="form-group">
                <label class="form-label">Question Type:</label>
                <select name="type" class="form-control" required>
                    <option>--Select One--</option>
                    <option>Single choice</option>
                    <option>Multiple choice</option>
                    <option>True/False</option>
                    <option>Short Answer</option>
                    <option>Long Answer (Essay)</option>
                    <option>Fill in the bank</option>
                    <option>Image based question</option>
                    <option>Code based question</option>
                </select>
            </div>
            
            <div class="form-group">
                <label class="form-label">Target Users:</label>
                <select name="users" class="form-control" required>
                    <option>--Select One--</option>
                    <option>All Students</option>
                    <option>Year 1 Students</option>
                    <option>Year 2 Students</option>
                    <option>Year 3 Students</option>
                    <option>Year 4 Students</option>
                    <option>Undergraduate</option>
                    <option>Post-graduate</option>
                    
                </select>
            </div>
            
            <div class="form-group">
                <label class="form-label">Question:</label>
                <textarea id="question" name="question" class="form-control" rows="4"></textarea>
            </div>
                
            <div class="form-group">
                <label class="form-label">Difficulty:</label>
                <select name="difficulty" class="form-control" required>
                    <option>--Select One--</option>
                    <option>Easy</option>
                    <option>Normal</option>
                    <option>Hard</option>
                    <option>Very Hard</option>
                </select>
            </div>
            
            <div class="form-group">
                <label class="form-label">Correct Answer(s):</label>
                <input type="text" name="answer" class="form-control" required>
            </div>
            
            <div class="form-group">
                <label class="form-label">Marks:</label>
                <input type="number" name="marks" class="form-control" required min='1' value='1'>
            </div>
            
            <div class="form-group">
                <label class="form-label">Subject:</label>
                <input type="text" name="subject" class="form-control" required>
            </div>
                
            <div class="form-group">
                <label class="form-label">Used more than 5 times:</label>
                <div class="radio-group">
                    <input type="radio" id="yes" name="used" value="yes" required>
                    <label for="yes">Yes</label>
                    <input type="radio" id="no" name="used" value="no">
                    <label for="no">No</label>
                </div>
            </div>
            
            <div class="checkbox-group">
                <input type="checkbox" id="checkbox" required>
                <label for="checkbox">I confirm all the details above are correct</label>
            </div>
            
            <button type="submit" name="submit" class="btn-submit">Add Question</button>
        </form>
        
        <%
        String errorMsg = (String) request.getAttribute("errorMessage");
        if (errorMsg != null){
      %>
      <script>
      	alert("<%= errorMsg %>");
      	</script>
      <% 
        }
        %>
    </div>
    </div>
    
    <div id="footer-placeholder"></div>
    <script>
        // Load header
        fetch('./Styles/Header3.html')
            .then(response => response.text())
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