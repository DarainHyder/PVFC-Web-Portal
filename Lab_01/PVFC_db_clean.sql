-- ============================================================
-- PVFC_db  –  Clean setup script (no USE statement)
-- Run this inside Somee > Databases > PVFC_db > Run scripts > FROM YOUR COMPUTER
-- ============================================================

-- ── Drop in reverse FK order (safe re-run) ──────────────────
IF OBJECT_ID('Order_line_t','U') IS NOT NULL DROP TABLE Order_line_t;
IF OBJECT_ID('ORDER_t','U')      IS NOT NULL DROP TABLE ORDER_t;
IF OBJECT_ID('PRODUCT_t','U')    IS NOT NULL DROP TABLE PRODUCT_t;
IF OBJECT_ID('PRODUCT_LINE_t','U') IS NOT NULL DROP TABLE PRODUCT_LINE_t;
IF OBJECT_ID('CUSTOMER_t','U')   IS NOT NULL DROP TABLE CUSTOMER_t;
GO

-- ── CUSTOMER_t ───────────────────────────────────────────────
CREATE TABLE CUSTOMER_t (
    Customer_Id      INT           PRIMARY KEY,
    Customer_Name    VARCHAR(100)  NOT NULL,
    Customer_Address VARCHAR(200),
    Customer_City    VARCHAR(50),
    Customer_State   CHAR(2),
    Postal_Code      VARCHAR(10)
);
GO

-- ── PRODUCT_LINE_t ───────────────────────────────────────────
CREATE TABLE PRODUCT_LINE_t (
    Product_Line_Id   INT           PRIMARY KEY,
    Product_Line_Name VARCHAR(100)  NOT NULL
);
GO

-- ── PRODUCT_t ────────────────────────────────────────────────
CREATE TABLE PRODUCT_t (
    Product_Id          INT             PRIMARY KEY,
    Product_Description VARCHAR(200)    NOT NULL,
    Product_Finish      VARCHAR(50),
    Standard_Price      DECIMAL(10, 2)  NOT NULL,
    Product_Line_Id     INT             NOT NULL
        REFERENCES PRODUCT_LINE_t(Product_Line_Id)
);
GO

-- ── ORDER_t ──────────────────────────────────────────────────
CREATE TABLE ORDER_t (
    Order_Id     INT     PRIMARY KEY,
    Customer_Id  INT     NOT NULL REFERENCES CUSTOMER_t(Customer_Id),
    Order_Date   DATE    NOT NULL
);
GO

-- ── Order_line_t ─────────────────────────────────────────────
CREATE TABLE Order_line_t (
    Order_Id          INT             NOT NULL REFERENCES ORDER_t(Order_Id),
    Product_Id        INT             NOT NULL REFERENCES PRODUCT_t(Product_Id),
    Ordered_Quantity  INT             NOT NULL DEFAULT 1,
    PRIMARY KEY (Order_Id, Product_Id)
);
GO

-- ============================================================
-- SAMPLE DATA
-- ============================================================

-- Product Lines
INSERT INTO PRODUCT_LINE_t (Product_Line_Id, Product_Line_Name) VALUES
(1, 'Cherry Treasures'),
(2, 'Scandinavian Pine'),
(3, 'Furniture of Maryland'),
(4, 'American Country');
GO

-- Products (matching the original 9-row catalog)
INSERT INTO PRODUCT_t (Product_Id, Product_Description, Product_Finish, Standard_Price, Product_Line_Id) VALUES
(1, 'End Table',            'Cherry',        175.00, 1),
(2, 'Coffee Table',         'Natural Ash',   200.00, 2),
(3, 'Computer Desk',        'Natural Ash',   375.00, 2),
(4, 'Entertainment Center', 'Natural Maple', 650.00, 3),
(5, 'Writers Desk',         'Cherry',        325.00, 1),
(6, '8-Drawer Desk',        'White Ash',     750.00, 2),
(7, 'Dining Table',         'Natural Ash',   800.00, 2),
(8, 'Computer Desk',        'Walnut',        250.00, 4);
GO

-- Sample customers
INSERT INTO CUSTOMER_t (Customer_Id, Customer_Name, Customer_Address, Customer_City, Customer_State, Postal_Code) VALUES
(1, 'John Smith',   '123 Main St',    'Springfield', 'IL', '62701'),
(2, 'Jane Doe',     '456 Oak Ave',    'Chicago',     'IL', '60601'),
(3, 'Bob Johnson',  '789 Pine Rd',    'Peoria',      'IL', '61602');
GO

PRINT 'PVFC_db setup complete.';
GO
