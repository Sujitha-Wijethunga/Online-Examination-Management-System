<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<!DOCTYPE html>
<html>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us | eExams</title>
    <link rel="stylesheet" href="./Styles/AboutUs.css">
    <link rel="stylesheet" href="./Styles/header3.css">
    <link rel="stylesheet" href="./Styles/footer3.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <br>
    <div id="header-placeholder"></div>
   
    <main class="about-us-container">
        <section class="hero-section">
            <div class="hero-content">
                <h1>About <span class="highlight">eExams</span></h1>
                <p class="tagline">Revolutionizing Online Examination Management</p>
            </div>
        </section>

        <section class="mission-section">
            <div class="container">
                <h2 class="section-title">Our Mission</h2>
                <p class="mission-text">At eExams, we're committed to transforming the way educational institutions conduct and manage examinations. Our platform provides a seamless, secure, and efficient examination experience for both educators and students.</p>
            </div>
        </section>

        <section class="features-section">
            <div class="container">
                <h2 class="section-title">Why Choose Us</h2>
                <div class="features-grid">
                    <div class="feature-card">
                        <i class="fas fa-shield-alt feature-icon"></i>
                        <h3>Secure Testing</h3>
                        <p>Advanced security measures to maintain exam integrity</p>
                    </div>
                    <div class="feature-card">
                        <i class="fas fa-chart-line feature-icon"></i>
                        <h3>Detailed Analytics</h3>
                        <p>Comprehensive reports and performance insights</p>
                    </div>
                    <div class="feature-card">
                        <i class="fas fa-users feature-icon"></i>
                        <h3>User-Friendly</h3>
                        <p>Intuitive interface for students and administrators</p>
                    </div>
                    <div class="feature-card">
                        <i class="fas fa-mobile-alt feature-icon"></i>
                        <h3>Responsive Design</h3>
                        <p>Seamless experience across all devices</p>
                    </div>
                </div>
            </div>
        </section>

        <section class="team-section">
            <div class="container">
                <h2 class="section-title">Our Team</h2>
                <div class="team-grid">
                    <div class="team-member">
                        <img class="member-photo" src="./Styles/Guwani.jpeg.jpeg" alt="Guwani Hathurusinghe">
                        <h3>Guwani Hathurusinghe</h3>
                        <p class="member-role">Founder & CEO</p>
                        <p class="member-description">Education technology specialist with 15+ years of experience in examination systems</p>
                    </div>
                    <div class="team-member">
                        <img class="member-photo" src="./Styles/Malith.jpeg.jpeg" alt="Malith Yasintha">
                        <h3>Malith Yasintha</h3>
                        <p class="member-role">Head of Development</p>
                        <p class="member-description">Software architect focused on building secure and scalable educational platforms</p>
                    </div>
                    <div class="team-member">
                        <img class="member-photo" src="./Styles/Sanda.jpeg.jpeg" alt="Hasini Sandamini">
                        <h3>Hasini Sandamini</h3>
                        <p class="member-role">Head of Development</p>
                        <p class="member-description">Software architect focused on building secure and scalable educational platforms</p>
                    </div>
                    <div class="team-member">
                        <img class="member-photo" src="./Styles/Sujitha.jpeg.jpeg" alt="Sujitha Wijethunga">
                        <h3>Sujitha Wijethunga</h3>
                        <p><b>Celebrating Birthday Today..!!</b></p>
                        <p class="member-role">UX/UI Lead</p>
                        <p class="member-description">Design specialist with expertise in creating intuitive educational interfaces</p>
                    </div>
                </div>
            </div>
        </section>
        
        
        
    </main>
    <div id="footer-placeholder"></div>
<script>
    // Load header
    fetch('./Styles/Header3.html')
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