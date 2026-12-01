-- =============================================
-- 1. Hotel Reservation Management System - DDL
-- =============================================
CREATE DATABASE HotelReservationDB;
GO


-- 1. Hotels Table
CREATE TABLE Hotels (
    HotelId INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    City VARCHAR(100) NOT NULL,
    StarRating INT,
    ContactNumber VARCHAR(50),
    ManagedId INT UNIQUE
);

-- 2. Staff Table
CREATE TABLE Staff (
    StaffId INT IDENTITY(1,1) PRIMARY KEY,
    Fullname VARCHAR(100) NOT NULL,
    Position VARCHAR(50),
    Salary DECIMAL(10, 2),
    HotelId INT,
    FOREIGN KEY (HotelId) REFERENCES Hotels(HotelId)
);

--  (ManagedId FK)
ALTER TABLE Hotels
ADD CONSTRAINT FK_Hotel_Manager 
FOREIGN KEY (ManagedId) REFERENCES Staff(StaffId);

-- 3. Services Table
CREATE TABLE Services (
    ServiceId INT IDENTITY(1,1) PRIMARY KEY,
    ServiceName VARCHAR(100) NOT NULL,
    Charge DECIMAL(10, 2),
    RequestDate DATE,
    StaffId INT,
    FOREIGN KEY (StaffId) REFERENCES Staff(StaffId)
);

-- 4. Rooms Table
CREATE TABLE Rooms (
    RoomNumber INT PRIMARY KEY,
    RoomType VARCHAR(50),
    Capacity INT,
    DaliyRate DECIMAL(10, 2),
    Availability BIT,
    HotelId INT NOT NULL,
    FOREIGN KEY (HotelId) REFERENCES Hotels(HotelId)
);

-- 5. Amenities Table
CREATE TABLE Amenities (
    RoomNumber INT,
    Amenity VARCHAR(100),
    PRIMARY KEY (RoomNumber, Amenity),
    FOREIGN KEY (RoomNumber) REFERENCES Rooms(RoomNumber)
);

-- 6. Guests Table
CREATE TABLE Guests (
    GuestId INT IDENTITY(1,1) PRIMARY KEY,
    Fullname VARCHAR(100) NOT NULL,
    Nationality VARCHAR(50),
    PassportNumber VARCHAR(50),
    DateOfBirth DATE
);

-- 7. Guest_Contact_Details Table
CREATE TABLE Guest_Contact_Details (
    GuestId INT,
    Detail VARCHAR(100),
    PRIMARY KEY (GuestId, Detail),
    FOREIGN KEY (GuestId) REFERENCES Guests(GuestId)
);

-- 8. Reservations Table
CREATE TABLE Reservations (
    ReservationId INT IDENTITY(1,1) PRIMARY KEY,
    BookingDate DATE NOT NULL,
    CheckInDate DATE NOT NULL,
    CheckOutDate DATE NOT NULL,
    ReservationStatus VARCHAR(50),
    TotalPrice DECIMAL(10, 2),
    NumberOfAdults INT,
    NumberOfChildren INT
);

-- 9. Reservations_Rooms Table (Many-to-Many)
CREATE TABLE Reservations_Rooms (
    ReservationId INT,
    RoomNumber INT,
    PRIMARY KEY (ReservationId, RoomNumber),
    FOREIGN KEY (ReservationId) REFERENCES Reservations(ReservationId),
    FOREIGN KEY (RoomNumber) REFERENCES Rooms(RoomNumber)
);

-- 10. ReservationService Table (Many-to-Many)
CREATE TABLE ReservationService (
    ServiceId INT,
    ReservationId INT,
    PRIMARY KEY (ServiceId, ReservationId),
    FOREIGN KEY (ServiceId) REFERENCES Services(ServiceId),
    FOREIGN KEY (ReservationId) REFERENCES Reservations(ReservationId)
);

-- 11. Reservations_Guest Table (Many-to-Many)
CREATE TABLE Reservations_Guest (
    ReservationId INT,
    GuestId INT,
    PRIMARY KEY (ReservationId, GuestId),
    FOREIGN KEY (ReservationId) REFERENCES Reservations(ReservationId),
    FOREIGN KEY (GuestId) REFERENCES Guests(GuestId)
);

-- 12. Payments Table
CREATE TABLE Payments (
    PaymentId INT IDENTITY(1,1) PRIMARY KEY,
    Method VARCHAR(50),
    Date DATE,
    Amount DECIMAL(10, 2),
    ConfirmationNumber VARCHAR(100)
);

