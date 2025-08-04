<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
<h2>Customer Registration</h2>
<% if(request.getAttribute("error") != null) { %>
    <div class="error"><%= request.getAttribute("error") %></div>
<% } %>
<form action="RegisterServlet" method="post">
    <label>Consumer Number:</label><input type="text" name="customerID" required>
    <label>Title:</label>
    <select name="title" required>
        <option value="">Select</option><option>Mr</option><option>Mrs</option><option>Miss</option>
    </select>
    <label>Name:</label><input type="text" name="customerName" required>
    <label>Email:</label><input type="email" name="email" required>
    <label>Mobile:</label><input type="text" name="mobileNumber" required>
    <label>User ID:</label><input type="text" name="userID" required>
    <label>Password:</label><input type="password" name="password" required>
    <label>Confirm Password:</label><input type="password" name="confirmPassword" required>
    <button type="submit">Register</button>
</form>
<p>Already registered? <a href="login.jsp">Login</a></p>
</div>
</body>
</html>
