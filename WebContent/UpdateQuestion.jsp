<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Question - School Management System</title>
    <link rel="stylesheet" href="Home Page.css">
    <link rel="stylesheet" href="./Styles/QuestionUpdate.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="navbar.js" defer></script>
</head>
<body>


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

		
	    <div class="header-placeholder"></div>

    <div class="content-container">
        <div class="form-container">
            <div class="form-header">
                <i class="fas fa-edit form-icon"></i>
                <h1>Update Question</h1>
                <p class="form-subtitle">Make changes to your question details below</p>
            </div>

            <form action="update" method="post" class="update-form">
                <div class="form-group">
                    <label for="questionId">Question ID</label>
                    <div class="input-group">
                        <input type="text" id="questionId" name="id" value="<%=id%>" readonly>
                    </div>
                </div>

                <div class="form-group">
                    <label for="title">Question Title</label>
                    <div class="input-group">
                        <input type="text" id="title" name="qName" value="<%=title%>" required>
                    </div>
                </div>
		
		                <div class="form-group">
                    <label for="type">Question Type</label>
                    <div class="input-group">
                        <select id="type" name="type" required>
                            <option value="" disabled>--Select Type--</option>
                            <option value="Single Choice" <%=type.equals("Single Choice") ? "selected" : ""%>>Single Choice</option>
                            <option value="Multiple Choice" <%=type.equals("Multiple Choice") ? "selected" : ""%>>Multiple Choice</option>
                            <option value="True/False" <%=type.equals("True/False") ? "selected" : ""%>>True/False</option>
                            <option value="Short Answer" <%=type.equals("Short Answer") ? "selected" : ""%>>Short Answer</option>
                            <option value="Long Answer (Essay)" <%=type.equals("Long Answer (Essay)") ? "selected" : ""%>>Long Answer (Essay)</option>
                            <option value="Fill In The Blanks" <%=type.equals("Fill In The Blanks") ? "selected" : ""%>>Fill in the Blanks</option>
                            <option value="Image Based Question" <%=type.equals("Image Based Question") ? "selected" : ""%>>Image Based Question</option>
                            <option value="Code Based Question" <%=type.equals("Code Based Question") ? "selected" : ""%>>Code Based Question</option>
                        </select>
                    </div>
                </div>
            
            <br><br>
            
                            <div class="form-group">
                    <label for="users">Target Users</label>
                    <div class="input-group">
                        <select id="users" name="users" required>
                            <option value="" disabled>--Select Users--</option>
                            <option value="All students" <%=users.equals("All students") ? "selected" : ""%>>All Students</option>
                            <option value="Year 1 Students" <%=users.equals("Year 1 Students") ? "selected" : ""%>>Year 1 Students</option>
                            <option value="Year 2 Students" <%=users.equals("Year 2 Students") ? "selected" : ""%>>Year 2 Students</option>
                            <option value="Year 3 Students" <%=users.equals("Year 3 Students") ? "selected" : ""%>>Year 3 Students</option>
                            <option value="Year 4 Students" <%=users.equals("Year 4 Students") ? "selected" : ""%>>Year 4 Students</option>
                            <option value="Undergraduate" <%=users.equals("Undergraduate") ? "selected" : ""%>>Undergraduate</option>
                            <option value="Post-graduate" <%=users.equals("Post-graduate") ? "selected" : ""%>>Post-graduate</option>
                        </select>
                    </div>
                </div>
            
            <br><br>
            
                            <div class="form-group">
                    <label for="question">Question</label>
                    <div class="input-group">
                        <textarea id="question" name="question" required><%=question%></textarea>
                    </div>
                </div>
    		
   			                <div class="form-group">
                    <label for="difficulty">Difficulty Level</label>
                    <div class="input-group">
                        <select id="difficulty" name="difficulty" required>
                            <option value="" disabled>--Select Difficulty--</option>
                            <option value="Easy" <%=difficulty.equals("Easy") ? "selected" : ""%>>Easy</option>
                            <option value="Normal" <%=difficulty.equals("Normal") ? "selected" : ""%>>Normal</option>
                            <option value="Hard" <%=difficulty.equals("Hard") ? "selected" : ""%>>Hard</option>
                            <option value="Very Hard" <%=difficulty.equals("Very Hard") ? "selected" : ""%>>Very Hard</option>
                        </select>
                    </div>
                </div>
   			<br><br>
			
			
			                <div class="form-group">
                    <label for="answer">Correct Answer(s)</label>
                    <div class="input-group">
                        <textarea id="answer" name="answer" required><%=answer%></textarea>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="marks">Marks</label>
                        <div class="input-group">
                            <input type="number" id="marks" name="marks" value="<%=marks%>" required>
                        </div>
                    </div>
			
			<br><br>
                    <div class="form-group">
                        <label for="subject">Subject</label>
                        <div class="input-group">
                            <input type="text" id="subject" name="subject" value="<%=subject%>" required>
                        </div>
                    </div>
                </div>
			
			                <div class="form-group">
                    <label>Used more than 5 times</label>
                    <div class="radio-group">
                        <input type="radio" id="yes" name="used" value="yes" <%=used != null && used.equals("yes") ? "checked" : ""%>>
                        <label for="yes">Yes</label>
                        <input type="radio" id="no" name="used" value="no" <%=used != null && used.equals("no") ? "checked" : ""%>>
                        <label for="no">No</label>
                    </div>
                </div>

                <div class="form-group checkbox-group">
                    <input type="checkbox" id="checkbox" required>
                    <label for="checkbox">I confirm that all the above details are correct</label>
                </div>

                <div class="button-group">
                    <a href="QuestionReader.jsp" class="cancel-btn">
                        <i class="fas fa-times"></i>
                        Cancel
                    </a>
                    <button type="submit" class="update-btn">
                        <i class="fas fa-save"></i>
                        Update Question
                    </button>
                </div>
            </form>
        </div>
    </div>

<%--    <div class="footer-placeholder"></div>

    <script>
        // Load header
        fetch('header.html')
            .then(response => response.text())
            .then(data => {
                document.querySelector('.header-placeholder').innerHTML = data;
            });

        // Load footer
        fetch('footer.html')
            .then(response => response.text())
            .then(data => {
                document.querySelector('.footer-placeholder').innerHTML = data;
            });
    </script> --%> 
</body>
</html>