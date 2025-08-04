<%@ page import="java.util.*, com.electricity.dao.BillDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    BillDAO billDAO = new BillDAO();
    List<Map<String, Object>> bills = billDAO.getAllBills();
%>
<html>
<head>
<title>Usage History</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
<h2>Electricity Usage History</h2>
<table>
<tr>
    <th>Bill Date</th>
    <th>Billing Period</th>
    <th>Due Date</th>
    <th>Amount</th>
    <th>Status</th>
    <th>Payment Date</th>
    <th>Mode</th>
    <th>Download</th>
</tr>
<% for (Map<String, Object> bill : bills) { %>
<tr>
    <td><%= bill.get("BillDate") %></td>
    <td><%= bill.get("BillingPeriod") %></td>
    <td><%= bill.get("DueDate") %></td>
    <td>₹ <%= bill.get("Amount") %></td>
    <td><%= ((Boolean)bill.get("IsPaid")) ? "Paid" : "Unpaid" %></td>
    <td><%= ((Boolean)bill.get("IsPaid")) ? new java.util.Date() : "-" %></td>
    <td><%= ((Boolean)bill.get("IsPaid")) ? "Online" : "-" %></td>
    <td><button>Download PDF</button></td>
</tr>
<% } %>
</table>
</div>
</body>
</html>
