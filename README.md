# QuestionBank

A Java EE web application for managing an academic exam question bank. Admins can add, update, and delete questions categorised by subject, difficulty level, question type, and marks. Students can register, log in, manage their profiles, and raise support tickets. Developed using JSP, Servlets, and MySQL, deployed on the Apache Tomcat web server.

---

## Features

**Admin**
- Secure admin login
- Add new questions with title, type, subject, difficulty, answer, marks, and target user group
- View, update, and delete existing questions
- Manage admin account profile

**Student**
- Student registration and login
- View and manage personal account profile
- Submit and view support tickets (by category, subject, and message)

**General**
- Home page, About Us, and Contact Us pages
- Input validation (e.g., question title minimum length)
- MVC architecture using Servlets as controllers and JSP as views

---

## Tech Stack

| Layer      | Technology                        |
|------------|-----------------------------------|
| Frontend   | JSP, HTML, CSS                    |
| Backend    | Java Servlets (Java EE)           |
| Database   | MySQL                             |
| Server     | Apache Tomcat                     |
| IDE        | Eclipse (Dynamic Web Project)     |
| Libraries  | JSTL 1.2, MySQL Connector/J 5.1   |

---

## Project Structure

```
QuestionBank2/
├── src/
│   ├── QuestionHandler/          # Admin & question management
│   │   ├── Question.java
│   │   ├── Admin.java
│   │   ├── QuestionInsert.java
│   │   ├── QuestionUpdate.java
│   │   ├── QuestionDelete.java
│   │   ├── QuestionDbUtil.java
│   │   ├── AdminDbUtilE.java
│   │   ├── AdminUpdateE.java
│   │   ├── LoginServletE.java
│   │   ├── DBConnect.java
│   │   ├── TitleLength.java       # Custom validation exception
│   │   └── UsernameLengthE.java
│   │
│   ├── ExaminationPackage/        # Student management & tickets
│   │   ├── Student.java
│   │   ├── TicketModel.java
│   │   ├── TicketController.java
│   │   ├── studentDBUtil.java
│   │   ├── LoginServletStd.java
│   │   ├── InsertServlet.java
│   │   ├── UpdateServlet.java
│   │   ├── DeleteServlet.java
│   │   ├── GetAllServlet.java
│   │   └── DBConnection.java
│   │
│   ├── ExaminationPakage/         # Exam registration module
│   │   ├── ExamModel.java
│   │   ├── ExamController.java
│   │   ├── InsertServlet2.java
│   │   ├── UpdateServlet2.java
│   │   ├── DeleteServlet2.java
│   │   ├── GetAllServlet2.java
│   │   └── DBconnection.java
│   │
│   └── onlineexamination/         # Online exam module
│       ├── Exammodel.java
│       ├── Examcontrol.java
│       ├── Insertservlet1.java
│       ├── Updateservlet1.java
│       ├── Deleteservlet1.java
│       ├── Getallsavelet1.java
│       └── DBconnection.java
│
└── WebContent/
    ├── HomePage.jsp
    ├── AddQuestion.jsp
    ├── QuestionReader.jsp
    ├── UpdateQuestion.jsp
    ├── QuestionDelete.jsp
    ├── LoginE.jsp                 # Admin login
    ├── AdminAccountE.jsp
    ├── AdminUpdate.jsp
    ├── LoginStd.jsp               # Student login
    ├── StudentAccount.jsp
    ├── ticketInset.jsp
    ├── ticketDetails.jsp
    ├── AboutUs.jsp
    ├── Contact.jsp
    ├── Display.jsp
    ├── Unsuccess.jsp / done.jsp / wrong.jsp
    └── Styles/                    # CSS and image assets
```

---

## Getting Started

### Prerequisites

- Java JDK 8+
- Apache Tomcat 9+
- MySQL 5.7+
- Eclipse IDE for Enterprise Java Developers (or equivalent)

### Setup

1. **Import** the project into Eclipse (`File > Import > Existing Projects into Workspace`).

2. **Create the MySQL database:**

   ```sql
   CREATE DATABASE questionbank;
   USE questionbank;

   CREATE TABLE admin (
       id INT AUTO_INCREMENT PRIMARY KEY,
       name VARCHAR(100),
       email VARCHAR(100),
       phone VARCHAR(20),
       userName VARCHAR(100),
       passWord VARCHAR(100)
   );

   CREATE TABLE questions (
       id INT AUTO_INCREMENT PRIMARY KEY,
       title VARCHAR(255),
       type VARCHAR(100),
       users VARCHAR(100),
       question TEXT,
       difficulty VARCHAR(50),
       answer TEXT,
       marks VARCHAR(50),
       subject VARCHAR(100),
       used VARCHAR(50)
   );

   CREATE TABLE students (
       id INT AUTO_INCREMENT PRIMARY KEY,
       name VARCHAR(100),
       email VARCHAR(100),
       phone VARCHAR(20),
       userName VARCHAR(100),
       passWord VARCHAR(100)
   );

   CREATE TABLE tickets (
       id INT AUTO_INCREMENT PRIMARY KEY,
       student_name VARCHAR(100),
       student_id VARCHAR(50),
       faculty VARCHAR(100),
       contact_number VARCHAR(20),
       category VARCHAR(100),
       subject VARCHAR(255),
       message TEXT
   );
   ```

3. **Update the DB connection** in each `DBConnect.java` / `DBConnection.java` / `DBconnection.java`:

   ```java
   String url = "jdbc:mysql://localhost:3306/questionbank";
   String user = "root";
   String password = "your_password";
   ```

4. **Add Tomcat** as your server in Eclipse, then right-click the project → `Run As > Run on Server`.

5. Navigate to `http://localhost:8080/QuestionBank2/HomePage.jsp`.

---

## Security Notes

> ⚠️ This project is intended for educational/demo purposes. Before deploying to production:

- **SQL Injection:** Queries use raw string concatenation — replace with `PreparedStatement`.
- **Password Hashing:** Passwords are stored in plain text — use a hashing algorithm like BCrypt.
- **Session Management:** Add proper session handling to protect admin and student routes.

---

## License

This project is open source and available for educational use.
