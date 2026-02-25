<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<!DOCTYPE html>
<html lang="en">
<head>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <link rel="stylesheet" href="./AdminNew.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>eExams - Online Examination Management System</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Font Awesome CDN -->
     <link rel="stylesheet" href="./Styles/homepage.css"   >
     <link rel="stylesheet" href="./Styles/header3.css">
     <link rel="stylesheet" href="./Styles/footer3.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Alpine.js -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/alpinejs/3.10.2/cdn.min.js" defer></script>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
        }
        .slide-fade-enter-active, .slide-fade-leave-active {
            transition: opacity 0.8s ease, transform 0.8s ease;
        }
        .slide-fade-enter-from, .slide-fade-leave-to {
            opacity: 0;
            transform: translateX(-20px);
        }
    </style>
</head>
<body class="bg-gray-50">
    
    <br>
    <div id="header-placeholder"></div>

    <!-- Hero Section with Image Slider -->
    <section class="relative bg-gray-100" x-data="{ 
        activeSlide: 0,
        slides: [
            {
                image: './Styles/1.jpg',
                title: 'Transforming Online Examinations',
                subtitle: 'Secure, efficient, and user-friendly platform for modern academic assessment',
                buttonText: 'Get Started'
            },
            {
                image: './Styles/2.jpg',
                title: 'Empower Your Academic Journey',
                subtitle: 'Advanced analytics and instant results to track student progress effectively',
                buttonText: 'Learn More'
            },
            {
                image: './Styles/3.jpg',
                title: 'Seamless Test Experience',
                subtitle: 'Create, manage, and evaluate exams with our intuitive interface',
                buttonText: 'Take a Tour'
            }
        ],
        prev() {
            this.activeSlide = this.activeSlide === 0 ? this.slides.length - 1 : this.activeSlide - 1
        },
        next() {
            this.activeSlide = this.activeSlide === this.slides.length - 1 ? 0 : this.activeSlide + 1
        },
        autoplay: null,
        startAutoplay() {
            this.autoplay = setInterval(() => {
                this.next()
            }, 5000)
        },
        stopAutoplay() {
            clearInterval(this.autoplay)
        }
    }" x-init="startAutoplay()" @mouseenter="stopAutoplay()" @mouseleave="startAutoplay()">
        <!-- Slides Container -->
        <div class="relative overflow-hidden h-96 md:h-[500px] lg:h-[600px]">
            <!-- Individual Slides -->
            <template x-for="(slide, index) in slides" :key="index">
                <div x-show="activeSlide === index" 
                     x-transition:enter="transition duration-1000" 
                     x-transition:enter-start="opacity-0" 
                     x-transition:enter-end="opacity-100" 
                     x-transition:leave="transition duration-1000" 
                     x-transition:leave-start="opacity-100" 
                     x-transition:leave-end="opacity-0"
                     class="absolute inset-0">
                    <!-- Background Image -->
                    <div class="absolute inset-0 z-0">
                        <img :src="slide.image" class="w-full h-full object-cover" :alt="slide.title">
                        <!-- Overlay for better text visibility -->
                        <div class="absolute inset-0 bg-gradient-to-r from-black/70 to-transparent"></div>
                    </div>
                    
                    <!-- Content Container (Same alignment as header) -->
                    <div class="container mx-auto px-4 relative z-10 h-full flex items-center">
                        <!-- Left-aligned Text Content -->
                        <div class="max-w-xl text-white space-y-6" x-show="activeSlide === index"
                             x-transition:enter="transition duration-1000 delay-300" 
                             x-transition:enter-start="opacity-0 transform translate-y-8" 
                             x-transition:enter-end="opacity-100 transform translate-y-0">
                            <h1 class="text-4xl md:text-5xl font-bold" x-text="slide.title"></h1>
                            <p class="text-lg md:text-xl opacity-80" x-text="slide.subtitle"></p>
                            <div class="flex space-x-4 pt-4">
                                <a href="#" class="bg-blue-600 hover:bg-blue-700 text-white px-6 py-3 rounded-lg font-medium transition duration-300 flex items-center space-x-2">
                                    <span x-text="slide.buttonText"></span>
                                    <i class="fas fa-arrow-right"></i>
                                </a>
                                <a href="#" class="bg-white/20 backdrop-blur-sm hover:bg-white/30 text-white border border-white/40 px-6 py-3 rounded-lg font-medium transition duration-300">
                                    <i class="fas fa-play mr-2"></i> Watch Demo
                                </a>
                            </div>
                        </div>
                    </div>
                </div>
            </template>
        </div>
        
        <!-- Navigation Arrows -->
        <div class="container mx-auto px-4 relative">
            <button @click="prev()" class="absolute left-4 top-1/2 -translate-y-1/2 bg-white/20 backdrop-blur-sm hover:bg-white/30 text-white rounded-full p-3 z-20 transition duration-300">
                <i class="fas fa-arrow-left"></i>
            </button>
            <button @click="next()" class="absolute right-4 top-1/2 -translate-y-1/2 bg-white/20 backdrop-blur-sm hover:bg-white/30 text-white rounded-full p-3 z-20 transition duration-300">
                <i class="fas fa-arrow-right"></i>
            </button>
        </div>
        
        <!-- Indicators -->
        <div class="absolute bottom-6 left-0 right-0 flex justify-center space-x-2 z-20">
            <template x-for="(slide, index) in slides" :key="index">
                <button @click="activeSlide = index" 
                        :class="{'bg-blue-600': activeSlide === index, 'bg-white/30': activeSlide !== index}" 
                        class="w-3 h-3 rounded-full transition duration-300"></button>
            </template>
        </div>
    </section>

    <div class="container mx-auto p-4">
        <!-- Rest of the page content would go here -->
    </div>

    <script>
        // Mobile menu toggle functionality
        const mobileMenuButton = document.getElementById('mobile-menu-button');
        const mobileMenu = document.getElementById('mobile-menu');
        
        mobileMenuButton.addEventListener('click', () => {
            mobileMenu.classList.toggle('hidden');
        });
    </script>

    

 <!-- Features Section -->
