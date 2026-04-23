Go
USE [Half-Blood Restaurant];
GO

-- =====================
-- Lookup tables (MOVED UP)
-- =====================

CREATE TABLE PaymentMethod (
    MethodID        INT IDENTITY(1,1)   PRIMARY KEY,
    MethodName      VARCHAR(50)         NOT NULL
);

CREATE TABLE EmployeeRole (
    RoleID          INT IDENTITY(1,1)   PRIMARY KEY,
    RoleName        VARCHAR(50)         NOT NULL,
    RoleDescription VARCHAR(255)
);

-- =====================
-- Main entities
-- =====================

CREATE TABLE Customer (
    CustomerID      INT IDENTITY(1,1)   PRIMARY KEY,
    CustomerName    VARCHAR(100)        NOT NULL,
    CustomerType    VARCHAR(50),
    Street          VARCHAR(100),
    City            VARCHAR(50),
    PostalCode      VARCHAR(20)
);

CREATE TABLE CustomerPhone (
    PhoneID         INT IDENTITY(1,1)   PRIMARY KEY,
    CustomerID      INT                 NOT NULL,
    PhoneNumber     VARCHAR(20)         NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID) ON DELETE CASCADE
);

CREATE TABLE Employee (
    EmployeeID      INT IDENTITY(1,1)   PRIMARY KEY,
    EmployeeName    VARCHAR(100)        NOT NULL,
    Pay             DECIMAL(10,2)       CHECK (Pay >= 0),
    Gender          VARCHAR(10),
    Email           VARCHAR(50)         UNIQUE,
    ManagerID       INT                 NULL,
    DateOfBirth     DATE,
    RoleID          INT                 NOT NULL,
    FOREIGN KEY (ManagerID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (RoleID) REFERENCES EmployeeRole(RoleID)
);

CREATE TABLE EmployeePhone (
    PhoneID         INT IDENTITY(1,1)   PRIMARY KEY,
    EmployeeID      INT                 NOT NULL,
    PhoneNumber     VARCHAR(20)         NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID) ON DELETE CASCADE
);

CREATE TABLE Supplier (
    SupplierID      INT IDENTITY(1,1)   PRIMARY KEY,
    SupplierName    VARCHAR(100)        NOT NULL,
    Street          VARCHAR(100),
    City            VARCHAR(50),
    PostalCode      VARCHAR(20)
);

CREATE TABLE SupplierPhone (
    PhoneID         INT IDENTITY(1,1)   PRIMARY KEY,
    SupplierID      INT                 NOT NULL,
    PhoneNumber     VARCHAR(20)         NOT NULL,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID) ON DELETE CASCADE
);

CREATE TABLE MenuItem (
    ItemID          INT IDENTITY(1,1)   PRIMARY KEY,
    ItemName        VARCHAR(100)        NOT NULL,
    Price           DECIMAL(10,2)       CHECK (Price >= 0),
    NumberOfItem    INT,
    Category        VARCHAR(30)
);

CREATE TABLE Store (
    StoreID         INT IDENTITY(1,1)   PRIMARY KEY,
    SupplierID      INT                 NOT NULL,
    ItemID          INT                 NOT NULL,
    StoreName       VARCHAR(100),
    Location        VARCHAR(100),
    StockQuantity   INT CHECK (StockQuantity >= 0),
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (ItemID) REFERENCES MenuItem(ItemID)
);

CREATE TABLE OrderTable (
    OrderID         INT IDENTITY(1,1)   PRIMARY KEY,
    CustomerID      INT                 NOT NULL,
    OrderDate       DATE                NOT NULL DEFAULT GETDATE(),
    PaymentStatus   VARBINARY(50)       NULL,
    TotalAmount     DECIMAL(10,2)       CHECK (TotalAmount >= 0),
    MethodID        INT                 NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (MethodID) REFERENCES PaymentMethod(MethodID)
);

