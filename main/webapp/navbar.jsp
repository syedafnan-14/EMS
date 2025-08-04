<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession sessionObj = request.getSession(false);
    String loggedUser = (sessionObj != null) ? (String) sessionObj.getAttribute("userID") : null;
%>
<style>
.navbar {
    background-color: #800080; /* Electric Purple */
    padding: 10px 20px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    color: white;
    font-family: Arial, sans-serif;
}
.navbar-left {
    font-size: 20px;
    font-weight: bold;
}
.navbar-right a {
    color: white;
    text-decoration: none;
    margin-left: 20px;
    font-weight: bold;
}
.navbar-right a:hover {
    text-decoration: underline;
}
.logout-btn {
    background: red;
    padding: 5px 12px;
    border: none;
    border-radius: 5px;
    color: white;
    font-weight: bold;
    cursor: pointer;
}
</style>

<div class="navbar">
    <div class="navbar-left">⚡ Electricity Portal</div>
    <div class="navbar-right">
        <a href="home.jsp">Home</a>
        <a href="viewPayBill.jsp">View/Pay Bills</a>
        <a href="billHistory.jsp">Bill History</a>
        <a href="complaintRegistration.jsp">Register Complaint</a>
        <a href="complaintStatus.jsp">Complaint Status</a>

        
        <% if (loggedUser != null) { %>
            <form action="logout.jsp" method="post" style="display:inline;">
                <button class="logout-btn">Logout</button>
            </form>
        <% } %>
    </div>
</div>
