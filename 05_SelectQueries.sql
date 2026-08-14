USE EmployeeManagement;
GO

SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary > 60000;

SELECT
    EmployeeID,
    FirstName,
    LastName,
    DepartmentID
FROM Employees
WHERE DepartmentID = 1;


/*SELECT with LIKE*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Email
FROM Employees
WHERE FirstName LIKE 'A%';

/*LIKE — Ends with*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Email
FROM Employees
WHERE Email LIKE '%@company.com';

/*LIKE — Contains*/
SELECT
    EmployeeID,
    FirstName,
    LastName
FROM Employees
WHERE LastName LIKE '%sh%';

/*SELECT with IN*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    DepartmentID
FROM Employees
WHERE DepartmentID IN (1, 2, 3);

/*SELECT with BETWEEN*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary BETWEEN 50000 AND 80000;

/*SELECT with ORDER BY*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
ORDER BY Salary DESC;

/*Combine WHERE and ORDER BY*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary > 60000
ORDER BY Salary DESC;

/*Combine LIKE and ORDER BY*/
SELECT
    EmployeeID,
    FirstName,
    LastName
FROM Employees
WHERE FirstName LIKE 'A%'
ORDER BY FirstName ASC;

/*Combine IN and ORDER BY*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    DepartmentID,
    Salary
FROM Employees
WHERE DepartmentID IN (1, 2, 3)
ORDER BY Salary DESC;

/*Combine BETWEEN and ORDER BY*/
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees
WHERE Salary BETWEEN 50000 AND 80000
ORDER BY Salary DESC;