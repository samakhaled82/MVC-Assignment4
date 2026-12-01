USE Hospital
--1
BEGIN TRANSACTION;

UPDATE Patients
SET WardId = 2
WHERE Id = 1;

COMMIT;

--2
BEGIN TRANSACTION;

UPDATE Consultants
SET Salary = Salary + 5000
WHERE Id = 1;

ROLLBACK;


--3
BEGIN TRANSACTION;

UPDATE Patients
SET WardId = 3
WHERE Id = 1;

UPDATE Nurses
SET ServesInWardId = 3
WHERE Number = 1;

COMMIT;



--4
BEGIN TRANSACTION;

UPDATE Patients
SET WardId = 2
WHERE Id = 1;

SAVE TRANSACTION PatientUpdate;

UPDATE Patients
SET Name = 'Temporary Patient Name'
WHERE Id = 1;

ROLLBACK TRANSACTION PatientUpdate;

COMMIT;


--5
BEGIN TRY
    BEGIN TRANSACTION;

    UPDATE Consultants
    SET Salary = Salary + 3000
    WHERE Id = 1;

    COMMIT;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK;

    SELECT 
        ERROR_NUMBER() AS ErrorNumber,
        ERROR_MESSAGE() AS ErrorMessage;
END CATCH;



--6
CREATE VIEW vw_ConsultantPatientStatistics
AS
SELECT 
    c.Id AS ConsultantID,
    c.Name AS ConsultantName,
    c.Salary,
    COUNT(pca.PatientId) AS AssignedPatientsCount
FROM Consultants c
LEFT JOIN PatientConsultantAssignments pca ON c.Id = pca.ConsultantId
GROUP BY c.Id, c.Name, c.Salary;



--7
SELECT *
FROM vw_ConsultantPatientStatistics
WHERE AssignedPatientsCount > 5;


--8
-- 1. Create the View with SCHEMABINDING
CREATE VIEW dbo.vw_IndexedConsultantPatientCount
WITH SCHEMABINDING
AS
SELECT 
    ConsultantId,
    COUNT_BIG(*) AS AssignedPatientsCount
FROM dbo.PatientConsultantAssignments
GROUP BY ConsultantId;
GO

-- 2. Create Unique Clustered Index
CREATE UNIQUE CLUSTERED INDEX IX_vw_IndexedConsultantPatientCount
ON dbo.vw_IndexedConsultantPatientCount (ConsultantId);



--9
SELECT ConsultantId, AssignedPatientsCount
FROM dbo.vw_IndexedConsultantPatientCount
WHERE AssignedPatientsCount > 5;


--10
SELECT 
    name AS ViewName,
    create_date AS CreationDate,
    modify_date AS ModificationDate
FROM sys.views;


--11
SELECT OBJECT_DEFINITION(OBJECT_ID('vw_PatientInformation')) AS ViewDefinition;
-- EXEC sp_helptext 'vw_PatientInformation';



--12
ALTER VIEW vw_PatientInformation
AS
SELECT 
    Id AS PatientID,
    Name AS PatientName,
    DOB
FROM Patients;


--13
DROP VIEW vw_ConsultantSalary;



--14
CREATE VIEW vw_PatientHospitalReport
AS
SELECT 
    p.Id AS PatientID,
    p.Name AS PatientName,
    p.DateOfBirth AS DOB,
    w.Name AS WardName,
    c.Name AS ConsultantName
FROM Patients p
LEFT JOIN Wards w ON p.WardId = w.Id
LEFT JOIN PatientConsultantAssignments pca ON p.Id = pca.PatientId
LEFT JOIN Consultants c ON pca.ConsultantId = c.Id;


--15
SELECT *
FROM vw_PatientHospitalReport
WHERE ConsultantName IS NOT NULL;


--16
SELECT PatientName, WardName, ConsultantName
FROM vw_PatientHospitalReport
WHERE WardName = 'Ward A';


--17
SELECT TOP 1 *
FROM vw_ConsultantPatientStatistics
ORDER BY AssignedPatientsCount DESC;


--18
SELECT *
FROM vw_PatientAgeInformation
WHERE Age > 60;


--19
SELECT *
FROM vw_ConsultantPatientStatistics
ORDER BY AssignedPatientsCount DESC;


--20
SELECT 
    WardName,
    COUNT(*) AS PatientCount
FROM vw_PatientWardInformation
GROUP BY WardName;


--21
SELECT 
    s.name AS SchemaName,
    v.name AS ViewName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.views v
JOIN sys.schemas s ON v.schema_id = s.schema_id
JOIN sys.indexes i ON v.object_id = i.object_id
WHERE i.index_id > 0;

