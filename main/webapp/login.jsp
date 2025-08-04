<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
<h2>Customer Login</h2>
<% if(request.getAttribute("error") != null) { %>
    <div class="error"><%= request.getAttribute("error") %></div>
<% } %>
<form action="LoginServlet" method="post">
    <label>User ID:</label><input type="text" name="userID" required>
    <label>Password:</label><input type="password" name="password" required>
    <button type="submit">Login</button>
</form>
<p>New user? <a href="register.jsp">Register</a></p>
<p>Admin Login <a href="adminLogin.jsp">Register</a></p>
</div>
</body>
</html>
