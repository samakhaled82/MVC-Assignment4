USE [University Research System];
GO

-- Q1
SELECT r.Id, r.FirstName, r.LastName, p.Title AS ProjectTitle
FROM Researcher r
LEFT JOIN WorksOn w ON r.Id = w.ResearcherId
LEFT JOIN ResearchProject p ON w.ProjectId = p.Id;
GO

-- Q2
SELECT p.Id, p.Title,
       r.FirstName + ' ' + r.LastName AS LeaderName,
       r.Email
FROM ResearchProject p
INNER JOIN Researcher r ON p.LeaderId = r.Id
WHERE EXISTS (SELECT 1 FROM Funds f WHERE f.ProjectId = p.Id);
GO

-- Q3
SELECT r.Id AS ResearcherId, r.FirstName, r.LastName, pub.Id AS PublicationId, pub.Title
FROM Researcher r
CROSS JOIN Publication pub;
-- Why it is a bad idea for production:
-- CROSS JOIN returns a Cartesian product: rows = (number of researchers) x (number of publications).
-- The result is huge, mostly meaningless (most pairs are not real authorship),
-- and it wastes CPU, memory, I/O and network bandwidth, so it slows the server down.
GO

-- Q4
SELECT sup.FirstName + ' ' + sup.LastName AS SupervisorName,
       sd.FirstName + ' ' + sd.LastName AS SupervisedName,
       s.SupervisionStartDate,
       s.Role
FROM Supervises s
INNER JOIN Researcher sup ON s.SupervisorId = sup.Id
INNER JOIN Researcher sd ON s.SupervisedId = sd.Id;
GO

-- Q5
SELECT r.*
FROM Researcher r
WHERE EXISTS (SELECT 1 FROM Publishes pb WHERE pb.ResearcherId = r.Id)
  AND NOT EXISTS (SELECT 1
                  FROM WorksOn w
                  INNER JOIN ResearchProject p ON w.ProjectId = p.Id
                  WHERE w.ResearcherId = r.Id
                    AND p.Status = 'Active');
GO

-- Q6
SELECT TOP 5 WITH TIES Id, Title, CitationCount
FROM Publication
ORDER BY CitationCount DESC;
GO

-- Q7
SELECT *
FROM Researcher
ORDER BY LastName
OFFSET 10 ROWS FETCH NEXT 10 ROWS ONLY;
GO

-- Q8
SELECT TOP 3 *
FROM Researcher
ORDER BY LastName;

SELECT *
FROM Researcher
ORDER BY LastName
OFFSET 0 ROWS FETCH NEXT 3 ROWS ONLY;
-- Are they identical? Yes, here both return the first 3 rows ordered by LastName.
-- But they are not the same feature in general.
-- Advantages of OFFSET-FETCH over TOP:
-- 1) It is ANSI SQL standard, while TOP is T-SQL only.
-- 2) It can skip rows (OFFSET), so it supports pagination. TOP cannot skip rows.
-- 3) Offset and fetch values can be variables or expressions, so pages are dynamic.
-- Note: TOP has WITH TIES and PERCENT, which OFFSET-FETCH does not have.
-- Note: OFFSET-FETCH requires ORDER BY, TOP does not.
GO

-- Q9
SELECT Id, FirstName, LastName, Building, DateOfBirth,
       ROW_NUMBER() OVER (PARTITION BY Building ORDER BY DateOfBirth ASC) AS SeqNumber
FROM Researcher;
GO

-- Q10
SELECT Title, Type, CitationCount,
       RANK() OVER (PARTITION BY Type ORDER BY CitationCount DESC) AS PubRank
FROM Publication;
GO

-- Q11
SELECT Id, Title, Status, Budget,
       RANK() OVER (PARTITION BY Status ORDER BY Budget DESC) AS RankWithGaps,
       DENSE_RANK() OVER (PARTITION BY Status ORDER BY Budget DESC) AS RankWithoutGaps
