USE EmployeeManagement;
GO

/*INSERT operation*/
INSERT INTO Employees
(
    FirstName,
    LastName,
    Email,
    Phone,
    DateOfBirth,
    HireDate,
    Salary,
    Gender,
    DepartmentID,
    DesignationID,
    IsActive
)
VALUES
(
    'Nikhil',
    'Lanjewar',
    'nikhil.Lanjewar@company.com',
    '9876543210',
    '2003-07-14',
    '2026-08-11',
    65000,
    'Male',
    1,
    3,
    1
);
GO


SELECT *
FROM Employees
WHERE Email = 'nikhil.Lanjewar@company.com';


/*UPDATE operation*/
UPDATE Employees
SET Salary = 75000
WHERE Email = 'nikhil.Lanjewar@company.com';
GO

UPDATE Employees
SET Salary = 75000;

WHERE Email = 'nikhil.Lanjewar@company.com';

SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary

FROM Employees
WHERE Email = 'nikhil.Lanjewar@company.com';

/*UPDATE another field*/
UPDATE Employees
SET
    Salary = 80000,
    DepartmentID = 2,
    DesignationID = 4
WHERE Email = 'nikhil.Lanjewar@company.com';
GO

SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    DepartmentID,
    DesignationID
FROM Employees
WHERE Email = 'nikhil.Lanjewar@company.com';


/*DELETE operation*/
DELETE FROM EmployeeProjects
WHERE EmployeeID =
(
    SELECT EmployeeID
    FROM Employees
    WHERE Email = 'nikhil.Lanjewar@company.com'
);
GO

/*Delete the employee*/
DELETE FROM Employees
WHERE Email = 'nikhil.Lanjewar@company.com';
GO