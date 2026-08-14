USE EmployeeManagement;
GO

SELECT *
FROM Employees;

SELECT
    DepartmentID,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID;


/*COUNT with GROUP BY*/
SELECT
    DepartmentID,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DepartmentID;


SELECT
    D.DepartmentName,
    COUNT(E.EmployeeID) AS EmployeeCount
FROM Departments D
LEFT JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;


/*SUM with GROUP BY*/
SELECT
    D.DepartmentName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;

/*AVG with GROUP BY*/
SELECT
    D.DepartmentName,
    AVG(E.Salary) AS AverageSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;


/*MIN with GROUP BY*/
SELECT
    D.DepartmentName,
    MIN(E.Salary) AS MinimumSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;

/*MAX with GROUP BY*/
SELECT
    D.DepartmentName,
    MAX(E.Salary) AS MaximumSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName;


/*Use all five functions together*/
SELECT
    D.DepartmentName,

    COUNT(E.EmployeeID) AS EmployeeCount,

    SUM(E.Salary) AS TotalSalary,

    AVG(E.Salary) AS AverageSalary,

    MIN(E.Salary) AS MinimumSalary,

    MAX(E.Salary) AS MaximumSalary

FROM Departments D

LEFT JOIN Employees E
    ON D.DepartmentID = E.DepartmentID

GROUP BY D.DepartmentName;


/*HAVING with SUM*/
SELECT
    D.DepartmentName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
HAVING SUM(E.Salary) > 600000;

/*HAVING with AVG*/
SELECT
    D.DepartmentName,
    AVG(E.Salary) AS AverageSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
HAVING AVG(E.Salary) > 60000;


/*HAVING with MAX*/
SELECT
    D.DepartmentName,
    MAX(E.Salary) AS MaximumSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
HAVING MAX(E.Salary) > 100000;


/*HAVING with MIN*/
SELECT
    D.DepartmentName,
    MIN(E.Salary) AS MinimumSalary
FROM Departments D
INNER JOIN Employees E
    ON D.DepartmentID = E.DepartmentID
GROUP BY D.DepartmentName
HAVING MIN(E.Salary) > 30000;

