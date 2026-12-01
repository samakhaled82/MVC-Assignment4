-- =============================================
-- 2. Online Retail Store Management System - DDL
-- =============================================
CREATE DATABASE OnlineRetailDB;
GO


-- 1. Suppliers Table
CREATE TABLE Suppliers (
    SupplierId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Country VARCHAR(50),
    Email VARCHAR(100),
    Address VARCHAR(255),
    ContactNumber VARCHAR(50)
);

-- 2. Categories Table
CREATE TABLE Categories (
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Description TEXT,
    MainCategory INT,
    FOREIGN KEY (MainCategory) REFERENCES Categories(CategoryId)
);

-- 3. Products Table
CREATE TABLE Products (
    ProductId INT IDENTITY(1,1) PRIMARY KEY,
    StockQuantity INT NOT NULL,
    Name VARCHAR(100) NOT NULL,
    AddedDate DATE,
    Description TEXT,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    CategoryId INT,
    FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
);

-- 4. Products_Suppliers Table (Many-to-Many)
CREATE TABLE Products_Suppliers (
    SupplierId INT,
    ProductId INT,
    PRIMARY KEY (SupplierId, ProductId),
    FOREIGN KEY (SupplierId) REFERENCES Suppliers(SupplierId),
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);

-- 5. Stock Transactions Table
CREATE TABLE StockTransactions (
    TranId INT IDENTITY(1,1) PRIMARY KEY,
    TranDate DATE NOT NULL,
    QuantityChange INT NOT NULL,
    Type VARCHAR(50),
    Reference VARCHAR(100),
    ProductId INT,
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);

-- 6. Customers Table
CREATE TABLE Customers (
    CustomerId INT IDENTITY(1,1) PRIMARY KEY,
    Fullname VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    ShippingAddress TEXT,
    RegistrationDate DATE
);

-- 7. Reviews Table
CREATE TABLE Reviews (
    ReviewId INT IDENTITY(1,1) PRIMARY KEY,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Date DATE,
    Comment TEXT,
    ProductId INT,
    CustomerId INT,
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId),
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

-- 8. Orders Table
CREATE TABLE Orders (
    OrderId INT IDENTITY(1,1) PRIMARY KEY,
    Status VARCHAR(50),
    TotalAmount DECIMAL(10, 2),
    OrderDate DATE NOT NULL,
    CustomerId INT,
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

-- 9. OrderItems Table
CREATE TABLE OrderItems (
    OrderItemId INT IDENTITY(1,1) PRIMARY KEY,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10, 2) NOT NULL,
    ProductId INT,
    OrderId INT,
    FOREIGN KEY (ProductId) REFERENCES Products(ProductId),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId)
);

-- 10. Payments Table
CREATE TABLE Payments (
    PaymentId INT IDENTITY(1,1) PRIMARY KEY,
    PaymentDate DATE,
    Amount DECIMAL(10, 2),
    Status VARCHAR(50),
    Method VARCHAR(50)
);

-- 11. Orders_Payments Table (Many-to-Many)
CREATE TABLE Orders_Payments (
    OrderId INT,
    PaymentId INT,
    PRIMARY KEY (OrderId, PaymentId),
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId),
    FOREIGN KEY (PaymentId) REFERENCES Payments(PaymentId)
);

-- 12. Shipments Table
CREATE TABLE Shipments (
    ShipmentId INT IDENTITY(1,1) PRIMARY KEY,
    ShipmentDate DATE,
    Status VARCHAR(50),
    DeliveryDate DATE,
    CarrierName VARCHAR(100),
    TrackingNumber VARCHAR(100) UNIQUE,
    OrderId INT,
    FOREIGN KEY (OrderId) REFERENCES Orders(OrderId)
);

--13.ArchivedStock Table
CREATE TABLE ArchivedStock(
TranId INT IDENTITY(1,1) PRIMARY KEY,  
QuantityChange  VARCHAR(100), 
TranDate DATE,
ProductId INT,
FOREIGN KEY (ProductId) REFERENCES Products(ProductId)
);


---14.ProductsUpdate Table
CREATE TABLE ProductsUpdate(
ProductId INT IDENTITY(1,1) PRIMARY KEY,   
Name VARCHAR(100)NOT NULL, 
UnitPrice DECIMAL(10, 2) NOT NULL, 
StockQuantity INT
);



GO

-- =============================================
-- Retail Store System Queries (Sample Queries)
-- =============================================

SELECT ProductId, Name, StockQuantity, UnitPrice 
FROM Products 
WHERE StockQuantity < 10;

SELECT o.OrderId, c.Fullname AS CustomerName, o.TotalAmount, o.Status AS OrderStatus, s.Status AS ShipmentStatus
FROM Orders o
JOIN Customers c ON o.CustomerId = c.CustomerId
LEFT JOIN Shipments s ON o.OrderId = s.OrderId;


--=====================================
--Assignment(4)
--=====================================

--============= Part 01: ===============

INSERT INTO Customers (FullName, PhoneNumber, Email, ShippingAddress, RegistrationDate)
VALUES ('Samaa Khaled', '01012345678', 'samaa@email.com', 'Cairo, Egypt', GETDATE());


INSERT INTO Suppliers ( Name,  ContactNumber, Country) 
VALUES 
('Tech Solutions', '01111111111', 'Cairo'),
('Global Supplies', '01222222222', 'Alexandria'),
('Modern Trading', '01033333333', 'Giza');


