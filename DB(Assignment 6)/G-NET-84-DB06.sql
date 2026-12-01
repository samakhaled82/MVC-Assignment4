USE Hospital
--Question 1--
SELECT p.WardId , COUNT(*) AS PatientCount
FROM Patients p
GROUP BY WardId;



--Question 2--
select  AVG(Salary) AS avaragesalary
from Consultants


--Question 3--
select  
AVG(Salary) AS Avaragesalary,
MIN(salary) AS Minsalary,
MAX(salary) AS Maxsalary,
SUM(Salary) AS TotalSalary
from Consultants


--Question 4--
SELECT WardId,COUNT(*)AS PatientCount
FROM Patients
GROUP BY WardId
ORDER BY PatientCount DESC




--Question 5--
SELECT PatientID, SUM([Dosage]) AS TotalMedicationQuantity
FROM [dbo].[DrugAdministrations]
GROUP BY PatientID;




--Question 6--
SELECT PatientID, COUNT(*) AS AdministrationCount
FROM [dbo].[DrugAdministrations]
GROUP BY PatientID;




--Question 7--
SELECT w.Name, COUNT(p.Id) AS PatientCount
FROM Wards w
LEFT JOIN Patients p ON w.Id = p.WardID
GROUP BY w.Id, w.Name;




--Question 8--
SELECT w.Name, AVG(n.Salary) AS AvgNurseSalary
FROM Wards w
JOIN Nurses n ON w.Id = n.ServesInWardId
GROUP BY w.Id, w.Name;



--Question 9--
SELECT WardID, COUNT(*) AS PatientCount
FROM Patients
GROUP BY WardID
HAVING COUNT(*) > 3;



--Question 10--
SELECT PatientID, COUNT(*) AS AdminCount
FROM [dbo].[DrugAdministrations]
GROUP BY PatientID
HAVING COUNT(*) > 5;



--Question 11--
SELECT *
FROM Consultants
WHERE Salary > (SELECT AVG(Salary) FROM Consultants);




--Question 12--
SELECT *
FROM Nurses
WHERE Salary > (SELECT AVG(Salary) FROM Nurses);



--Question 13--
SELECT *
FROM Patients
WHERE WardID = (
    SELECT TOP 1 WardID
    FROM Patients
    GROUP BY WardID
    ORDER BY COUNT(*) DESC
);




--Question 14--
SELECT *
FROM Consultants
WHERE Salary = (SELECT MAX(Salary) FROM Consultants);




--Question 15--
SELECT DISTINCT p.*
FROM Patients p
JOIN [dbo].[DrugAdministrations] da ON p.Id = da.PatientID;



--Question 16--
SELECT *
FROM Patients
WHERE Id NOT IN (SELECT DISTINCT PatientID FROM [dbo].[DrugAdministrations]);



--Question 17--
SELECT p.Id, p.Name, COUNT(pm.DrugCode) AS AdminCount
FROM Patients p
LEFT JOIN DrugAdministrations pm ON p.Id = pm.PatientID
GROUP BY p.Id, p.Name;




--Question 18--
SELECT p.Id, p.Name, SUM(pm.Dosage) AS TotalQuantity
FROM Patients p
LEFT JOIN DrugAdministrations pm ON p.Id = pm.PatientID
GROUP BY p.Id, p.Name;




--Question 19--
SELECT c.*
FROM Consultants c
JOIN (SELECT AVG(Salary) AS AvgSal FROM Consultants) avg_table
ON c.Salary > avg_table.AvgSal;




--Question 20--
SELECT PatientID, SUM(Dosage) AS TotalQty
FROM DrugAdministrations
GROUP BY PatientID
HAVING SUM(Dosage) > (
    SELECT AVG(PatientTotal)
    FROM (
        SELECT SUM(Dosage) AS PatientTotal
        FROM DrugAdministrations
        GROUP BY PatientID
    ) AS Sub
);



--Question 21--
SELECT * 
INTO PatientBackup 
FROM Patients;




--Question 22--
SELECT Id, Name, DOB 
INTO BasicPatientInfo 
FROM Patients;





--Question 23--
SELECT Id, Name, Salary 
INTO ConsultantSalaryReport 
FROM Consultants;




--Question 24--
SELECT p.Id, p.Name AS pname, w.Name AS wordname
INTO PatientWardReport
FROM Patients p
JOIN Wards w ON p.WardID = w.Id;





--Question 25--
SELECT p.PatientID, c.Id, c.Name
INTO PatientConsultantReport 
FROM [dbo].[PatientConsultantAssignments] p
JOIN Consultants c ON p.ConsultantID = c.Id;





--Question 26--
SELECT * 
INTO HighSalaryConsultants 
FROM Consultants 
WHERE Salary > 50000;





--Question 27--
SELECT * 
INTO YoungPatients 
FROM Patients 
WHERE DOB > '2000-01-01';






--Question 28--
SELECT n.Number, n.Name AS Nursename, n.Salary, w.Name AS wordname
INTO HighSalaryNurseReport 
FROM Nurses n
JOIN Wards w ON n.ServesInWardId = w.Id
WHERE n.Salary > 30000;






