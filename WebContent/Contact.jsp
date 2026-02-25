<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>eExams - Contact Us</title>
    <link rel="stylesheet" href="./Styles/header3.css">
    <link rel="stylesheet" href="./Styles/footer3.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.tailwindcss.com"></script>
</head>


<body class="bg-gray-50 font-sans">
    <div><br></div>
    <div id="header-placeholder"></div>


 <!-- Page Header --> 
    <div class="bg-indigo-700 text-white py-12">
        <div class="container mx-auto px-4">
            <h1 class="text-4xl font-bold mb-2">Contact Us</h1>
            <p class="text-indigo-200 max-w-2xl">Have questions about eExams? Our team is here to help! Reach out to us using any of the methods below.</p>
        </div>
    </div>

    <!-- Breadcrumbs -->
    <div class="bg-gray-100 py-2">
        <div class="container mx-auto px-4">
            <div class="flex items-center text-sm text-gray-600">
                <a href="#" class="hover:text-indigo-600">Home</a>
                <span class="mx-2"><i class="fas fa-chevron-right text-xs"></i></span>
                <span class="text-gray-800 font-medium">Contact Us</span>
            </div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="container mx-auto px-4 py-12">
        <div class="grid md:grid-cols-3 gap-8">
            <!-- Contact Info Cards -->
            <div class="col-span-3 md:col-span-1 space-y-6">
                <!-- Email -->
                <div class="bg-white p-6 rounded-lg shadow-md hover:shadow-lg transition duration-300 border-t-4 border-indigo-500">
                    <div class="flex items-start">
                        <div class="bg-indigo-100 p-3 rounded-full mr-4">
                            <i class="fas fa-envelope text-indigo-600 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-semibold text-lg mb-1">Email Us</h3>
                            <p class="text-gray-600 mb-2">For general inquiries and support</p>
                            <a href="mailto:support@eexams.edu" class="text-indigo-600 hover:text-indigo-800 transition">support@eexams.edu</a>
                        </div>
                    </div>
                </div>
                
                <!-- Phone -->
                <div class="bg-white p-6 rounded-lg shadow-md hover:shadow-lg transition duration-300 border-t-4 border-green-500">
                    <div class="flex items-start">
                        <div class="bg-green-100 p-3 rounded-full mr-4">
                            <i class="fas fa-phone-alt text-green-600 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-semibold text-lg mb-1">Call Us</h3>
                            <p class="text-gray-600 mb-2">Monday to Friday, 9am - 5pm</p>
                            <a href="tel:+1234567890" class="text-green-600 hover:text-green-800 transition">+94 7687999</a>
                        </div>
                    </div>
                </div>
                
                <!-- Location -->
                <div class="bg-white p-6 rounded-lg shadow-md hover:shadow-lg transition duration-300 border-t-4 border-blue-500">
                    <div class="flex items-start">
                        <div class="bg-blue-100 p-3 rounded-full mr-4">
                            <i class="fas fa-map-marker-alt text-blue-600 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-semibold text-lg mb-1">Visit Us</h3>
                            <p class="text-gray-600 mb-2">Our Main Office</p>
                            <address class="not-italic text-blue-600">
                                Liberty Plaza<br>
                                Kollupitiya, Colombo 03
                            </address>
                        </div>
                    </div>
                </div>
                
                <!-- Social Media -->
                <div class="bg-white p-6 rounded-lg shadow-md border">
                    <h3 class="font-semibold text-lg mb-4">Connect With Us</h3>
                    <div class="flex space-x-4">
                        <a href="#" class="bg-gray-100 hover:bg-blue-100 p-3 rounded-full text-gray-600 hover:text-blue-600 transition">
                            <i class="fab fa-facebook-f"></i>
                        </a>
                        <a href="#" class="bg-gray-100 hover:bg-blue-400 p-3 rounded-full text-gray-600 hover:text-white transition">
                            <i class="fab fa-twitter"></i>
                        </a>
                        <a href="#" class="bg-gray-100 hover:bg-pink-100 p-3 rounded-full text-gray-600 hover:text-pink-600 transition">
                            <i class="fab fa-instagram"></i>
                        </a>
                        <a href="#" class="bg-gray-100 hover:bg-blue-100 p-3 rounded-full text-gray-600 hover:text-blue-800 transition">
                            <i class="fab fa-linkedin-in"></i>
                        </a>
                    </div>
                </div>
            </div>
            
            <!-- Contact Form -->
            <div class="col-span-3 md:col-span-2">
                <div class="bg-white p-8 rounded-lg shadow-md border">
                    <h2 class="text-2xl font-bold mb-6">Send Us a Message</h2>
                    
                    <form class="space-y-6">
                        <div class="grid md:grid-cols-2 gap-6">
                            <!-- Name -->
                            <div>
                                <label for="name" class="block text-gray-700 font-medium mb-2">Full Name</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                        <i class="fas fa-user text-gray-400"></i>
                                    </div>
                                    <input type="text" id="name" class="pl-10 w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 focus:outline-none transition" placeholder="Supun Perera" required>
                                </div>
                            </div>
                            
                            <!-- Email -->
                            <div>
                                <label for="email" class="block text-gray-700 font-medium mb-2">Email Address</label>
                                <div class="relative">
                                    <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                        <i class="fas fa-envelope text-gray-400"></i>
                                    </div>
                                    <input type="email" id="email" class="pl-10 w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 focus:outline-none transition" placeholder="supun@gmail.com" required>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Subject -->
                        <div>
                            <label for="subject" class="block text-gray-700 font-medium mb-2">Subject</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-tag text-gray-400"></i>
                                </div>
                                <input type="text" id="subject" class="pl-10 w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 focus:outline-none transition" placeholder="How can we help you?">
                            </div>
                        </div>
                        
                        <!-- Department selection -->
                        <div>
                            <label for="department" class="block text-gray-700 font-medium mb-2">Department</label>
                            <div class="relative">
                                <div class="absolute inset-y-0 left-0 pl-3 flex items-center pointer-events-none">
                                    <i class="fas fa-building text-gray-400"></i>
                                </div>
                                <select id="department" class="pl-10 w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 focus:outline-none transition appearance-none">
                                    <option value="" selected disabled>Select Department</option>
                                    <option value="general">General Inquiries</option>
                                    <option value="tech">Technical Support</option>
                                    <option value="exams">Exam Administration</option>
                                    <option value="faculty">Faculty Relations</option>
                                    <option value="billing">Billing & Payments</option>
                                </select>
                                <div class="absolute inset-y-0 right-0 pr-3 flex items-center pointer-events-none">
                                    <i class="fas fa-chevron-down text-gray-400"></i>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Message -->
                        <div>
                            <label for="message" class="block text-gray-700 font-medium mb-2">Your Message</label>
                            <div class="relative">
                                <div class="absolute top-3 left-3 pointer-events-none">
                                    <i class="fas fa-comment text-gray-400"></i>
                                </div>
                                <textarea id="message" rows="6" class="pl-10 w-full px-4 py-2 border border-gray-300 rounded-md focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 focus:outline-none transition" placeholder="Type your message here..." required></textarea>
                            </div>
                        </div>
                        
                        
                        <!-- Submit Button -->
                        <div class="flex items-center">
                            <button type="submit" class="bg-indigo-600 hover:bg-indigo-700 text-white py-3 px-6 rounded-md font-medium focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-indigo-500 transition flex items-center">
                                <i class="fas fa-paper-plane mr-2"></i>
                                Send Message
                            </button>
                            <div class="ml-4 text-sm text-gray-500">
                                <i class="fas fa-shield-alt text-green-500 mr-1"></i>
                                Your information is secure and encrypted
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- FAQ Section -->
        <div class="mt-16">
            <h2 class="text-2xl font-bold mb-8 text-center">Frequently Asked Questions</h2>
            
            <div class="grid md:grid-cols-2 gap-6 max-w-4xl mx-auto">
                <!-- FAQ Item 1 -->
                <div class="bg-white p-6 rounded-lg shadow-md border hover:shadow-lg transition">
                    <h3 class="font-semibold text-lg mb-2 flex items-center">
                        <i class="fas fa-question-circle text-indigo-500 mr-2"></i>
                        How do I reset my password?
                    </h3>
                    <p class="text-gray-600">You can reset your password by clicking on the "Forgot Password" link on the login page. We'll send you an email with instructions to create a new password.</p>
                </div>
                
                <!-- FAQ Item 2 -->
                <div class="bg-white p-6 rounded-lg shadow-md border hover:shadow-lg transition">
                    <h3 class="font-semibold text-lg mb-2 flex items-center">
                        <i class="fas fa-question-circle text-indigo-500 mr-2"></i>
                        How can I schedule an exam?
                    </h3>
                    <p class="text-gray-600">Faculty members can schedule exams through their dashboard. Simply navigate to "Exam Management" and follow the prompts to create a new exam.</p>
                </div>
                
                <!-- FAQ Item 3 -->
                <div class="bg-white p-6 rounded-lg shadow-md border hover:shadow-lg transition">
                    <h3 class="font-semibold text-lg mb-2 flex items-center">
                        <i class="fas fa-question-circle text-indigo-500 mr-2"></i>
                        What browsers are supported?
                    </h3>
                    <p class="text-gray-600">eExams supports the latest versions of Chrome, Firefox, Safari, and Edge. For the best experience, we recommend keeping your browser updated.</p>
                </div>
                
                <!-- FAQ Item 4 -->
                <div class="bg-white p-6 rounded-lg shadow-md border hover:shadow-lg transition">
                    <h3 class="font-semibold text-lg mb-2 flex items-center">
                        <i class="fas fa-question-circle text-indigo-500 mr-2"></i>
                        How secure are the online exams?
                    </h3>
                    <p class="text-gray-600">Our platform includes advanced security features such as browser lockdown, AI proctoring, and randomized questions to ensure exam integrity.</p>
                </div>
            </div>
            
            <div class="text-center mt-8">
                
            </div>
        </div>
        
    <!-- Back to Top Button -->
    <a href="#" class="fixed bottom-6 right-6 bg-indigo-600 text-white p-3 rounded-full shadow-lg hover:bg-indigo-700 transition">
        <i class="fas fa-arrow-up"></i>
    </a>

    <!-- Simple JavaScript for mobile menu toggle (in a real project, you might use more sophisticated JS) -->
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const mobileMenuButton = document.querySelector('.md\\:hidden button');
            const mobileMenu = document.querySelector('.md\\:hidden.hidden');
            
            mobileMenuButton.addEventListener('click', function() {
                mobileMenu.classList.toggle('hidden');
            });
        });
    </script>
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