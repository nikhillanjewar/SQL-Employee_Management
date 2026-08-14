/*CREATE TRIGGER trg_Employee_InsteadOfDelete
ON Employees
INSTEAD OF DELETE
AS
BEGIN
    INSERT INTO EmployeeAudit
    (
        EmployeeID,
        ActionType,
        OldSalary,
        ActionDate
    )
    SELECT
        EmployeeID,
        'DELETE',
        Salary,
        GETDATE()
    FROM deleted;
END;


--Test the Trigger
SELECT *
FROM Employees
WHERE EmployeeID = 1;


DELETE FROM Employees
WHERE EmployeeID = 1;


--Verify Employee Still Exists
SELECT *
FROM Employees
WHERE EmployeeID = 1;



--Check Audit Table
SELECT *
FROM EmployeeAudit
ORDER BY AuditID DESC;
*/