FROM ResearchProject;
-- RANK leaves gaps after ties: two rows tied at rank 1 are followed by rank 3 (1,1,3).
-- DENSE_RANK has no gaps: two rows tied at rank 1 are followed by rank 2 (1,1,2).
GO

-- Q12
SELECT r.Id,
       r.FirstName + ' ' + r.LastName AS FullName,
       COUNT(pb.PublicationId) AS PublicationCount,
       NTILE(4) OVER (ORDER BY COUNT(pb.PublicationId) DESC) AS GroupNumber
FROM Researcher r
LEFT JOIN Publishes pb ON r.Id = pb.ResearcherId
GROUP BY r.Id, r.FirstName, r.LastName;
GO

-- Q13
-- Logical execution order:
-- 1) FROM (and JOINs)
-- 2) WHERE
-- 3) GROUP BY
-- 4) HAVING
-- 5) SELECT
-- 6) ORDER BY
-- 7) TOP / OFFSET-FETCH
-- This is why a column alias defined in SELECT cannot be used in WHERE, but can be used in ORDER BY.
GO

-- Q14
-- Why the error: WHERE runs before GROUP BY and before SELECT, so
-- 1) the alias ProjectCount does not exist yet, and
-- 2) aggregate functions like COUNT(*) cannot be used in WHERE.
-- Fix: filter the groups with HAVING.
SELECT ResearcherId, COUNT(*) AS ProjectCount
FROM WorksOn
GROUP BY ResearcherId
HAVING COUNT(*) > 2;
GO

-- Q15
SELECT r.FirstName + ISNULL(' ' + r.MiddleName, '') + ' ' + r.LastName AS FullName,
       LOWER(r.Email) AS Email,
       FLOOR(DATEDIFF(DAY, r.DateOfBirth, GETDATE()) / 365.25) AS AgeInYears
FROM Researcher r;
GO

-- Q16
SELECT Id, Title,
       DATEDIFF(DAY, StartDate, ISNULL(EndDate, GETDATE())) AS DurationDays,
       MONTH(StartDate) AS StartMonth,
       YEAR(StartDate) AS StartYear
FROM ResearchProject;
GO

-- Q17
SELECT *
FROM Researcher
WHERE Email LIKE '%@university.edu';
GO

-- Q18
SELECT Id, FirstName,
       ISNULL(MiddleName, 'N/A') AS MiddleName,
       LastName, Email, DateOfBirth, Building,
       ISNULL(CAST(RoomNumber AS VARCHAR(20)), 'N/A') AS RoomNumber
FROM Researcher;
GO

-- Q19
SELECT Id, Title, Budget,
       CASE
           WHEN Budget < 50000 THEN 'Small'
           WHEN Budget BETWEEN 50000 AND 150000 THEN 'Medium'
           ELSE 'Large'
       END AS BudgetCategory
FROM ResearchProject;
GO

-- Q20
SELECT r.FirstName + ' ' + r.LastName AS FullName,
       SUM(p.Budget) AS TotalBudget
FROM Researcher r
INNER JOIN ResearchProject p ON p.LeaderId = r.Id
GROUP BY r.Id, r.FirstName, r.LastName;
GO

-- Q21
SELECT Building, COUNT(*) AS ResearcherCount
FROM Researcher
GROUP BY Building
HAVING COUNT(*) > 3;
GO

-- Q22
SELECT Type,
       AVG(CitationCount * 1.0) AS AvgCitations,
       SUM(CitationCount) AS TotalCitations,
       COUNT(*) AS PublicationCount
FROM Publication
GROUP BY Type
HAVING AVG(CitationCount * 1.0) > 50;
GO

-- Q23
SELECT ResearcherId,
       COUNT(*) AS ProjectCount,
       SUM(HoursPerWeek) AS TotalHours
FROM WorksOn
GROUP BY ResearcherId
HAVING COUNT(*) > 2 AND SUM(HoursPerWeek) > 60;
GO

