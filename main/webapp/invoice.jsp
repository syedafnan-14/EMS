<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    String paymentId = request.getParameter("paymentId");
    String transactionId = request.getParameter("transactionId");
%>
<html>
<head>
<title>Invoice</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
<h2>Invoice</h2>
<p>Invoice Number: INV<%= transactionId %></p>
<p>Payment ID: <%= paymentId %></p>
<p>Transaction ID: <%= transactionId %></p>
<p>Receipt Number: RCPT<%= transactionId %></p>
<p>Consumer: 1000000000001</p>
<p>Transaction Date: <%= new java.util.Date() %></p>
<p>Transaction Type: Credit</p>
<p>Transaction Amount: Check DB</p>
<p>Status: Success</p>
<a href="usageHistory.jsp">View Usage History</a>
</div>
</body>
</html>
