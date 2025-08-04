<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj == null || sessionObj.getAttribute("userID") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
<title>Electricity Management - Home</title>
<link rel="stylesheet" href="css/style.css">
<style>
.dashboard {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
    margin-top: 20px;
}
.dashboard button {
    padding: 15px;
    font-size: 16px;
    background: #ff00ff;
    border: none;
    border-radius: 8px;
    color: white;
    font-weight: bold;
    cursor: pointer;
    transition: background 0.3s;
}
.dashboard button:hover {
    background: #d600d6;
}
.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
}
.logout-btn {
    background: red;
    padding: 8px 15px;
    border: none;
    border-radius: 6px;
    color: white;
    font-weight: bold;
    cursor: pointer;
}
</style>
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
    <div class="header">
        <h2>Welcome, <%= sessionObj.getAttribute("userID") %></h2>
        <form action="logout.jsp" method="post">
            <button class="logout-btn">Logout</button>
        </form>
    </div>

    <div class="dashboard">
        <form action="viewBills.jsp"><button>📄 View Bills</button></form>
        <form action="viewPayBill.jsp"><button>📄 View / Pay Bills</button></form>

        <form action="billHistory.jsp"><button>📜 Bill History</button></form>
        <form action="complaintRegistration.jsp"><button>📝 Register Complaint</button></form>
        <form action="complaintStatus.jsp"><button>🔍 Complaint Status</button></form>
    </div>
</div>
</body>
</html>
