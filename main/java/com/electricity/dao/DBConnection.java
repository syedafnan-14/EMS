package com.electricity.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class DBConnection {
    private static final String URL = "jdbc:derby:ElectricityDB;create=true";
    private static final String USER = "";
    private static final String PASSWORD = "";

    private static Connection connection;
  
    static {
        try {
            Class.forName("org.apache.derby.jdbc.EmbeddedDriver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
            createTables();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws SQLException {
        if (connection == null || connection.isClosed()) {
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        }
        return connection;
    }

    private static void createTables() {
        try (Statement stmt = connection.createStatement()) {

            // Customer Table
            stmt.executeUpdate("""
                CREATE TABLE Customer (
                    CustomerID VARCHAR(13) PRIMARY KEY,
                    Title VARCHAR(10),
                    CustomerName VARCHAR(50),
                    Email VARCHAR(100),
                    MobileNumber VARCHAR(15),
                    UserID VARCHAR(20),
                    Password VARCHAR(30)
                )
            """);

        } catch (SQLException e) {
            // Ignore "already exists" error
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Bill Table
            stmt.executeUpdate("""
                CREATE TABLE Bill (
                    BillID INT PRIMARY KEY,
                    CustomerID VARCHAR(13),
                    BillNumber INT,
                    Amount DECIMAL(10, 2),
                    IsPaid BOOLEAN,
                    BillDate DATE,
                    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
                )
            """);
            
            

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Payment Table
            stmt.executeUpdate("""
                CREATE TABLE Payment (
                    PaymentID INT PRIMARY KEY,
                    CustomerID VARCHAR(13),
                    BillID INT,
                    PaymentDate DATE,
                    Amount DECIMAL(10, 2),
                    PaymentMethod VARCHAR(20),
                    PGCharge DECIMAL(10, 2),
                    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
                    FOREIGN KEY (BillID) REFERENCES Bill(BillID)
                )
            """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Complaint Table
            stmt.executeUpdate("""
                CREATE TABLE Complaint (
                    ComplaintID VARCHAR(13) PRIMARY KEY,
                    CustomerID VARCHAR(13),
                    ComplaintType VARCHAR(50),
                    Category VARCHAR(50),
                    ContactPerson VARCHAR(50),
                    Landmark VARCHAR(100),
                    ConsumerNumber VARCHAR(13),
                    ProblemDescription CLOB,
                    MobileNumber VARCHAR(15),
                    Address CLOB,
                    ComplaintDate DATE,
                    Status VARCHAR(20),
                    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
                )
            """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }

        try (Statement stmt = connection.createStatement()) {

            // Transaction Table
            stmt.executeUpdate("""
                CREATE TABLE Transaction (
                    TransactionID INT PRIMARY KEY,
                    PaymentID INT,
                    CardNumber VARCHAR(16),
                    CardHolderName VARCHAR(50),
                    ExpiryDate VARCHAR(5),
                    CVV VARCHAR(3),
                    TransactionDate DATE,
                    FOREIGN KEY (PaymentID) REFERENCES Payment(PaymentID)
                )
            """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }
        
        try (Statement stmt = connection.createStatement()) {

            // Transaction Table
            stmt.executeUpdate("""
                CREATE TABLE Admin (
    AdminID INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Username VARCHAR(50) UNIQUE NOT NULL,
    Password VARCHAR(255) NOT NULL
)

              """);

        } catch (SQLException e) {
            if (!e.getSQLState().equals("X0Y32")) e.printStackTrace();
        }
        insertDummyBills();
    }
    private static void insertDummyBills() {
        try (Statement stmt = connection.createStatement()) {
            ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM Bill");
            rs.next();
            if (rs.getInt(1) == 0) {
                stmt.executeUpdate("""
                    INSERT INTO Bill (BillID, CustomerID, BillNumber, Amount, IsPaid, BillDate) VALUES
                    (1, '1000000000001', 50001, 1250.50, false, DATE('2025-07-01')),
                    (2, '1000000000001', 50002, 980.75, false, DATE('2025-08-01')),
                    (3, '1000000000002', 50003, 1400.00, true, DATE('2025-06-01'))
                """);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    
}
