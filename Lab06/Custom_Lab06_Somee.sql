-- ============================================================
-- FULL DATABASE SCRIPT: COMPATIBLE WITH LAB 04 and LAB 06
-- Run this directly in your Somee SSMS window.
-- ============================================================

USE PVFC_db; 
GO

-- 1. DROP EXISTING TABLES IN CORRECT ORDER
IF OBJECT_ID('dbo.Order_line_t', 'U') IS NOT NULL DROP TABLE dbo.Order_line_t;
IF OBJECT_ID('dbo.ORDER_t', 'U')      IS NOT NULL DROP TABLE dbo.ORDER_t;
IF OBJECT_ID('dbo.Users', 'U')        IS NOT NULL DROP TABLE dbo.Users;
IF OBJECT_ID('dbo.PRODUCT_t', 'U')    IS NOT NULL DROP TABLE dbo.PRODUCT_t;
IF OBJECT_ID('dbo.CUSTOMER_t', 'U')   IS NOT NULL DROP TABLE dbo.CUSTOMER_t;
GO

-- 2. CREATE CUSTOMER TABLE
CREATE TABLE dbo.CUSTOMER_t (
    Customer_Id INT PRIMARY KEY,
    Customer_Name VARCHAR(255) NOT NULL,
    Customer_Address VARCHAR(255),
    Customer_City VARCHAR(255),
    Customer_State VARCHAR(50),
    Postal_Code VARCHAR(20)
);
GO

-- 3. CREATE USERS TABLE (Lab 04 expects "Users", "User_Password", "User_Role")
CREATE TABLE dbo.Users (
    UserId INT IDENTITY(1,1) PRIMARY KEY,
    Username VARCHAR(50) NOT NULL UNIQUE,
    User_Password VARCHAR(50) NOT NULL,
    User_Role VARCHAR(20) NOT NULL,
    Customer_Id INT NULL FOREIGN KEY REFERENCES dbo.CUSTOMER_t(Customer_Id) ON DELETE CASCADE
);
GO

-- 4. CREATE PRODUCT TABLE
CREATE TABLE dbo.PRODUCT_t (
    Product_Id INT PRIMARY KEY,
    Product_Description VARCHAR(255),
    Product_Finish VARCHAR(50),
    Standard_Price DECIMAL(10,2)
);
GO

-- 5. CREATE ORDER TABLE
CREATE TABLE dbo.ORDER_t (
    Order_Id INT PRIMARY KEY,
    Customer_Id INT FOREIGN KEY REFERENCES dbo.CUSTOMER_t(Customer_Id) ON DELETE CASCADE,
    Order_Date DATETIME
);
GO

-- 6. CREATE ORDER LINE TABLE
CREATE TABLE dbo.Order_line_t (
    Order_Id INT FOREIGN KEY REFERENCES dbo.ORDER_t(Order_Id) ON DELETE CASCADE,
    Product_Id INT FOREIGN KEY REFERENCES dbo.PRODUCT_t(Product_Id) ON DELETE CASCADE,
    Ordered_Quantity INT,
    PRIMARY KEY (Order_Id, Product_Id)
);
GO

-- ============================================================
-- INSERT INITIAL DATA
-- ============================================================

INSERT INTO dbo.PRODUCT_t (Product_Id, Product_Description, Product_Finish, Standard_Price) VALUES
(1, 'End Table', 'Cherry', 175.00),
(2, 'Coffee Table', 'Natural Ash', 200.00),
(3, 'Computer Desk', 'Walnut', 375.00),
(4, 'Dining Table', 'Oak', 500.00),
(5, 'Bookshelf', 'Pine', 150.00);
GO

INSERT INTO dbo.Users (Username, User_Password, User_Role, Customer_Id) 
VALUES ('admin', 'admin123', 'admin', NULL);
GO

INSERT INTO dbo.CUSTOMER_t (Customer_Id, Customer_Name, Customer_Address, Customer_City, Customer_State, Postal_Code) 
VALUES (1000, 'John Doe', '123 Main St', 'New York', 'NY', '10001');

INSERT INTO dbo.Users (Username, User_Password, User_Role, Customer_Id) 
VALUES ('john', 'john123', 'customer', 1000);
GO