-- Q24
SELECT *
FROM ResearchProject
WHERE Budget > (SELECT AVG(Budget) FROM ResearchProject);
GO

-- Q25
SELECT r.Id, r.FirstName, r.LastName, r.Building
FROM Researcher r
WHERE (SELECT COUNT(*) FROM Publishes p WHERE p.ResearcherId = r.Id)
    > (SELECT COUNT(*) * 1.0
       FROM Publishes p2
       INNER JOIN Researcher r2 ON p2.ResearcherId = r2.Id
       WHERE r2.Building = r.Building)
      / (SELECT COUNT(*) FROM Researcher r3 WHERE r3.Building = r.Building);
GO

-- Q26
SELECT r.*
FROM Researcher r
WHERE EXISTS (SELECT 1 FROM Supervises s WHERE s.SupervisorId = r.Id);
GO

-- Q27
SELECT p.Id, p.Title,
       (SELECT COUNT(*) FROM WorksOn w WHERE w.ProjectId = p.Id) AS ResearcherCount
FROM ResearchProject p;
GO

-- Q28
SELECT MAX(Budget) AS SecondHighestBudget
FROM ResearchProject
WHERE Budget < (SELECT MAX(Budget) FROM ResearchProject);
GO

-- Q29
SELECT r.*
FROM Researcher r
WHERE EXISTS (SELECT 1 FROM WorksOn w WHERE w.ResearcherId = r.Id)
  AND NOT EXISTS (SELECT 1 FROM Publishes pb WHERE pb.ResearcherId = r.Id);
GO

-- Q30
SELECT r.*
FROM Researcher r
WHERE EXISTS (SELECT 1 FROM Supervises s WHERE s.SupervisorId = r.Id)
  AND EXISTS (SELECT 1 FROM ResearchProject p WHERE p.LeaderId = r.Id);
GO

-- Q31
CREATE OR ALTER FUNCTION dbo.fn_GetProjectActiveDays (@ProjectId VARCHAR(10))
RETURNS INT
AS
BEGIN
    DECLARE @Days INT;

    SELECT @Days = DATEDIFF(DAY, StartDate, ISNULL(EndDate, GETDATE()))
    FROM ResearchProject
    WHERE Id = @ProjectId;

    RETURN @Days;
END;
GO
-- Example: SELECT dbo.fn_GetProjectActiveDays('P001');
GO

-- Q32
CREATE OR ALTER FUNCTION dbo.fn_GetResearcherProjects (@ResearcherId VARCHAR(10))
RETURNS TABLE
AS
RETURN
(
    SELECT p.Title AS ProjectTitle, w.Role, w.HoursPerWeek
    FROM WorksOn w
    INNER JOIN ResearchProject p ON w.ProjectId = p.Id
    WHERE w.ResearcherId = @ResearcherId
);
GO
-- Example: SELECT * FROM dbo.fn_GetResearcherProjects('R001');
GO

-- Q33
CREATE OR ALTER FUNCTION dbo.fn_GetResearcherStatistics (@ResearcherId VARCHAR(10))
RETURNS @Statistics TABLE
(
    ResearcherId VARCHAR(10),
    TotalProjects INT,
    TotalPublications INT,
    TotalHoursPerWeek INT,
    AverageCitationsPerPublication DECIMAL(10,2)
)
AS
BEGIN
    DECLARE @TotalProjects INT, @TotalPublications INT, @TotalHours INT, @AvgCitations DECIMAL(10,2);

    SELECT @TotalProjects = COUNT(*),
           @TotalHours = ISNULL(SUM(HoursPerWeek), 0)
    FROM WorksOn
    WHERE ResearcherId = @ResearcherId;

    SELECT @TotalPublications = COUNT(*),
           @AvgCitations = ISNULL(AVG(pub.CitationCount * 1.0), 0)
    FROM Publishes pb
    INNER JOIN Publication pub ON pb.PublicationId = pub.Id
    WHERE pb.ResearcherId = @ResearcherId;

    INSERT INTO @Statistics
    VALUES (@ResearcherId, @TotalProjects, @TotalPublications, @TotalHours, @AvgCitations);

    RETURN;
