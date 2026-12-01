--Ass8

-- Q1

SELECT
    Id AS PatientId,
    Name AS PatientName,
    DOB,
    WardId
INTO PatientIndexDemo
FROM Patients;

CREATE CLUSTERED INDEX IX_PatientIndexDemo_PatientId
ON PatientIndexDemo(PatientId);

-- Q2
SELECT
    Id AS ConsultantId,
    Name AS ConsultantName,
    Salary
INTO ConsultantIndexDemo
FROM Consultants;

CREATE CLUSTERED INDEX IX_ConsultantIndexDemo_ConsultantId
ON ConsultantIndexDemo(ConsultantId);

-- Q3

CREATE NONCLUSTERED INDEX IX_Patients_WardId
ON Patients(WardId);


-- Q4

CREATE NONCLUSTERED INDEX IX_Consultants_Salary
ON Consultants(Salary);


-- Q5

CREATE NONCLUSTERED INDEX IX_DrugAdministrations_PatientId_DrugCode
ON DrugAdministrations(PatientId, DrugCode);


-- Q6

CREATE NONCLUSTERED INDEX IX_Patients_WardId_Include
ON Patients(WardId)
INCLUDE (Name, DOB);


-- Q7

CREATE UNIQUE NONCLUSTERED INDEX IX_Consultants_Name
ON Consultants(Name);


-- Q8

CREATE TABLE PatientDrugAssignmentDemo
(
    PatientId INT,
    DrugCode INT,
    StartDate DATE
);

CREATE UNIQUE NONCLUSTERED INDEX IX_PatientDrugAssignmentDemo
ON PatientDrugAssignmentDemo(PatientId, DrugCode);


-- Q9

INSERT INTO PatientDrugAssignmentDemo
VALUES (1, 101, '2026-01-01');


INSERT INTO PatientDrugAssignmentDemo
VALUES (1, 101, '2026-02-01');


-- Q10

EXEC sp_helpindex 'Patients';


-- Q11

SELECT
    t.name AS TableName,
    i.name AS IndexName,
    i.type_desc AS IndexType
FROM sys.indexes i
INNER JOIN sys.tables t
    ON i.object_id = t.object_id
WHERE i.name IS NOT NULL
ORDER BY t.name;


-- Q12

DROP INDEX IX_Consultants_Salary
ON Consultants;


-- Q13
DROP INDEX IX_Patients_WardId_DOB
ON Patients;

CREATE NONCLUSTERED INDEX IX_Patients_WardId_DOB
ON Patients(WardId, DOB);
-- Q14
CREATE NONCLUSTERED INDEX IX_DrugAdministrations_PatientId_DATE
ON DrugAdministrations(PatientId, [DATE])
INCLUDE (DrugCode, Dosage);
