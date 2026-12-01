USE Hospital
------Q1------ 
GO
CREATE OR ALTER PROC dbo.DisplayAllPatients
AS
BEGIN
SELECT *
FROM Patients
END
GO

EXEC dbo.DisplayAllPatients



-------Q2------
GO
CREATE OR ALTER PROC dbo. DisplayAllConsultants
AS 
BEGIN
SELECT Name,Salary
FROM Consultants
END
GO

EXEC dbo.DisplayAllConsultants


--------Q3-------
GO
CREATE OR ALTER PROC dbo. DisplayPatientswithTheirWards 
AS
BEGIN
SELECT p.Id,p.WardId,p.Name,w.Id
FROM Patients p
INNER JOIN Wards w
ON w.Id=p.WardId
END 
GO

EXEC dbo.DisplayPatientswithTheirWards


--------Q4-------
GO
CREATE PROCEDURE dbo.GetPatientByID
    @PatientID INT
AS
BEGIN
    SELECT * FROM Patients
    WHERE Id = @PatientID;
END;
GO


EXEC dbo.GetPatientByID @PatientID = 201;



----------Q5---------
go
CREATE PROCEDURE dbo.GetConsultantsByMinSalary
    @MinSalary DECIMAL(18,2)
AS
BEGIN
    SELECT * FROM Consultants
    WHERE Salary >= @MinSalary;
END;
GO


EXEC dbo.GetConsultantsByMinSalary @MinSalary = 5000;



---------Q6--------
go
CREATE PROCEDURE dbo.GetPatientsByWardID
    @WardID INT
AS
BEGIN
    SELECT * FROM Patients
    WHERE WardId = @WardID;
END;
GO


EXEC dbo.GetPatientsByWardID @WardID = 1;



-------Q7--------
go
CREATE PROCEDURE dbo.GetPatientCount
    @PatientCount INT OUTPUT
AS
BEGIN
    SELECT @PatientCount = COUNT(*) FROM Patients;
END;
GO


DECLARE @Count INT;
EXEC dbo.GetPatientCount @PatientCount = @Count OUTPUT;
SELECT @Count AS TotalPatients;



-------Q8-------
go
CREATE PROCEDURE dbo.GetAvgConsultantSalary
    @AvgSalary DECIMAL(18,2) OUTPUT
AS
BEGIN
    SELECT @AvgSalary = AVG(Salary) FROM Consultants;
END;
GO


DECLARE @Average DECIMAL(18,2);
EXEC dbo.GetAvgConsultantSalary @AvgSalary = @Average OUTPUT;
SELECT @Average AS AverageSalary;



----------Q9-------
go
CREATE PROCEDURE dbo.GetPatientMedicationQuantity
    @PatientID INT,
    @TotalQty INT OUTPUT
AS
BEGIN
    SELECT @TotalQty = SUM(CAST(Dosage AS INT))
    FROM DrugAdministrations
    WHERE PatientID = @PatientID
    GROUP BY PatientID
END
GO

DECLARE @Qty INT;
EXEC dbo.GetPatientMedicationQuantity @PatientID = 1, @TotalQty = @Qty OUTPUT;
SELECT @Qty AS TotalMedicationQuantity;



-----------Q10---------
go
CREATE PROCEDURE dbo.IncreaseSalary
    @Salary DECIMAL(18,2) OUTPUT,
    @Percentage DECIMAL(5,2)
AS
BEGIN
    SET @Salary = @Salary + (@Salary * @Percentage / 100);
END;
GO


DECLARE @Sal DECIMAL(18,2) = 10000;
EXEC dbo.IncreaseSalary @Salary = @Sal OUTPUT, @Percentage = 10;
SELECT @Sal AS NewSalary;


-----------Q11-----------
go
CREATE PROCEDURE dbo.IncreaseMedicationQuantity
    @Quantity INT OUTPUT,
    @AdditionalQty INT
AS
BEGIN
    SET @Quantity = @Quantity + @AdditionalQty;
END;
GO


DECLARE @CurrentQty INT = 50;
EXEC dbo.IncreaseMedicationQuantity @Quantity = @CurrentQty OUTPUT, @AdditionalQty = 20;
SELECT @CurrentQty AS UpdatedQuantity;


---------Q12---------
go
CREATE PROCEDURE dbo.ConvertMonthlyToAnnualSalary
    @Salary DECIMAL(18,2) OUTPUT
AS
BEGIN
    SET @Salary = @Salary * 12;
END;
GO


DECLARE @Monthly DECIMAL(18,2) = 5000;
EXEC dbo.ConvertMonthlyToAnnualSalary @Salary = @Monthly OUTPUT;
SELECT @Monthly AS AnnualSalary;



----------Q13--------
go
CREATE PROCEDURE dbo.SafeInsertPatient
    @PatientName NVARCHAR(100),
    @DOB DATE,
    @WardID INT
AS
BEGIN
    BEGIN TRY
        INSERT INTO Patients (Name, DOB, WardID)
        VALUES (@PatientName, @DOB, @WardID);
    END TRY
    BEGIN CATCH
        PRINT 'Error: ' + ERROR_MESSAGE();
    END CATCH
END;
GO


EXEC dbo.SafeInsertPatient @PatientName = N'Ahmed Ali', @DOB = '1995-05-10', @WardID = 1;


---------Q14-------
go
CREATE PROCEDURE dbo.SafeUpdateConsultantSalary
    @ConsultantID INT,
    @NewSalary DECIMAL(18,2)
AS
BEGIN
    BEGIN TRY
        UPDATE Consultants
        SET Salary = @NewSalary
        WHERE Id = @ConsultantID;

        IF @@ROWCOUNT = 0
            THROW 50001, 'Consultant not found.', 1;
    END TRY
    BEGIN CATCH
        PRINT 'Error: ' + ERROR_MESSAGE();
    END CATCH