<section class="features-section">
    <div class="features-container">

        <div class="feature-item right-image">
            <div class="feature-content">
                <h2>Candidate Profile Management</h2>
                <p>Maintain a secure and centralized system for managing examinee details:</p>
                <ul class="feature-list">
                    <li><i class="fas fa-check-circle"></i> Personal and academic information</li> 
                    <li><i class="fas fa-check-circle"></i> Exam history and performance records</li>
                    <li><i class="fas fa-check-circle"></i> Identity verification and eligibility tracking</li>
                    <li><i class="fas fa-check-circle"></i> Communication preferences and contact details</li>
                </ul>
            </div>
            <div class="feature-image">
                <img src="./Styles/exam4.webp" alt="Candidate Profile Management">
            </div>
        </div>

        <div class="feature-item left-image">
            <div class="feature-content">
                <h2>Real-time Attendance & Proctoring</h2>
                <p>Ensure exam integrity with smart attendance and monitoring tools:</p>
                <ul class="feature-list">
                    <li><i class="fas fa-check-circle"></i> Live student check-ins with photo or biometric ID</li>
                    <li><i class="fas fa-check-circle"></i> Automated logging of login and logout times</li>
                    <li><i class="fas fa-check-circle"></i> AI-based or manual proctoring support</li>
                    <li><i class="fas fa-check-circle"></i> Alerts for suspicious activity during exams</li>
                </ul>
            </div>
            <div class="feature-image">
                <img src="./Styles/exam2.jpg" alt="Real-time Attendance and Proctoring">
            </div>
        </div>

        <div class="feature-item right-image">
            <div class="feature-content">
                <h2>Exam Performance Analytics</h2>
                <p>Gain actionable insights through detailed exam analysis:</p>
                <ul class="feature-list">
                    <li><i class="fas fa-check-circle"></i> Individual and batch performance dashboards</li>
                    <li><i class="fas fa-check-circle"></i> Subject-wise and question-wise analytics</li>
                    <li><i class="fas fa-check-circle"></i> Automated grading and result generation</li>
                    <li><i class="fas fa-check-circle"></i> Exportable reports for students and administrators</li>
                </ul>
            </div>
            <div class="feature-image">
                <img src="./Styles/exam3.jpeg" alt="Exam Performance Analytics">
            </div>
        </div>

    </div>
</section>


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