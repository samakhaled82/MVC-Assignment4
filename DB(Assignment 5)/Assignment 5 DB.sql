-- ========================Q1========================:
SELECT p.Name AS PatientName, w.Name AS WardName
FROM dbo.Patients p
INNER JOIN dbo.Wards w ON p.WardId = w.Id;


-- ========================Q2:==========================
SELECT da.NurseId , p.Name AS PatientName, da.DrugCode
FROM dbo.DrugAdministrations da
INNER JOIN dbo.Patients p ON da.PatientId = p.Id;


--====================== Q3:============================
SELECT p.Name AS PatientName, c.Name AS ConsultantName
FROM dbo.Patients p
INNER JOIN dbo.PatientExaminations pe ON p.Id = pe.PatientId
INNER JOIN dbo.Consultants c ON pe.ConsultantId = c.Id;


--================== Q4:==================
SELECT p.Name AS PatientName, w.Name AS WardName
FROM dbo.Patients p
LEFT JOIN dbo.Wards w ON p.WardId = w.Id;


--========================= Q5:========================
SELECT w.Name AS WardName, p.Name AS PatientName
FROM dbo.Wards w
LEFT JOIN dbo.Patients p ON w.Id = p.WardId;


-- ======================Q6=====================
SELECT c.Name AS ConsultantName, p.Name AS PatientName
FROM dbo.Consultants c
LEFT JOIN dbo.PatientExaminations pe ON c.Id = pe.ConsultantId
LEFT JOIN dbo.Patients p ON pe.PatientId = p.Id;


--=================== Q7===================
SELECT w.Name AS WardName, p.Name AS PatientName
FROM dbo.Wards w
LEFT JOIN dbo.Patients p ON w.Id = p.WardId;

--======================= Q8=======================
SELECT c.Name AS ConsultantName, p.Name AS PatientName
FROM dbo.Consultants c
LEFT JOIN dbo.PatientExaminations pe ON c.Id = pe.ConsultantId
LEFT JOIN dbo.Patients p ON pe.PatientId = p.Id;


-- ======================Q9==========================
SELECT p.Name AS PatientName, w.Name AS WardName
FROM dbo.Patients p
FULL OUTER JOIN dbo.Wards w ON p.WardId = w.Id;

-- ====================Q10====================
SELECT c.Name AS ConsultantName, p.Name AS PatientName
FROM dbo.Consultants c
FULL OUTER JOIN dbo.PatientExaminations pe ON c.Id = pe.ConsultantId
FULL OUTER JOIN dbo.Patients p ON pe.PatientId = p.Id;


--================== Q11========================
SELECT n.Name AS Nurse, m.Name AS Manager
FROM dbo.Nurses n
LEFT JOIN dbo.Nurses m ON n.ManagerId = m.Number;


-- ===================Q12========================
SELECT n.Name AS Nurse, m.Name AS Manager
FROM dbo.Nurses n
INNER JOIN dbo.Nurses m ON n.ManagerId = m.Number;


--=================== Q13==================
SELECT m.Name AS Manager, n.Name AS ManagedNurse
FROM dbo.Nurses m
INNER JOIN dbo.Nurses n ON m.Number = n.ManagerId;


-- =====================Q14==================
SELECT p.Name AS PatientName, c.Name AS ConsultantName
FROM dbo.Patients p
CROSS JOIN dbo.Consultants c;


-- ====================Q15=========================
SELECT w.Name AS WardName, c.Name AS ConsultantName
FROM dbo.Wards w
CROSS JOIN dbo.Consultants c;


--================== Q16===============
SELECT p.Name AS PatientName, w.Name AS WardName, c.Name AS ConsultantName
FROM dbo.Patients p
LEFT JOIN dbo.Wards w ON p.WardId = w.Id
INNER JOIN dbo.PatientExaminations pe ON p.Id = pe.PatientId
INNER JOIN dbo.Consultants c ON pe.ConsultantId = c.Id;


-- ==============Q17================
SELECT p.Name AS PatientName, n.Name AS NurseName, da.DrugCode
FROM dbo.DrugAdministrations da
INNER JOIN dbo.Patients p ON da.PatientId = p.Id
INNER JOIN dbo.Nurses n ON da.NurseId = n.Number;


--===================== Q18================
SELECT p.Name AS PatientName, w.Name AS WardName, n.Name AS NurseName, da.Dosage
FROM dbo.DrugAdministrations da
INNER JOIN dbo.Patients p ON da.PatientId = p.Id
LEFT JOIN dbo.Wards w ON p.WardId = w.Id
INNER JOIN dbo.Nurses n ON da.NurseId = n.Number;


-- ========================Q19==================
SELECT p.Name AS PatientName, c.Name AS ConsultantName, w.Name AS WardName
FROM dbo.Patients p
INNER JOIN dbo.PatientExaminations pe ON p.Id = pe.PatientId
INNER JOIN dbo.Consultants c ON pe.ConsultantId = c.Id
LEFT JOIN dbo.Wards w ON p.WardId = w.Id;


--======================= Q20========================
SELECT p.Name AS PatientName, n.Name AS NurseName, da.DrugCode, da.Dosage, da.DATE, da.Time
FROM dbo.DrugAdministrations da
INNER JOIN dbo.Patients p ON da.PatientId = p.Id
INNER JOIN dbo.Nurses n ON da.NurseId = n.Number;


-- =================Q21================
SELECT Name AS ConsultantName, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum
FROM dbo.Consultants;


--========================== Q22================
SELECT Name AS ConsultantName, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary ASC) AS RowNum
FROM dbo.Consultants;


--==================== Q23===================
SELECT Name AS ConsultantName, Salary,
       ROW_NUMBER() OVER (ORDER BY Salary DESC, Name ASC) AS RowNum
FROM dbo.Consultants;


--================= Q24===================
SELECT Name AS ConsultantName, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM dbo.Consultants;

--================ Q25====================
SELECT Name AS ConsultantName, Salary,
       RANK() OVER (ORDER BY Salary ASC) AS SalaryRank
FROM dbo.Consultants;


-- ===================Q26=======================
SELECT Name AS ConsultantName, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM dbo.Consultants
ORDER BY Salary DESC;


-- =========================Q27==============
SELECT Name AS ConsultantName, Salary,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseSalaryRank
FROM dbo.Consultants;


--======================= Q28=====================
SELECT Name AS ConsultantName, Salary,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseSalaryRank
FROM dbo.Consultants
ORDER BY Salary DESC;


--=================== Q29==================
SELECT Name AS ConsultantName, Salary,
       RANK() OVER (ORDER BY Salary DESC) AS SalaryRank,
       DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseSalaryRank
FROM dbo.Consultants;

-- ========================Q30===================
SELECT Name AS ConsultantName, Salary,
       NTILE(2) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM dbo.Consultants;


-- =========================Q31=====================
SELECT Name AS ConsultantName, Salary,
       NTILE(3) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM dbo.Consultants;


--======================= Question 32===================
SELECT Name AS ConsultantName, Salary,
       NTILE(4) OVER (ORDER BY Salary DESC) AS SalaryGroup
FROM dbo.Consultants;

