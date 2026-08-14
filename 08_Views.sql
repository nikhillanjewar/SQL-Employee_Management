USE EmployeeManagement;
GO


/*View 1: Employee Details Report*/
CREATE VIEW vw_EmployeeDetails
AS
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    E.Email,
    E.Phone,
    D.DepartmentName,
    DG.DesignationName,
    E.Salary,
    E.HireDate,
    E.IsActive
FROM Employees E
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID
INNER JOIN Designations DG
    ON E.DesignationID = DG.DesignationID;
GO

SELECT *
FROM vw_EmployeeDetails;



/*View 2: Department Salary Report
CREATE VIEW vw_DepartmentSalaryReport
AS
SELECT
    D.DepartmentID,
    D.DepartmentName,

    COUNT(E.EmployeeID) AS EmployeeCount,

    SUM(E.Salary) AS TotalSalary,

    AVG(E.Salary) AS AverageSalary,

    MIN(E.Salary) AS MinimumSalary,

    MAX(E.Salary) AS MaximumSalary

FROM Departments D

LEFT JOIN Employees E
    ON D.DepartmentID = E.DepartmentID

GROUP BY
    D.DepartmentID,
    D.DepartmentName;
GO
*/

/*View 3: Employee Project Report*/
USE EmployeeManagement;
GO

CREATE VIEW vw_EmployeeProjectReport
AS
SELECT
    E.EmployeeID,
    E.FirstName + ' ' + E.LastName AS EmployeeName,
    D.DepartmentName,
    P.ProjectID,
    P.ProjectName,
    P.ClientName,
    P.Status AS ProjectStatus,
    EP.Role,
    EP.AllocationPercentage,
    EP.AssignedDate
FROM EmployeeProjects EP
INNER JOIN Employees E
    ON EP.EmployeeID = E.EmployeeID
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID
INNER JOIN Projects P
    ON EP.ProjectID = P.ProjectID;
GO


USE EmployeeManagement;
GO

SELECT *
FROM vw_EmployeeDetails;
GO

/*
SELECT *
FROM vw_DepartmentSalaryReport;
GO
*/

SELECT *
FROM vw_EmployeeProjectReport;
GO

SELECT *
FROM INFORMATION_SCHEMA.VIEWS
WHERE TABLE_NAME = 'vw_DepartmentSalaryReport';