END;
GO
-- When is a multi-statement TVF preferred over an inline TVF?
-- 1) When the logic needs more than one statement (several queries, variables, IF/WHILE logic).
-- 2) When the result is built step by step (calculate values, then insert them in the returned table).
-- 3) When you need to define the returned table structure and apply extra logic or validation to the rows.
-- Inline TVF is a single SELECT and is usually faster because the optimizer expands it inside the main query
-- (like a view), while a multi-statement TVF is treated as a black box with poor row estimates.
-- Example: SELECT * FROM dbo.fn_GetResearcherStatistics('R001');
GO

-- Q34
DROP INDEX IF EXISTS IX_ResearchProject_Status_StartDate ON ResearchProject;
GO
CREATE NONCLUSTERED INDEX IX_ResearchProject_Status_StartDate
ON ResearchProject (Status, StartDate);
GO

-- Q35
-- Clustered index: sorts and stores the actual table rows in the order of the index key.
--   The leaf level of the index IS the data, so the table itself is the clustered index.
-- Non-clustered index: a separate structure that stores the key values plus a pointer
--   to the row (the clustered key, or a RID if the table is a heap). The data rows are not reordered.
-- How many clustered indexes per table: only ONE (because rows can be physically sorted in one way only).
-- A table can have many non-clustered indexes.
-- When you create a clustered index on a table that already has non-clustered indexes,
-- all the existing non-clustered indexes are rebuilt, because their row pointer changes
-- from RID to the clustered index key.
-- (If the table already has a clustered index, e.g. the primary key, it must be dropped first or recreated with DROP_EXISTING.)
GO

-- Q36
DROP INDEX IF EXISTS IX_Researcher_Email_Covering ON Researcher;
GO
CREATE NONCLUSTERED INDEX IX_Researcher_Email_Covering
ON Researcher (Email)
INCLUDE (FirstName, LastName);
GO
-- A covering index is a non-clustered index that contains ALL the columns a query needs
-- (the key columns for searching + the INCLUDE columns for the SELECT list).
-- It improves performance because SQL Server answers the query from the index alone,
-- without going back to the table to read the rest of the row (no Key Lookup),
-- which means less I/O.
GO

-- Q37
CREATE OR ALTER VIEW dbo.ActiveProjectSummary
AS
SELECT p.Id AS ProjectId,
       p.Title AS ProjectTitle,
       r.FirstName + ' ' + r.LastName AS LeaderName,
       COUNT(w.ResearcherId) AS TeamMemberCount,
       ISNULL(SUM(w.HoursPerWeek), 0) AS TotalHoursPerWeek,
       p.Budget AS TotalBudget
FROM ResearchProject p
INNER JOIN Researcher r ON p.LeaderId = r.Id
LEFT JOIN WorksOn w ON w.ProjectId = p.Id
WHERE p.Status = 'Active'
GROUP BY p.Id, p.Title, r.FirstName, r.LastName, p.Budget;
GO

-- Q38
CREATE OR ALTER VIEW dbo.ResearcherPublicationStats
WITH SCHEMABINDING
AS
SELECT r.Id AS ResearcherId,
       r.FirstName + ' ' + r.LastName AS FullName,
       COUNT_BIG(*) AS TotalPublications
FROM dbo.Researcher r
INNER JOIN dbo.Publishes pb ON pb.ResearcherId = r.Id
GROUP BY r.Id, r.FirstName, r.LastName;
GO
CREATE UNIQUE CLUSTERED INDEX IX_ResearcherPublicationStats
ON dbo.ResearcherPublicationStats (ResearcherId);
GO