--Question 29--
SELECT w.Name, COUNT(p.Id) AS PatientCount 
INTO WardPatientSummary 
FROM Wards w
LEFT JOIN Patients p ON w.Id = p.WardID
GROUP BY w.Id, w.Name;





--Question 30--
SELECT p.Id, p.Name, SUM(pm.Dosage) AS TotalMedicationQuantity 
INTO PatientMedicationSummary 
FROM Patients p
LEFT JOIN [dbo].[DrugAdministrations] pm ON p.Id = pm.PatientID
GROUP BY p.Id, p.Name;






--Question 31--
go
CREATE FUNCTION CalculatePatientAge (@DOB DATE)
RETURNS INT
AS
BEGIN
    RETURN DATEDIFF(YEAR, @DOB, GETDATE());
END;
go




--Question 32--
go
CREATE FUNCTION CalculateAnnualSalary (@MonthlySalary DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @MonthlySalary * 12;
END;
go




--Question 33--
go
CREATE FUNCTION CalculateMedicationCost (@Quantity INT, @UnitPrice DECIMAL(10,2))
RETURNS DECIMAL(10,2)
AS
BEGIN
    RETURN @Quantity * @UnitPrice;
END;
go




--Question 34--
go
CREATE FUNCTION GetPatientsByWard (@WardID INT)
RETURNS TABLE
AS
RETURN (
    SELECT * FROM Patients WHERE WardID = @WardID
);
go




--Question 35--
go
CREATE FUNCTION GetConsultantsByMinimumSalary (@MinSalary DECIMAL(10,2))
RETURNS TABLE
AS
RETURN (
    SELECT * FROM Consultants WHERE Salary >= @MinSalary
);
go



--Question 36--
go
CREATE FUNCTION GetPatientsWithWard (@WardID INT)
RETURNS TABLE
AS
RETURN (
    SELECT p.Id, p.Name AS pname, w.Name AS wname
    FROM Patients p
    JOIN Wards w ON p.WardID = w.Id
    WHERE p.WardID = @WardID
);
go




--Question 37--
go
CREATE FUNCTION GetPatientsAboveAge (@MinAge INT)
RETURNS @Result TABLE (
    PatientID INT,
    PatientName VARCHAR(100),
    Age INT
)
AS
BEGIN
    INSERT INTO @Result
    SELECT Id,Name, DATEDIFF(YEAR, DOB, GETDATE())
    FROM Patients
    WHERE DATEDIFF(YEAR, DOB, GETDATE()) >= @MinAge;
    RETURN;
END;
go




--Question 38--
go
CREATE FUNCTION GetPatientMedicationSummary (@PatientID INT)
RETURNS @Result TABLE (
    TotalQuantity INT,
    AdministrationCount INT
)
AS
BEGIN
    INSERT INTO @Result
    SELECT SUM(Dosage), COUNT(*)
    FROM [dbo].[DrugAdministrations]
    WHERE PatientID = @PatientID;
    RETURN;
END;
go





--Question 39--
go
CREATE FUNCTION ClassifyConsultantSalaries (@MinSalary DECIMAL(10,2))
RETURNS @Result TABLE (
    ConsultantID INT,
    ConsultantName VARCHAR(100),
    Salary DECIMAL(10,2),
    Classification VARCHAR(50)
)
AS
BEGIN
    INSERT INTO @Result
    SELECT [Id], [Name], Salary,
           CASE 
               WHEN Salary >= 70000 THEN 'High'
               ELSE 'Standard'
           END
    FROM Consultants
    WHERE Salary >= @MinSalary;
    RETURN;
END;
go




--Question 40--
SELECT p.Id, p.Name,
       COUNT(pm.DrugCode) AS AdminCount,
       SUM(pm.Dosage) AS TotalQty,
       AVG(CAST(pm.Dosage AS FLOAT)) AS AvgQty
FROM Patients p
LEFT JOIN DrugAdministrations pm ON p.Id = pm.PatientID
GROUP BY p.Id, p.Name;




--Question 41--
SELECT WardID, COUNT(*) AS PatientCount
FROM Patients
GROUP BY WardID
HAVING COUNT(*) > (
    SELECT AVG(CAST(WardCount AS FLOAT))
    FROM (
        SELECT COUNT(*) AS WardCount
        FROM Patients
        GROUP BY WardID
    ) AS Sub
);




--Question 42--





--Question 43--
SELECT Name, Salary AS MonthlySalary, dbo.CalculateAnnualSalary(Salary) AS AnnualSalary
INTO ConsultantAnnualSalaryReport
FROM Consultants;





--Question 44--
SELECT *
FROM dbo.GetConsultantsByMinimumSalary(50000)
WHERE Name LIKE 'A%';





--Question 45--
SELECT *
FROM dbo.GetPatientsAboveAge(30)
ORDER BY Age DESC;




--Question 46--

SELECT 
    p.Id,
    p.Name AS pname,
    w.Name AS wname,
    dbo.CalculatePatientAge(p.DOB) AS PatientAge,
    COUNT(pm.[DrugCode]) AS DrugCount,
    SUM(pm.[Dosage]) AS TotalQuantity
FROM Patients p
LEFT JOIN Wards w ON p.WardID = w.Id
LEFT JOIN DrugAdministrations pm ON p.Id = pm.PatientID
GROUP BY p.Id, p.Name, w.Name, p.DOB;
