
--Create Audit Table
/*
CREATE TABLE EmployeeAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    ActionType VARCHAR(20),
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    ActionDate DATETIME DEFAULT GETDATE()
);

--AFTER INSERT Trigger
CREATE TRIGGER trg_Employee_AfterInsert
ON Employees
AFTER INSERT
AS
BEGIN
    INSERT INTO EmployeeAudit
    (
        EmployeeID,
        ActionType,
        NewSalary,
        ActionDate
    )
    SELECT
        EmployeeID,
        'INSERT',
        Salary,
        GETDATE()
    FROM inserted;
END;


--AFTER UPDATE Trigger
CREATE TRIGGER trg_Employee_AfterUpdate
ON Employees
AFTER UPDATE
AS
BEGIN
    INSERT INTO EmployeeAudit
    (
        EmployeeID,
        ActionType,
        OldSalary,
        NewSalary,
        ActionDate
    )
    SELECT
        D.EmployeeID,
        'UPDATE',
        D.Salary,
        I.Salary,
        GETDATE()
    FROM deleted D
    INNER JOIN inserted I
        ON D.EmployeeID = I.EmployeeID;
END;
*/

--Test the INSERT Trigger
INSERT INTO Employees
(
    FirstName,
    DepartmentID,
    Salary
)
VALUES
(
    'Rahul Sharma',
    1,
    45000
);

