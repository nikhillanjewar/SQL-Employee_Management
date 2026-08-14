USE EmployeeManagement;
GO

/*INNER JOIN*/
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;


/*INNER JOIN with Designations*/
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName,
    DG.DesignationName,
    E.Salary
FROM Employees E
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID
INNER JOIN Designations DG
    ON E.DesignationID = DG.DesignationID;


/*INNER JOIN Employees + Projects*/
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    P.ProjectName,
    P.ClientName,
    EP.Role,
    EP.AllocationPercentage
FROM Employees E
INNER JOIN EmployeeProjects EP
    ON E.EmployeeID = EP.EmployeeID
INNER JOIN Projects P
    ON EP.ProjectID = P.ProjectID;


/*LEFT JOIN*/
SELECT
    D.DepartmentID,
    D.DepartmentName,
    E.EmployeeID,
    E.FirstName,
    E.LastName
FROM Departments D
LEFT JOIN Employees E
    ON D.DepartmentID = E.DepartmentID;


/*LEFT JOIN Projects*/
SELECT
    P.ProjectID,
    P.ProjectName,
    P.ClientName,
    E.EmployeeID,
    E.FirstName,
    E.LastName
FROM Projects P
LEFT JOIN EmployeeProjects EP
    ON P.ProjectID = EP.ProjectID
LEFT JOIN Employees E
    ON EP.EmployeeID = E.EmployeeID;


/*RIGHT JOIN*/
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentID,
    D.DepartmentName
FROM Employees E
RIGHT JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;

SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    D.DepartmentName
FROM Employees E
INNER JOIN Departments D
    ON E.DepartmentID = D.DepartmentID;