-- Q39
-- Requirements and restrictions for an indexed view:
-- 1) The view must be created WITH SCHEMABINDING.
-- 2) Tables must be referenced with two-part names (dbo.TableName) and be in the same database.
-- 3) The first index on the view must be a UNIQUE CLUSTERED index.
-- 4) If the view uses GROUP BY, it must include COUNT_BIG(*).
-- 5) Not allowed: outer joins, subqueries, derived tables, CTEs, UNION, DISTINCT, TOP, ORDER BY, SELECT *, AVG (use SUM + COUNT_BIG).
-- 6) All expressions must be deterministic (no GETDATE() and so on).
-- 7) Required SET options (ANSI_NULLS, QUOTED_IDENTIFIER, ARITHABORT ... ON) when creating it.
-- Performance benefits:
-- 1) The result (joins and aggregations) is stored physically, so it is not recomputed on every query.
-- 2) SQL Server keeps it automatically up to date with the base tables.
-- 3) The optimizer can use it even when the query does not mention the view (Enterprise edition),
--    and with the NOEXPAND hint in other editions.
-- Cost: it slows INSERT/UPDATE/DELETE on the base tables and uses extra storage.
-- When to choose it:
-- - Over a regular view: when the view has expensive joins/aggregations on large data and is read many times.
-- - Over a table: when you want fresh data automatically, without writing ETL or triggers to keep a copy in sync.
-- - Not good for tables with heavy write activity.
GO

-- Q40
CREATE OR ALTER PROCEDURE dbo.AddResearcherToProject
    @ResearcherId VARCHAR(10),
    @ProjectId VARCHAR(10),
    @JoinDate DATE,
    @Role VARCHAR(50),
    @HoursPerWeek INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Researcher WHERE Id = @ResearcherId)
    BEGIN
        PRINT 'Researcher does not exist';
        RETURN -1;
    END

    IF NOT EXISTS (SELECT 1 FROM ResearchProject WHERE Id = @ProjectId)
    BEGIN
        PRINT 'Project does not exist';
        RETURN -1;
    END

    IF EXISTS (SELECT 1 FROM WorksOn WHERE ResearcherId = @ResearcherId AND ProjectId = @ProjectId)
    BEGIN
        PRINT 'Researcher is already on this project';
        RETURN -1;
    END

    BEGIN TRY
        INSERT INTO WorksOn (ResearcherId, ProjectId, JoinDate, Role, HoursPerWeek)
        VALUES (@ResearcherId, @ProjectId, @JoinDate, @Role, @HoursPerWeek);

        RETURN 0;
    END TRY
    BEGIN CATCH
        PRINT ERROR_MESSAGE();
        RETURN -1;
    END CATCH
END;
GO
-- Example: DECLARE @R INT; EXEC @R = dbo.AddResearcherToProject 'R001', 'P001', '2025-01-01', 'Member', 10; SELECT @R;
GO

-- Q41
CREATE OR ALTER PROCEDURE dbo.UpdateProjectStatus
    @ProjectId VARCHAR(10)
AS
BEGIN
    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM ResearchProject WHERE Id = @ProjectId AND Status = 'Pending')
            THROW 50001, 'Project does not exist or its status is not Pending.', 1;

        IF NOT EXISTS (SELECT 1 FROM WorksOn WHERE ProjectId = @ProjectId)
            THROW 50002, 'Project has no researcher assigned.', 1;

        IF NOT EXISTS (SELECT 1 FROM Funds WHERE ProjectId = @ProjectId)
            THROW 50003, 'Project has no funding source.', 1;

        UPDATE ResearchProject
        SET Status = 'Active'
        WHERE Id = @ProjectId;

        PRINT 'Project status updated to Active';
    END TRY
    BEGIN CATCH
        PRINT 'Error: ' + ERROR_MESSAGE();
    END CATCH
END;
GO
-- Example: EXEC dbo.UpdateProjectStatus 'P001';
GO

-- Q42
CREATE OR ALTER PROCEDURE dbo.GetResearcherStats
    @ResearcherId VARCHAR(10),
    @TotalProjects INT OUTPUT,
    @TotalPublications INT OUTPUT,
    @TotalHours INT OUTPUT
