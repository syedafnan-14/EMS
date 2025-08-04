<%@ page import="java.util.*, com.electricity.dao.BillDAO" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%
    String[] selectedIds = request.getParameterValues("billId");
    String totalAmount = request.getParameter("totalAmount");

    if (selectedIds == null || selectedIds.length == 0) {
        request.setAttribute("error", "No bills selected.");
        request.getRequestDispatcher("viewPayBill.jsp").forward(request, response);
        return;
    }

    BillDAO dao = new BillDAO();
    List<Map<String, Object>> allBills = dao.getAllBills();
    List<Map<String, Object>> selectedBills = new ArrayList<>();

    for (String id : selectedIds) {
        for (Map<String, Object> bill : allBills) {
            if (String.valueOf(bill.get("BillID")).equals(id)) {
                selectedBills.add(bill);
            }
        }
    }
%>
<html>
<head>
<title>Confirm Bills</title>
<link rel="stylesheet" href="css/style.css">
<style>
table { width: 100%; border-collapse: collapse; background: white; color: black; }
th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
#totalAmount { font-weight: bold; font-size: 18px; color: yellow; }
</style>
<script>
function updateTotal() {
    let checkboxes = document.querySelectorAll(".billCheckbox");
    let total = 0;
    checkboxes.forEach(cb => {
        if (cb.checked) {
            total += parseFloat(cb.getAttribute("data-amount"));
        }
    });
    document.getElementById("totalAmount").innerText = total.toFixed(2);
    document.getElementById("hiddenTotal").value = total.toFixed(2);
}
</script>
</head>
<body>
<jsp:include page="navbar.jsp" />

<div class="container">
<h2>Confirm Bills for Payment</h2>
<form action="payment.jsp" method="post">
    <table>
        <tr>
            <th>Select</th>
            <th>Consumer No.</th>
            <th>Bill Number</th>
            <th>Bill Date</th>
            <th>Billing Period</th>
            <th>Due Date</th>
            <th>Amount</th>
        </tr>
        <% for (Map<String, Object> bill : selectedBills) { %>
        <tr>
            <td>
                <input type="checkbox" name="billId" value="<%= bill.get("BillID") %>"
                       class="billCheckbox" checked
                       data-amount="<%= bill.get("Amount") %>" onclick="updateTotal()">
            </td>
            <td><%= bill.get("CustomerID") %></td>
            <td><%= bill.get("BillNumber") %></td>
            <td><%= bill.get("BillDate") %></td>
            <td><%= bill.get("BillingPeriod") %></td>
            <td><%= bill.get("DueDate") %></td>
            <td>₹ <%= bill.get("Amount") %></td>
        </tr>
        <% } %>
    </table>
    <br>
    <p>Total Amount Payable: ₹ <span id="totalAmount"><%= totalAmount %></span></p>
    <input type="hidden" name="totalAmount" id="hiddenTotal" value="<%= totalAmount %>">
    <button type="submit">Proceed to Payment</button>
    <button type="button" onclick="window.history.back()">Back</button>
</form>
</div>
</body>
</html>
