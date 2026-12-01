--=========1. INSERT OPERATIONS : ==========
USE OnlineRetailStoreDB;

INSERT INTO Customers (FullName, PhoneNumber, Email, ShippingAddress, RegistrationDate)
VALUES ('Samaa Abbas', '01012345678', 'samaa@ new email.com', 'Cairo, Egypt',
GETDATE());


INSERT INTO Suppliers (Name, Country, Email, Address, ContactNumber)
VALUES 
('Tech Supplier Co.', 'Egypt', 'tech@sup.com', 'Cairo', '01111111111'),
('Global Goods', 'UAE', 'global@sup.com', 'Dubai', '02222222222'),
('Best Parts Inc.', 'USA', 'best@sup.com', 'New York', '03333333333');



INSERT INTO Categories (Name, Description, MainCategory)
VALUES 
('Electronics', 'Electronic devices and accessories', NULL),
('Apparel', 'Clothing and fashion items', NULL);


INSERT INTO Products (Name, UnitPrice,StockQuantity)
VALUES ('Wireless Mouse', 250.00,5);


INSERT INTO ArchivedStock ( ProductId, QuantityChange, TranDate)
SELECT  ProductId, QuantityChange, TranDate
FROM StockTransactions
WHERE TranDate < '2023-01-01';





--===============2. UPDATE OPERATIONS ==============
UPDATE Products
SET UnitPrice = UnitPrice * 1.10
WHERE UnitPrice < 100;



UPDATE Orders
SET Status = CASE 
    WHEN TotalAmount > 5000 THEN 'Premium'
    ELSE 'Standard'
END;



---------------------------------------------------------------------------------------

--====================1. INSERT OPERATIONS : ============
USE HotelReservation;

INSERT INTO Guests (FullName, Nationality, PassportNumber, DateOfBirth)
VALUES ('Ahmed Ali', 'Egyptian', 'A1234567', '1995-05-12');



INSERT INTO Guests (FullName, Nationality, PassportNumber, DateOfBirth)
VALUES 
('Mohamed Salah', 'Egyptian', 'B7654321', '1992-06-15'),
('John Doe', 'American', 'C9876543', '1988-10-20');



--=============2. Update Operations:================

UPDATE Rooms
SET [DaliyRate] = [DaliyRate] * 1.15
WHERE RoomType LIKE '%Suite%';



UPDATE Reservations
SET ReservationStatus = CASE 
    WHEN CheckoutDate < GETDATE() THEN 'Completed'
    WHEN CheckInDate > GETDATE() THEN 'Upcoming'
    ELSE 'Active'
END;