AS
BEGIN
    SELECT @TotalProjects = COUNT(*),
           @TotalHours = ISNULL(SUM(HoursPerWeek), 0)
    FROM WorksOn
    WHERE ResearcherId = @ResearcherId;

    SELECT @TotalPublications = COUNT(*)
    FROM Publishes
    WHERE ResearcherId = @ResearcherId;
END;
GO
-- Example:
-- DECLARE @P INT, @Pub INT, @H INT;
-- EXEC dbo.GetResearcherStats 'R001', @P OUTPUT, @Pub OUTPUT, @H OUTPUT;
-- SELECT @P AS TotalProjects, @Pub AS TotalPublications, @H AS TotalHours;
GO

-- Q43
CREATE OR ALTER TRIGGER dbo.trg_WorksOn_MaxProjects
ON WorksOn
AFTER INSERT
AS
BEGIN
    IF EXISTS (SELECT 1
               FROM WorksOn w
               WHERE w.ResearcherId IN (SELECT ResearcherId FROM inserted)
               GROUP BY w.ResearcherId
               HAVING COUNT(*) > 5)
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR('A researcher cannot be assigned to more than 5 projects.', 16, 1);
    END
END;
GO

-- Q44
CREATE OR ALTER TRIGGER dbo.trg_ResearchProject_AutoComplete
ON ResearchProject
AFTER UPDATE
AS
BEGIN
    IF UPDATE(EndDate)
    BEGIN
        UPDATE rp
        SET Status = 'Completed'
        FROM ResearchProject rp
        INNER JOIN inserted i ON rp.Id = i.Id
        WHERE i.EndDate < CAST(GETDATE() AS DATE)
          AND rp.Status <> 'Completed';
    END
END;
GO
-- AFTER or INSTEAD OF? AFTER.
-- The original update (and the table constraints) run first, then the trigger only fixes the Status.
-- INSTEAD OF would replace the original UPDATE, so I would have to rewrite the whole update
-- for every column manually, which is more complex and error-prone for this simple need.
GO

-- Q45
DROP TRIGGER IF EXISTS dbo.trg_Grants_AuditUpdates;
DROP TABLE IF EXISTS dbo.GrantsAudit;
GO
CREATE TABLE dbo.GrantsAudit
(
    AuditId INT IDENTITY(1,1) PRIMARY KEY,
    GrantId VARCHAR(10),
    OldAmount DECIMAL(12,2),
    NewAmount DECIMAL(12,2),
    ModifiedBy NVARCHAR(128),
    ModifiedDate DATETIME
);
GO
CREATE TRIGGER dbo.trg_Grants_AuditUpdates
ON Grants
AFTER UPDATE
AS
BEGIN
    INSERT INTO GrantsAudit (GrantId, OldAmount, NewAmount, ModifiedBy, ModifiedDate)
    SELECT d.Id, d.Amount, i.Amount, SYSTEM_USER, GETDATE()
    FROM deleted d
    INNER JOIN inserted i ON d.Id = i.Id;
END;
GO

-- Q46
BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @NewProjectId VARCHAR(10) = 'P999';
    DECLARE @LeaderId VARCHAR(10) = (SELECT TOP 1 Id FROM Researcher ORDER BY Id);
    DECLARE @GrantId VARCHAR(10) = (SELECT TOP 1 Id FROM Grants ORDER BY Id);

    -- 1) create a new research project
    INSERT INTO ResearchProject (Id, Title, StartDate, Budget, Status, LeaderId)
    VALUES (@NewProjectId, 'New Research Project', GETDATE(), 100000, 'Pending', @LeaderId);

    -- 2) assign the project leader to work on it
    INSERT INTO WorksOn (ResearcherId, ProjectId, JoinDate, Role, HoursPerWeek)
    VALUES (@LeaderId, @NewProjectId, GETDATE(), 'Project Leader', 20);

    -- 3) allocate a grant to fund it
    INSERT INTO Funds (GrantId, ProjectId, AllocationAmount, AllocationDate)
    VALUES (@GrantId, @NewProjectId, 1000, GETDATE());

    COMMIT TRANSACTION;
    PRINT 'Transaction committed successfully';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    PRINT 'Transaction rolled back. Error: ' + ERROR_MESSAGE();
