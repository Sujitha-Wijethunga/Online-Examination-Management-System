 <%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
 <head>
 <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Account - School Management System</title>
    <link rel="stylesheet" href="Home Page.css">
    <link rel="stylesheet" href="./Styles/admin-profile.css">
    <link rel="stylesheet" href="./Styles/header3.css">
     <link rel="stylesheet" href="./Styles/footer3.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&family=Quicksand:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="./Styles/navbar.js" defer></script>
</head>
<body>
<br>
    <div class="header-placeholder"></div>

    <div class="profile-container">
        <c:forEach var="cus" items="${cusDetails}">
            <c:set var="id" value="${cus.id}"/>
            <c:set var="name" value="${cus.name}"/>
            <c:set var="email" value="${cus.email}"/>
            <c:set var="phone" value="${cus.phone}"/>
            <c:set var="uName" value="${cus.userName}"/>
            <c:set var="passwrd" value="${cus.passWord}"/>

            <div class="profile-header">
                <div class="admin-info">
                    <div class="profile-picture">
                        <img src="./Styles/admin2.jpg" alt="Admin Profile Picture">
                    </div>
                    <div class="admin-details">
                        <h1>${cus.name}</h1>
                        
                    </div>
                </div>
            </div>

            <div class="admin-details-section">
                <h2 class="section-title">Administrator Details</h2>
                <div class="details-grid">
                    <div class="detail-item">
                        <span class="detail-label">ID:</span>
                        <span class="detail-value">${cus.id}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Name:</span>
                        <span class="detail-value">${cus.name}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Email:</span>
                        <span class="detail-value">${cus.email}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Phone:</span>
                        <span class="detail-value">${cus.phone}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">Username:</span>
                        <span class="detail-value">${cus.userName}</span>
                    </div>
                </div>
            </div>


            <div class="quick-actions">
                <c:url value="AdminUpdate.jsp" var="cusUpdate">
                    <c:param name="id" value="${id}"/>
                    <c:param name="name" value="${name}"/>
                    <c:param name="email" value="${email}"/>
                    <c:param name="phone" value="${phone}"/>
                    <c:param name="userName" value="${uName}"/>
                    <c:param name="psw" value="${passwrd}"/>
                </c:url>
                
                <button class="action-button">
                    <i class="fas fa-table"></i>
                    <a href="QuestionReader.jsp">Question Bank</a>
                </button>
                
                <button class="action-button">
                    <i class="fas fa-clock"></i>
                    <a href="insert1.jsp">Add Timetable</a>
                </button>
                <button class="action-button">
                    <i class="fas fa-chart-bar"></i>
                    <a href="Reports.html">View Reports</a>
                </button>
                
                <button class="action-button">
                    <i class="fas fa-chart-bar"></i>
                    <a href="Reports.html">Settings</a>
                </button>
            </div>

            <div class="recent-activity">
                <h2 class="section-title">Recent Activity</h2>
                <div class="activity-list">
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-calendar-plus"></i>
                        </div>
                        <div class="activity-content">
                            <div class="activity-title">New Event Created: Annual Sports Meet</div>
                            <div class="activity-time">2 hours ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-user-edit"></i>
                        </div>
                        <div class="activity-content">
                            <div class="activity-title">Updated Teacher Profile: Sarah Johnson</div>
                            <div class="activity-time">5 hours ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-book"></i>
                        </div>
                        <div class="activity-content">
                            <div class="activity-title">New Course Added: Advanced Mathematics</div>
                            <div class="activity-time">1 day ago</div>
                        </div>
                    </div>
                    <div class="activity-item">
                        <div class="activity-icon">
                            <i class="fas fa-bell"></i>
                        </div>
                        <div class="activity-content">
                            <div class="activity-title">System Maintenance Scheduled</div>
                            <div class="activity-time">2 days ago</div>
                        </div>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <div class="footer-placeholder"></div>

    <script>
        // Load header
        fetch('./Styles/Guwani/Header3.html')
            .then(response => response.text())
            .then(data => {
                document.querySelector('.header-placeholder').innerHTML = data;
            });

        // Load footer
        fetch('./Styles/Footer3.html')
            .then(response => response.text())
            .then(data => {
                document.querySelector('.footer-placeholder').innerHTML = data;
            });
    </script>