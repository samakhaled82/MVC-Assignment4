USE Hospital
--1
SELECT Id, Name, DOB, WardId
INTO PatientIndexDemo
FROM Patients;

CREATE CLUSTERED INDEX IX_PatientIndexDemo_PatientId
ON PatientIndexDemo (Id);




--2
SELECT Id, Name, Salary
INTO ConsultantIndexDemo
FROM Consultants;

CREATE CLUSTERED INDEX IX_ConsultantIndexDemo_ConsultantId
ON ConsultantIndexDemo (Id);




--3
CREATE NONCLUSTERED INDEX IX_Patients_WardId
ON Patients (WardId);




--4
CREATE NONCLUSTERED INDEX IX_Consultants_Salary
ON Consultants (Salary);




--5
CREATE NONCLUSTERED INDEX IX_DrugAdministrations_Patient_Drug
ON DrugAdministrations (PatientId, DrugCode);




--6
CREATE NONCLUSTERED INDEX IX_Patients_WardId_Include
ON Patients (WardId)
INCLUDE (Name, DOB);




--7
CREATE UNIQUE NONCLUSTERED INDEX UX_Consultants_Name
ON Consultants (Name);




--8
SELECT PatientId, DrugCode, Date
INTO PatientDrugAssignmentDemo
FROM DrugAdministrations; 

CREATE UNIQUE NONCLUSTERED INDEX UX_PatientDrugAssignmentDemo_Composite
ON PatientDrugAssignmentDemo (PatientId, DrugCode);



--9
INSERT INTO PatientDrugAssignmentDemo (PatientId, DrugCode, Date)
VALUES (1, 'D101', '2026-10-11');


INSERT INTO PatientDrugAssignmentDemo (PatientId, DrugCode,Date)
VALUES (1, 'D101', '2026-10-12');



--10
EXEC sp_helpindex 'Patients';




--11
SELECT 
    t.name AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.indexes i
JOIN sys.tables t ON i.object_id = t.object_id
WHERE t.database_id IS NOT NULL; 




--12
DROP INDEX IX_Consultants_Salary ON Consultants;





--13
CREATE NONCLUSTERED INDEX IX_Patients_WardId_DOB
ON Patients (WardId, DOB);




--14
CREATE NONCLUSTERED INDEX IX_DrugAdministrations_Reporting
ON DrugAdministrations (PatientId, DATE)
INCLUDE (DrugCode, Dosage);