END;
GO


EXEC dbo.SafeUpdateConsultantSalary @ConsultantID = 201, @NewSalary = 60000;



-----------Q15----------
go
CREATE PROCEDURE dbo.SafeDeletePatient
    @PatientID INT
AS
BEGIN
    BEGIN TRY
        DELETE FROM Patients
        WHERE Id = @PatientID;

        IF @@ROWCOUNT = 0
            THROW 50002, 'Patient not found.', 1;
    END TRY
    BEGIN CATCH
        PRINT 'Error: ' + ERROR_MESSAGE();
    END CATCH
END;
GO


EXEC dbo.SafeDeletePatient @PatientID = 5;


------Q16-------
go
CREATE PROCEDURE dbo.AddPatient
    @PatientName NVARCHAR(100),
    @DOB DATE,
    @WardID INT
AS
BEGIN
    INSERT INTO Patients (Name, DOB, WardID)
    VALUES (@PatientName, @DOB, @WardID);
END;
GO


EXEC dbo.AddPatient @PatientName = N'Sara Mohamed', @DOB = '2000-12-15', @WardID = 2;



--------Q17---------
go
CREATE PROCEDURE dbo.AddnewConsultant
    @Id INT,
    @ConsultantName NVARCHAR(100),
    @Salary DECIMAL(18,2)
AS
BEGIN
    INSERT INTO Consultants (Id, Salary)
    VALUES (@ConsultantName, @Salary);
END;
GO


EXEC dbo.AddnewConsultant @Id = 1, @ConsultantName = 'Dr. Khaled', @Salary = 45000;



----------Q18--------
go
CREATE PROCEDURE dbo.AddMedicationAdministration
    @PatientID INT,
    @MedicationID INT,
    @Quantity INT,
    @AdminDate DATETIME
AS
BEGIN
    INSERT INTO DrugAdministrations(PatientID, DrugCode, Dosage, DATE)
    VALUES (@PatientID, @MedicationID, @Quantity, @AdminDate);
END;
GO


EXEC dbo.AddMedicationAdministration @PatientID = 1, @MedicationID = 2, @Quantity = 3, @AdminDate = '2026-06-07 10:00:00';



------Q19-----
go
CREATE PROCEDURE dbo.UpdatePatientInfo
    @PatientID INT,
    @PatientName NVARCHAR(100),
    @DOB DATE,
    @WardID INT
AS
BEGIN
    UPDATE Patients
    SET Name = @PatientName,
        DOB = @DOB,
        WardID = @WardID
    WHERE Id = @PatientID;
END;
GO


EXEC dbo.UpdatePatientInfo @PatientID = 1, @PatientName = N'Ahmed Ali Updated', @DOB = '1995-05-10', @WardID = 2;



---------Q20------
go
CREATE PROCEDURE dbo.UpdateConsultantSalary
    @ConsultantID INT,
    @NewSalary DECIMAL(18,2)
AS
BEGIN
    UPDATE Consultants
    SET Salary = @NewSalary
    WHERE Id = @ConsultantID;
END;
GO


EXEC dbo.UpdateConsultantSalary @ConsultantID = 1, @NewSalary = 55000;



-------Q21------
go
CREATE PROCEDURE dbo.IncreaseNurseSalary
    @NurseID INT,
    @Percentage DECIMAL(5,2)
AS
BEGIN
    UPDATE Nurses
    SET Salary = Salary + (Salary * @Percentage / 100)
    WHERE Number = @NurseID;
END;
GO


EXEC dbo.IncreaseNurseSalary @NurseID = 1, @Percentage = 15;


-------Q22------
go
CREATE PROCEDURE dbo.DeletePatient
    @PatientID INT
AS
BEGIN
    DELETE FROM Patients
    WHERE ID = @PatientID;
END;
GO


EXEC dbo.DeletePatient @PatientID = 3;


-------Q23-----
go
CREATE PROCEDURE dbo.DeleteConsultant
    @ConsultantID INT
AS
BEGIN
    DELETE FROM Consultants
    WHERE ID = @ConsultantID;
END;
GO


EXEC dbo.DeleteConsultant @ConsultantID = 2;



-----Q24-----
go
CREATE PROCEDURE dbo.DeleteMedicationAdministration
    @PatientID INT,
    @MedicationID INT,
    @AdminDate DATETIME
AS
BEGIN
    DELETE FROM DrugAdministrations
    WHERE PatientID = @PatientID 
      AND DrugCode = @MedicationID 
      AND DATE = @AdminDate;
END;
GO


EXEC dbo.DeleteMedicationAdministration @PatientID = 1, @MedicationID = 2, @AdminDate = '2026-06-07 10:00:00';



------Q25------
go
CREATE TABLE AllPatientsArchive (
    PatientID INT,
    PatientName NVARCHAR(100),
    DOB DATE,
    WardID INT
);
GO

INSERT INTO AllPatientsArchive (PatientID, PatientName, DOB, WardID)
EXEC dbo.GetAllPatients;


---------Q26------
go
CREATE TABLE HighSalaryConsultantsnew (
    ConsultantID INT,
    ConsultantName NVARCHAR(100),
    Salary DECIMAL(18,2)
);
GO


INSERT INTO HighSalaryConsultants (Id,Name, Salary)
EXEC dbo.GetConsultantsByMinSalary @MinSalary = 50000;


------Q27------
go
CREATE TABLE WardPatientsArchive (
    PatientID INT,
    PatientName NVARCHAR(100),
    DOB DATE,
    WardID INT
);
GO


INSERT INTO WardPatientsArchive (PatientID, PatientName, DOB, WardID)
EXEC dbo.GetPatientsByWard @WardID = 1;


