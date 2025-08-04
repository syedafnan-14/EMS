package com.electricity.dao;

import java.sql.*;
import java.util.*;

public class BillDAO {
    public List<Map<String, Object>> getAllBills() {
        List<Map<String, Object>> bills = new ArrayList<>();
        String sql = "SELECT * FROM Bill";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> bill = new HashMap<>();
                bill.put("BillID", rs.getInt("BillID"));
                bill.put("CustomerID", rs.getString("CustomerID"));
                bill.put("BillNumber", rs.getInt("BillNumber"));
                bill.put("Amount", rs.getBigDecimal("Amount"));
                bill.put("IsPaid", rs.getBoolean("IsPaid"));
                bill.put("BillDate", rs.getDate("BillDate"));
                
                // Dummy data for now
                bill.put("BillingPeriod", "01-Jul-2025 to 31-Jul-2025");
                bill.put("DueDate", "2025-08-15");
                
                bills.add(bill);
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return bills;
    }
}
