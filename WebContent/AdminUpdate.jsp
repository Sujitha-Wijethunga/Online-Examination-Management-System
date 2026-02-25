<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<!-- Catching values from userAccount.jsp -->
	
	<%
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String userName = request.getParameter("userName");
		String password = request.getParameter("passwrd");
	%>

	<form action="AdminUpdateE" method="post">
		Customer ID : <input type="text" name="cusID" value="<%=id %>" readonly> <br>
		Name : <input type="text" name="name" value="<%=name %>"> <br>
		Phone Number : <input type="text" name="phone" value="<%=phone %>"> <br>
		Email : <input type="text" name="mail" value="<%=email %>"> <br>
		User Name :  <input type="text" name="uName" value="<%=userName %>"> <br>
		Password : <input type="password" name="psw" value="<%=password %>"> <br>
		
		<input type="submit" name="submit" value="Update Data"> <br>
		
	
	</form>


</body>
</html>