INSERT INTO Categories (  Name , Description , MainCategory)
VALUES
( 'Electronics' , ' smart Electronics' ,'1'),
( 'Clothing' , 'new model' ,'2');


INSERT INTO Products(Name, UnitPrice)
VALUES
('Wireless Mouse', 250.00);


INSERT INTO ArchivedStock (ProductId, QuantityChange, TranDate)
SELECT ProductId, QuantityChange, TranDate
FROM StockTransactions
WHERE TranDate < '2023-01-01';




SELECT OrderId, CustomerId, TotalAmount
INTO #CustomerOrders
FROM Orders
WHERE TotalAmount > 5000;

SELECT * FROM #CustomerOrders;


SELECT ProductId,StockQuantity
INTO ##TopRatedProducts
FROM Products
WHERE StockQuantity >= 4.5;

SELECT * FROM ##TopRatedProducts;


--============= Part 02: ===============

                         -----Update Operations-----

UPDATE Products
SET UnitPrice = UnitPrice * 1.10
WHERE UnitPrice < 100;


UPDATE Orders
SET Status = CASE 
    WHEN TotalAmount > 5000 THEN 'Standard'
    WHEN Status = 'Completed' THEN 'Completed'
    ELSE 'Premium'
END;



                           -----------Delete Operations--------

DELETE FROM Reviews
WHERE ReviewId = 1;


DELETE FROM Orders
WHERE Status = 'Cancelled';

DELETE FROM OrderItems
WHERE OrderId = 1; 



                           -----------------Merge Operation---------

MERGE INTO Products AS Target
USING ProductsUpdate AS Source
ON Target.ProductId = Source.ProductId
WHEN MATCHED THEN
    UPDATE SET Target.UnitPrice = Source.UnitPrice, 
               Target.StockQuantity = Source.StockQuantity
WHEN NOT MATCHED BY TARGET THEN
    INSERT ( Name, UnitPrice, StockQuantity)
    VALUES (Source.Name, Source.UnitPrice, Source.StockQuantity)
WHEN NOT MATCHED BY SOURCE THEN
    DELETE;


--============= Part 03: ===============
ALTER TABLE Products
DROP CONSTRAINT FK_Products_Categories 


ALTER TABLE Products
ADD CONSTRAINT FK_Products_Categories 
FOREIGN KEY (CategoryId) REFERENCES Categories(CategoryId)
ON DELETE CASCADE;

ALTER TABLE Products
ADD CONSTRAINT CHK_UnitPrice CHECK (UnitPrice >= 0);

ALTER TABLE Products
ADD CONSTRAINT CHK_Stock CHECK (StockQuantity >= 0);



--===============Part 04=============
BACKUP DATABASE OnlineRetailStoreDB
TO DISK = 'C:\Backup\OnlineRetailStoreDB.bak'
WITH FORMAT, 
     NAME = 'OnlineRetailStoreDB-Full Database Backup';


ALTER DATABASE OnlineRetailStoreDB 
SET SINGLE_USER WITH ROLLBACK IMMEDIATE;


RESTORE DATABASE OnlineRetailStoreDB
FROM DISK = 'C:\Backup\OnlineRetailStoreDB.bak'
WITH MOVE 'OnlineRetailStoreDB_Data' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\OnlineRetailStoreDB.mdf',
     MOVE 'OnlineRetailStoreDB_Log' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\OnlineRetailStoreDB_Log.ldf',
     REPLACE;

     ALTER DATABASE OnlineRetailStoreDB 
SET MULTI_USER;



--=================Part 05==================

SELECT TOP(5) *
FROM [dbo].[Customers]
WHERE CustomerId = 1
ORDER BY Fullname 



SELECT CategoryId, AVG(UnitPrice) AS AveragePrice
FROM dbo.Products
GROUP BY CategoryId
HAVING AVG(UnitPrice) > 500;



SELECT c.Fullname, o.OrderId, o.OrderDate
FROM dbo.Customers c
INNER JOIN dbo.Orders o ON c.CustomerId = o.CustomerId;



--=================Part 06====================

SELECT 
    [Fullname] AS OriginalName,
    LOWER([Fullname]) AS LowerName,
    UPPER([Fullname]) AS UpperName,
    LEN([Fullname]) AS NameLength,
    SUBSTRING([Fullname], 1, 3) AS ShortName,
    CONCAT([Fullname], ' - Valued') AS TaggedName,
    REPLACE([Fullname], 'a', 'x') AS ReplacedName
FROM [dbo].[Customers];



SELECT 
    GETDATE() AS CurrentDateTime,
    YEAR([RegistrationDate]) AS RegYear,
    MONTH([RegistrationDate]) AS RegMonth,
    DAY([RegistrationDate]) AS RegDay,
    DATEDIFF(year, [RegistrationDate], GETDATE()) AS YearsSinceRegistration
FROM [dbo].[Customers];





SELECT 
    MIN([UnitPrice]) AS MinPrice,
    MAX([UnitPrice]) AS MaxPrice,
    SUM([UnitPrice]) AS TotalPrices,
    AVG([UnitPrice]) AS AveragePrice,
    COUNT([ProductId]) AS TotalProducts,
    FLOOR([UnitPrice]) AS FloorPrice,
    CEILING([UnitPrice]) AS CeilingPrice
FROM [dbo].[Products];