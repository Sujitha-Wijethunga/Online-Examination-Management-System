<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Student Dashboard</title>
<link rel="stylesheet" href="./Styles/Guwani/StdAcc.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>

<div class="dashboard">
    <div class="sidebar">
        <div class="profile-section">
            <div class="profile-image">
                <i class="fas fa-user-circle"></i>
            </div>
            <c:forEach var="cus" items="${cusDetails}" begin="0" end="0">
                <h2>${cus.name}</h2>
                <p class="student-id">ID: ${cus.id}</p>
            </c:forEach>
        </div>
        <nav class="sidebar-nav">
            <a href="#" class="active"><i class="fas fa-home"></i> Dashboard</a>
         
    </div>

    <main class="main-content">
        <div class="header">
            <h1>Student Dashboard</h1>
            <div class="header-actions">
                <button class="notification-btn"><i class="fas fa-bell"></i></button>
                <button class="profile-btn"><i class="fas fa-user"></i></button>
            </div>
        </div>

        <div class="dashboard-grid">
            <div class="card profile-card">
                <h2>Profile Information</h2>
                <c:forEach var="cus" items="${cusDetails}">
                    <div class="profile-info">
                        <div class="info-item">
                            <i class="fas fa-id-card"></i>
                            <div>
                                <label>Student ID</label>
                                <p>${cus.id}</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-user"></i>
                            <div>
                                <label>Name</label>
                                <p>${cus.name}</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-envelope"></i>
                            <div>
                                <label>Email</label>
                                <p>${cus.email}</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-phone"></i>
                            <div>
                                <label>Phone</label>
                                <p>${cus.phone}</p>
                            </div>
                        </div>
                        <div class="info-item">
                            <i class="fas fa-user-circle"></i>
                            <div>
                                <label>Username</label>
                                <p>${cus.userName}</p>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <button class="edit-profile-btn"><i class="fas fa-ticket"></i><a href="ticketInset.jsp" style='color: inherit; text-decoration: none;'> Raise Ticket </a></button>
            </div>

            <div class="card quick-stats">
                <h2>Quick Stats</h2>
                <div class="stats-grid">
                    <div class="stat-item">
                        <i class="fas fa-book-open"></i>
                        <h3>Current Courses</h3>
                        <p>5</p>
                    </div>
                    <div class="stat-item">
                        <i class="fas fa-clock"></i>
                        <h3>Hours Completed</h3>
                        <p>127</p>
                    </div>
                    <div class="stat-item">
                        <i class="fas fa-star"></i>
                        <h3>GPA</h3>
                        <p>3.8</p>
                    </div>
                    <div class="stat-item">
                        <i class="fas fa-calendar-check"></i>
                        <h3>Attendance</h3>
                        <p>95%</p>
                    </div>
                </div>
            </div>

            <div class="card upcoming-events">
                <h2>Upcoming Events</h2>
                <div class="events-list">
                    <div class="event">
                        <div class="event-date">May 15</div>
                        <div class="event-details">
                            <h4>Mathematics Final Exam</h4>
                            <p>9:00 AM - Hall A</p>
                        </div>
                    </div>
                    <div class="event">
                        <div class="event-date">May 17</div>
                        <div class="event-details">
                            <h4>Science Project Submission</h4>
                            <p>2:00 PM - Lab 3</p>
                        </div>
                    </div>
                    <div class="event">
                        <div class="event-date">May 20</div>
                        <div class="event-details">
                            <h4>Parent-Teacher Meeting</h4>
                            <p>4:00 PM - Conference Room</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
</div>

</body>
</html>