CREATE TABLE OrderItem (
    OrderItemID     INT IDENTITY(1,1)   PRIMARY KEY,
    OrderID         INT                 NOT NULL,
    ItemID          INT                 NOT NULL,
    Quantity        INT                 CHECK (Quantity > 0),
    UnitPrice       DECIMAL(10,2)       CHECK (UnitPrice >= 0),
    Subtotal        DECIMAL(10,2)       CHECK (Subtotal >= 0),
    FOREIGN KEY (OrderID) REFERENCES OrderTable(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (ItemID) REFERENCES MenuItem(ItemID)
);

CREATE TABLE Reservation (
    ReservationID   INT IDENTITY(1,1)   PRIMARY KEY,
    CustomerID      INT                 NOT NULL,
    OrderID         INT                 NULL,
    ReservationDate DATE                NOT NULL,
    NumberOfPeople  INT                 CHECK (NumberOfPeople > 0),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (OrderID) REFERENCES OrderTable(OrderID)
);

CREATE TABLE Feedback (
    FeedbackID      INT IDENTITY(1,1)   PRIMARY KEY,
    CustomerID      INT                 NOT NULL,
    EmployeeID      INT                 NULL,
    ItemID          INT                 NULL,
    StaffRating     INT                 CHECK (StaffRating BETWEEN 1 AND 5),
    ItemRating      INT                 CHECK (ItemRating BETWEEN 1 AND 5),
    Comment         VARCHAR(300),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (ItemID) REFERENCES MenuItem(ItemID)
);

GO

-- =====================
-- Sample Data
-- =====================

INSERT INTO EmployeeRole (RoleName, RoleDescription)
VALUES ('Manager', 'Manages staff and operations'),
       ('Waiter', 'Serves customers');

INSERT INTO Employee (EmployeeName, Pay, Gender, Email, ManagerID, DateOfBirth, RoleID)
VALUES ('Ali Manager', 80000, 'Male', 'ali.manager@rms.com', NULL, '1985-05-10', 1),
       ('Sara Waiter', 35000, 'Female', 'sara.waiter@rms.com', 1, '1998-03-15', 2);

INSERT INTO Customer (CustomerName, CustomerType, Street, City, PostalCode)
VALUES ('Ahmad Khan', 'Regular', 'House 12, Street 5', 'Lahore', '54000');

INSERT INTO CustomerPhone (CustomerID, PhoneNumber)
VALUES (1, '0300-1111111'),
       (1, '0321-2222222');

INSERT INTO Supplier (SupplierName, Street, City, PostalCode)
VALUES ('Fresh Foods Pvt Ltd', 'Industrial Area', 'Lahore', '54010');

INSERT INTO MenuItem (ItemName, Price, NumberOfItem, Category)
VALUES ('Zinger Burger', 450, 100, 'Fast Food'),
       ('French Fries', 200, 200, 'Fast Food');

INSERT INTO Store (SupplierID, ItemID, StoreName, Location, StockQuantity)
VALUES (1, 1, 'Main Branch', 'DHA Phase 5', 100),
       (1, 2, 'Main Branch', 'DHA Phase 5', 200);

INSERT INTO PaymentMethod (MethodName)
VALUES ('Cash'), ('Card');

INSERT INTO OrderTable (CustomerID, MethodID, TotalAmount)
VALUES (1, 1, 0);

INSERT INTO OrderItem (OrderID, ItemID, Quantity, UnitPrice, Subtotal)
VALUES (1, 1, 2, 450, 900),
       (1, 2, 1, 200, 200);

-- =====================
-- show all tables
-- =====================
SELECT * FROM Customer;
SELECT * FROM CustomerPhone;
SELECT * FROM Employee;
SELECT * FROM EmployeePhone;
SELECT * FROM Supplier;
SELECT * FROM SupplierPhone;
SELECT * FROM MenuItem;
SELECT * FROM Store;
SELECT * FROM PaymentMethod;
SELECT * FROM EmployeeRole;
SELECT * FROM OrderTable;
SELECT * FROM OrderItem;
SELECT * FROM Reservation;
SELECT * FROM Feedback;


--- ======================
--- More dummy data
--- ======================

INSERT INTO Customer (CustomerName, CustomerType, Street, City, PostalCode)
VALUES
('Usman Ali', 'Regular', 'Street 10', 'Lahore', '54001'),
('Ayesha Noor', 'VIP', 'Block B', 'Karachi', '75500'),
('Bilal Ahmed', 'Regular', 'Street 22', 'Islamabad', '44000'),
('Hina Khan', 'New', 'Sector F', 'Islamabad', '44010');

INSERT INTO CustomerPhone (CustomerID, PhoneNumber)
VALUES
(2, '0311-1111111'),
(3, '0333-3333333'),
(4, '0301-4444444'),
(5, '0322-5555555');

INSERT INTO EmployeeRole (RoleName, RoleDescription)
VALUES
('Chef', 'Prepares food'),
('Cashier', 'Handles payments'),
('Cleaner', 'Maintains cleanliness');

INSERT INTO Employee (EmployeeName, Pay, Gender, Email, ManagerID, DateOfBirth, RoleID)
VALUES
('Ahmed Chef', 50000, 'Male', 'ahmed.chef@rms.com', 1, '1990-02-12', 3),
('Zara Cashier', 40000, 'Female', 'zara.cashier@rms.com', 1, '1996-08-20', 4),
('Imran Cleaner', 30000, 'Male', 'imran.cleaner@rms.com', 1, '1988-11-05', 5);

INSERT INTO EmployeePhone (EmployeeID, PhoneNumber)
VALUES
(1, '0300-9999999'),
(2, '0312-8888888'),
(3, '0334-7777777'),
(4, '0345-6666666'),
(5, '0321-5555555');

INSERT INTO Supplier (SupplierName, Street, City, PostalCode)
VALUES
('Meat Masters', 'Warehouse Rd', 'Lahore', '54020'),
('Veggie Hub', 'Market St', 'Karachi', '75600'),
('Bakery Supplies', 'Food St', 'Islamabad', '44100'),
('Frozen Foods Ltd', 'Cold Storage', 'Lahore', '54030');

INSERT INTO SupplierPhone (SupplierID, PhoneNumber)
VALUES
(1, '042-1111111'),
(2, '021-2222222'),
(3, '051-3333333'),
(4, '042-4444444'),
(5, '042-5555555');

INSERT INTO MenuItem (ItemName, Price, NumberOfItem, Category)
VALUES
('Chicken Pizza', 1200, 50, 'Fast Food'),
('Beef Burger', 550, 80, 'Fast Food'),
('Cold Drink', 120, 300, 'Beverage'),
('Pasta', 900, 40, 'Continental');


INSERT INTO Store (SupplierID, ItemID, StoreName, Location, StockQuantity)
VALUES
(2, 3, 'Main Branch', 'DHA Phase 5', 50),
(3, 4, 'Main Branch', 'DHA Phase 5', 40),
(4, 5, 'Main Branch', 'DHA Phase 5', 300),
(5, 6, 'Main Branch', 'DHA Phase 5', 60);

INSERT INTO PaymentMethod (MethodName)
VALUES
('Online'),
('Wallet'),
('Bank Transfer');

INSERT INTO OrderTable (CustomerID, MethodID, TotalAmount)
VALUES
(2, 2, 0),
(3, 1, 0),
(4, 3, 0),
(5, 1, 0);

INSERT INTO OrderItem (OrderID, ItemID, Quantity, UnitPrice, Subtotal)
VALUES
(2, 1, 1, 450, 450),
(2, 3, 2, 120, 240),
(3, 4, 1, 1200, 1200),
(4, 2, 2, 550, 1100),
(5, 5, 3, 120, 360);

INSERT INTO Reservation (CustomerID, OrderID, ReservationDate, NumberOfPeople)
VALUES
(1, 1, '2025-01-10', 4),
(2, 2, '2025-01-11', 2),
(3, 3, '2025-01-12', 5),
(4, 4, '2025-01-13', 3),
(5, 5, '2025-01-14', 6);

INSERT INTO Feedback (CustomerID, EmployeeID, ItemID, StaffRating, ItemRating, Comment)
VALUES
(1, 2, 1, 5, 4, 'Great service'),
(2, 2, 2, 4, 5, 'Food was excellent'),
(3, 1, 3, 5, 4, 'Very polite staff'),
(4, 3, 4, 3, 3, 'Average experience'),
(5, 4, 5, 4, 4, 'Will come again');


--- ======================================================================



-- =====================
-- Stored Procedure
-- =====================
GO
CREATE PROCEDURE sp_PlaceNewOrder
    @CustomerID INT,
    @MethodID INT,
    @NewOrderID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO OrderTable (CustomerID, MethodID, OrderDate, PaymentStatus, TotalAmount)
    VALUES (@CustomerID, @MethodID, GETDATE(), NULL, 0);

    SET @NewOrderID = SCOPE_IDENTITY();
END;
GO

-- =====================
-- Triggers
-- =====================

GO
CREATE TRIGGER trg_UpdateStockOnOrder
ON OrderItem
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE S
    SET S.StockQuantity = S.StockQuantity - I.Quantity
    FROM Store S
    JOIN Inserted I ON S.ItemID = I.ItemID;
END;
GO

GO
CREATE TRIGGER trg_MaintainOrderTotal
ON OrderItem
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @OrderID INT;

    SELECT @OrderID = COALESCE(
        (SELECT TOP 1 OrderID FROM Inserted),
        (SELECT TOP 1 OrderID FROM Deleted)
    );

    UPDATE OrderTable
    SET TotalAmount = ISNULL(
        (SELECT SUM(Subtotal) FROM OrderItem WHERE OrderID = @OrderID), 0
    )
    WHERE OrderID = @OrderID;
END;
GO

-- =====================
-- Roles & Permissions
-- =====================

CREATE ROLE RMS_Manager;
CREATE ROLE RMS_Waiter;

GRANT SELECT, INSERT, UPDATE, DELETE ON Customer   TO RMS_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON OrderTable TO RMS_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON OrderItem  TO RMS_Manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON MenuItem   TO RMS_Manager;

GRANT SELECT ON MenuItem      TO RMS_Waiter;
GRANT INSERT ON OrderTable    TO RMS_Waiter;
GRANT INSERT ON OrderItem     TO RMS_Waiter;
DENY  SELECT ON Employee(Pay) TO RMS_Waiter;