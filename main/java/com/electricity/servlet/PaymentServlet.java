package com.electricity.servlet;

import com.electricity.dao.DBConnection;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.Random;

public class PaymentServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String[] billIds = req.getParameterValues("billId");
        String paymentMethod = req.getParameter("paymentMethod");
        String totalAmount = req.getParameter("totalAmount");

        if (billIds == null || billIds.length == 0) {
            resp.sendRedirect("viewPayBill.jsp");
            return;
        }

        try (Connection con = DBConnection.getConnection()) {
            con.setAutoCommit(false);

            // Insert Payment record
            int paymentId = new Random().nextInt(1000000);
            PreparedStatement psPay = con.prepareStatement(
                "INSERT INTO Payment (PaymentID, CustomerID, BillID, PaymentDate, Amount, PaymentMethod, PGCharge) VALUES (?, ?, ?, CURRENT_DATE, ?, ?, ?)"
            );

            // Insert Transaction record
            int transactionId = new Random().nextInt(1000000);
            PreparedStatement psTxn = con.prepareStatement(
                "INSERT INTO Transaction (TransactionID, PaymentID, CardNumber, CardHolderName, ExpiryDate, CVV, TransactionDate) VALUES (?, ?, ?, ?, ?, ?, CURRENT_DATE)"
            );

            for (String billId : billIds) {
                psPay.setInt(1, paymentId);
                psPay.setString(2, "1000000000001"); // Dummy CustomerID
                psPay.setInt(3, Integer.parseInt(billId));
                psPay.setBigDecimal(4, new java.math.BigDecimal(totalAmount));
                psPay.setString(5, paymentMethod);
                psPay.setBigDecimal(6, new java.math.BigDecimal("10.00")); // PGCharge
                psPay.executeUpdate();

                // Mark Bill as Paid
                PreparedStatement psUpdate = con.prepareStatement("UPDATE Bill SET IsPaid = true WHERE BillID=?");
                psUpdate.setInt(1, Integer.parseInt(billId));
                psUpdate.executeUpdate();
            }

            psTxn.setInt(1, transactionId);
            psTxn.setInt(2, paymentId);
            psTxn.setString(3, "0000000000000000");
            psTxn.setString(4, "N/A");
            psTxn.setString(5, "MM/YY");
            psTxn.setString(6, "000");
            psTxn.executeUpdate();

            con.commit();

            resp.sendRedirect("invoice.jsp?paymentId=" + paymentId + "&transactionId=" + transactionId);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Payment failed. Try again.");
            req.getRequestDispatcher("payment.jsp").forward(req, resp);
        }
    }
}
