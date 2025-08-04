<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    String[] selectedBills = request.getParameterValues("billId");
    String totalAmount = request.getParameter("totalAmount");

    if (selectedBills == null || selectedBills.length == 0) {
        request.setAttribute("error", "No bills selected.");
        request.getRequestDispatcher("viewPayBill.jsp").forward(request, response);
        return;
    }
%>
<html>
<head>
<title>Payment</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
<h2>Payment</h2>
<p>You are paying for <%= selectedBills.length %> bill(s). Total Amount: ₹ <%= totalAmount %></p>

<form action="PaymentServlet" method="post">
    <input type="hidden" name="totalAmount" value="<%= totalAmount %>">
    <% for (String billId : selectedBills) { %>
        <input type="hidden" name="billId" value="<%= billId %>">
    <% } %>

    <label>Select Payment Method:</label>
    <select name="paymentMethod" required>
        <option value="">Select</option>
        <option value="Credit Card">Credit Card</option>
        <option value="Debit Card">Debit Card</option>
        <option value="Net Banking">Net Banking</option>
    </select>

    <button type="submit">Pay Now</button>
    <button type="button" onclick="window.history.back()">Back</button>
</form>
</div>
</body>
</html>
