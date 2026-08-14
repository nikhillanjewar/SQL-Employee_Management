--Enable execution statistics
SET STATISTICS IO ON;
SET STATISTICS TIME ON;


--Test a query using DepartmentID
SELECT *
FROM Employees
WHERE DepartmentID = 1;


--Check the execution plan
SELECT *
FROM Employees
WHERE DepartmentID = 1;


--Remove the index temporarily
DROP INDEX IX_Employees_DepartmentID
ON Employees;

SELECT *
FROM Employees
WHERE DepartmentID = 1;

--Recreate the index
CREATE NONCLUSTERED INDEX IX_Employees_DepartmentID
ON Employees(DepartmentID);

SELECT *
FROM Employees
WHERE DepartmentID = 1;