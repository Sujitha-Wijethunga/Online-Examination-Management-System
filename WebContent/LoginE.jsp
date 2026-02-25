<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login Page</title>
<link rel="stylesheet" href="./Styles/Login.css">
</head>
<body>

<div style="display: flex; justify-content: center; gap: 50px; padding: 40px;">

    <div class="container">

    <!-- Admin Login -->
    <div class="login-box">
        <h1>  Admin Login</h1>
        <div class="form">
        <form action="loginE" method="post">
            <div class="form-group">
                <label for="uName">User Name:</label>
                <input type="text" name="uName" id="uName" required>
            </div>
            <div class="form-group">
                <label for="uPass">Password:</label>
                <input type="password" name="uPass" id="uPass" required>
            </div>
            <input type="submit" name="submit" value="Login">
        </form>
        </div>
    </div>
    
    </div>
	<div class="container">
    <!-- Student Login -->
    <div class="login-box">
        <h1>  Student Login</h1>
        <form action="LoginServletStd" method="post" id="std">
            <div class="form-group">
                <label for="stdUname">User Name:</label>
                <input type="text" name="uName" id="stdUname">
            </div>
            <div class="form-group">
                <label for="stdPass">Password:</label>
                <input type="password" name="uPass" id="stdPass">
            </div>
            <input type="submit" name="submit" value="Login">
        </form>
    </div>

</div>


</div>

</body>
</html>

</body>
</html>