-- 13. Reservations_Payment Table
CREATE TABLE Reservations_Payment (
    ReservationId INT,
    PaymentId INT,
    PRIMARY KEY (ReservationId, PaymentId),
    FOREIGN KEY (ReservationId) REFERENCES Reservations(ReservationId),
    FOREIGN KEY (PaymentId) REFERENCES Payments(PaymentId)
);

--14.StaffUpdates TABLE 
CREATE TABLE StaffUpdates(
StaffId  INT IDENTITY(1,1) PRIMARY KEY,
FullName VARCHAR(100), 
Position VARCHAR(100),
Salary DECIMAL (10,2)
);



GO


SELECT * FROM Hotels WHERE City = 'Cairo';


SELECT h.Name AS HotelName, SUM(r.TotalPrice) AS TotalRevenue
FROM Hotels h
JOIN Rooms rm ON h.HotelId = rm.HotelId
JOIN Reservations_Rooms rr ON rm.RoomNumber = rr.RoomNumber
JOIN Reservations r ON rr.ReservationId = r.ReservationId
GROUP BY h.Name;


--====================
--Assignment 4
--===================

--============= Part 01: ===============

INSERT INTO Guests( FullName , Nationality , PassportNumber , DateOfBirth)
VALUES
('sama','egyption','342993339022','2005/8/2');


INSERT INTO Guests
VALUES
('eman','egyption','557883789010','2000/3/12'),
('sara','egyption','875930273058','1990/1/1'),
('salma','egyption','98352309356','2003/4/10');


--============= Part 02: ===============
                               
                                ----Update Operations-----
UPDATE Rooms 
SET [DaliyRate] = [DaliyRate] * 1.15
WHERE RoomType = 'Suite'; 


UPDATE Reservations
SET ReservationStatus = CASE 
    WHEN CheckoutDate < GETDATE() THEN 'Completed'
    WHEN CheckinDate > GETDATE() THEN 'Upcoming'
    ELSE 'Active'
END;

                                 -----------Delete Operations-----------

DELETE FROM [dbo].[Reservations_Guest]
WHERE [ReservationId] = 1;


                               -----------Merge Operation-----------------

MERGE INTO Staff AS target
USING [dbo].[StaffUpdates] AS source
ON target.StaffId=source.StaffId
WHEN MATCHED THEN
    UPDATE SET Target.Position = Source.Position, 
               Target.Salary = Source.Salary
WHEN NOT MATCHED BY TARGET THEN
    INSERT ( FullName, Position, Salary)
    VALUES ( Source.FullName, Source.Position, Source.Salary)
WHEN NOT MATCHED BY SOURCE THEN
    DELETE;


--============= Part 03: ===============

BACKUP DATABASE HotelReservation
TO DISK = 'C:\Backup\HotelReservation.bak'
WITH FORMAT, 
     NAME = 'HotelReservation-Full Database Backup';


--=================Part 05==================
SELECT TOP (5) * 
FROM [dbo].[Guests]
WHERE [GuestId]=2
ORDER BY [DateOfBirth] DESC;



SELECT [Position], AVG([Salary]) AS Averagesalary
FROM [dbo].[Staff]
GROUP BY [Position]
HAVING AVG([Salary]) > 500;



SELECT g.FullName, r.ReservationId
FROM dbo.Guests g
INNER JOIN dbo.Reservations r ON g.GuestId = r.GuestId;


--=================Part 06====================

SELECT 
    [FullName] AS OriginalName,
    LOWER([FullName]) AS LowerName,
    UPPER([FullName]) AS UpperName,
    LEN([FullName]) AS NameLength,
    SUBSTRING([FullName], 1, 3) AS ShortName,
    CONCAT([FullName], ' - VIP') AS TaggedName,
    REPLACE([FullName], 'a', 'x') AS ReplacedName
FROM [dbo].[Guests];



SELECT 
    GETDATE() AS CurrentDateTime,
    YEAR(GETDATE()) AS CurrentYear,
    MONTH(GETDATE()) AS CurrentMonth,
    DAY(GETDATE()) AS CurrentDay;




SELECT 
    MIN([Salary]) AS MinSalary,
    MAX([Salary]) AS MaxSalary,
    SUM([Salary]) AS TotalSalaries,
    AVG([Salary]) AS AverageSalary,
    COUNT([StaffId]) AS TotalStaff
FROM [dbo].[Staff];