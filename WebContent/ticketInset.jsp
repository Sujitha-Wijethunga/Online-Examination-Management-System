<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Raise New Ticket</title>
    
    <link rel="stylesheet" href="./Styles/header3.css">
    <link rel="stylesheet" href="./Styles/footer3.css">
    <link rel="stylesheet" href="./Styles/Guwani/ticketInsert.css">
</head>
<body>
    
    <div id="header-placeholder"></div>

    <main class="page-content-wrapper">
        <div class="ticket-form-container">
            <h2 class="form-title">Raise New Ticket</h2>

            <!-- ✅ Added ID to form for JavaScript targeting -->
            <form action="InsertServlet" method="post" class="ticket-form" id="ticketForm">
                <div class="form-group">
                    <label for="student_name">Student Name:</label>
                    <input type="text" name="student_name" id="student_name" class="form-input" required>
                </div>

                <div class="form-group">
                    <label for="student_id">Student ID:</label>
                    <input type="text" name="student_id" id="student_id" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="faculty">Faculty:</label>
                    <select name="faculty" id="faculty" class="form-select" required>
                        <option value="">-- Select Faculty --</option>
                        <option value="Faculty of Computing">Faculty of Computing</option>
                        <option value="Faculty of Engineering">Faculty of Engineering</option>
                        <option value="Faculty of Business">Faculty of Business</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="contact_number">Contact Number:</label>
                    <input type="text" name="contact_number" id="contact_number" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="category">Category:</label>
                    <select name="category" id="category" class="form-select" required>
                        <option value="">-- Select Category --</option>
                        <option value="OPP">OPP</option>
                        <option value="SE">SE</option>
                        <option value="DMS">DMC</option>
                        <option value="CN">CN</option>
                        <option value="OSSA">OSSA</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="subject">Subject:</label>
                    <input type="text" name="subject" id="subject" class="form-input" required>
                </div>
                
                <div class="form-group">
                    <label for="message">Message:</label>
                    <textarea name="message" id="message" rows="4" class="form-textarea" required oninput="autoResize(this)"></textarea>
                </div>

                <div class="form-actions">
                    <input type="submit" value="Submit Ticket" class="submit-btn">
                    <a href="GetAllServlet">
                        <button type="button" class="cancel-btn">Cancel</button>
                    </a>
                </div>
            </form>
        </div>
    </main>

    <div id="footer-placeholder"></div>

    <!-- JavaScript -->
    <script>
    // Auto-resize textarea function
    function autoResize(textarea) {
        textarea.style.height = 'auto';
        textarea.style.height = textarea.scrollHeight + 'px';
    }

    // Load header
    fetch('./Styles/Guwani/Header3.html')
        .then(response => response.text())
        .then(data => {
            document.getElementById('header-placeholder').innerHTML = data;

            const mobileMenuButton = document.getElementById('mobile-menu-button');
            const mobileMenu = document.getElementById('mobile-menu');

            mobileMenuButton.addEventListener('click', function () {
                mobileMenu.classList.toggle('hidden');
            });

            document.addEventListener('click', function (event) {
                if (!mobileMenu.contains(event.target) && !mobileMenuButton.contains(event.target)) {
                    mobileMenu.classList.add('hidden');
                }
            });
        });

    // Load footer
    window.addEventListener('load', function () {
        fetch('./Styles/Guwani/Footer3.html')
            .then(response => response.text())
            .then(data => {
                document.getElementById('footer-placeholder').innerHTML = data;
                document.getElementById('footer-placeholder').offsetHeight;
            });
    });

    // ✅ Custom validation added here
    document.getElementById("ticketForm").addEventListener("submit", function(e) {
        const contactNumber = document.getElementById("contact_number").value.trim();
        const message = document.getElementById("message").value.trim();

        // Contact number must be 10 digits
        if (!/^\d{10}$/.test(contactNumber)) {
            alert("Contact number must be exactly 10 digits.");
            e.preventDefault();
            return;
        }

        // Message must be at least 10 characters
        if (message.length < 10) {
            alert("Message must be at least 10 characters long.");
            e.preventDefault();
            return;
        }
    });
    </script>
</body>
</html>