END CATCH;
GO

-- Q47
-- ACID properties:
-- Atomicity: the whole transaction happens or nothing happens.
--   Example: creating a project, assigning its leader and allocating its grant is one unit;
--   if the grant insert fails, the project and the WorksOn rows are rolled back (no project without funding by mistake).
-- Consistency: a transaction moves the database from one valid state to another valid state (constraints, keys, rules stay valid).
--   Example: a WorksOn row cannot reference a project that does not exist (foreign key),
--   and HoursPerWeek must respect its CHECK constraint, otherwise the transaction fails.
-- Isolation: concurrent transactions do not see each other's uncommitted changes.
--   Example: while one user is changing a grant Amount, another user running a budget report
--   does not read a half-updated value.
-- Durability: once committed, the data survives crashes and power failures (thanks to the transaction log).
--   Example: after the committed project, leader and grant rows are saved, a server restart does not lose them.
GO

-- Q48
-- Query A uses IN, Query B uses EXISTS.
-- In SQL Server both are normally converted by the optimizer to the same plan (a semi join),
-- so in most cases they perform the same. EXISTS is conceptually often slightly better
-- because it stops searching at the first match and does not care about NULLs,
-- while IN builds/compares a list of values (and NOT IN has problems with NULLs).
-- Factors that influence the optimizer's choice:
-- 1) Indexes (for example an index on WorksOn(ProjectId, ResearcherId)).
-- 2) Statistics and the estimated number of rows returned by the subquery.
-- 3) Table sizes and the selectivity of ProjectId = 'P001'.
-- 4) NULLs in the subquery column.
-- 5) Whether the query is correlated or not, and the SQL Server version.
GO

-- Q49
-- Suggested optimizations:
-- 1) Index on ResearchProject for the filter and the sort:
--      CREATE NONCLUSTERED INDEX IX_RP_Status_StartDate ON ResearchProject (Status, StartDate DESC) INCLUDE (Title);
-- 2) Index on the join column of WorksOn so the join does not scan the table:
--      CREATE NONCLUSTERED INDEX IX_WorksOn_ProjectId ON WorksOn (ProjectId) INCLUDE (ResearcherId);
-- 3) Make sure Researcher.Id is indexed (primary key) and return only the columns needed (no SELECT *).
-- 4) Query rewrite: the WHERE only filters on the project table, so if projects without researchers
--    are not needed, change LEFT JOIN to INNER JOIN so the optimizer has more freedom to reorder joins.
-- 5) Keep statistics up to date (UPDATE STATISTICS) and add pagination (TOP / OFFSET-FETCH) if not all rows are needed.
GO

-- Q50
-- Option A (write the query each time):
--   Pros: no extra objects, flexible. Cons: duplicated code, easy to make mistakes, hard to maintain, no reuse.
-- Option B (view):
--   Pros: reusable, hides complexity, data always fresh, can be used for security.
--   Cons: not stored, so the query runs every time (no performance gain by itself), cannot take parameters.
-- Option C (stored procedure):
--   Pros: reusable, accepts parameters (for example top N), compiled plan is cached, easy to maintain in one place,
--   data always fresh, better security (EXECUTE permission only). Cons: cannot be used directly inside a SELECT as a table source.
-- Option D (indexed view):
--   Pros: result is physically stored so reads are very fast. Cons: it does not allow TOP, outer joins, or ORDER BY,
--   so a "top 10" query cannot be an indexed view; it also slows down writes and uses storage.
-- My choice: Option C (stored procedure).
-- Reason: the top 10 query needs TOP and ORDER BY (not allowed in an indexed view), the data stays fresh,
-- maintenance is in one place, and the plan is cached for good performance.
GO

