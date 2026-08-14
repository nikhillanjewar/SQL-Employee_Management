
--CTE to Display Employees with Department Names
/*
ITH EmployeeDetails AS
(
    SELECT
        E.EmployeeID,
        E.FirstName,
        E.LastName,
        E.DepartmentID,
        E.Salary
    FROM Employees E
)
SELECT
    ED.EmployeeID,
    ED.FirstName,
    ED.LastName,
    D.DepartmentName,
    ED.Salary
FROM EmployeeDetails ED
INNER JOIN Departments D
    ON ED.DepartmentID = D.DepartmentID;


--CTE to Find Employees Earning More Than Average Salary
WITH AverageSalary AS
(
    SELECT AVG(Salary) AS AvgSalary
    FROM Employees
)
SELECT
    E.EmployeeID,
    E.FirstName,
    E.LastName,
    E.Salary
FROM Employees E
CROSS JOIN AverageSalary A
WHERE E.Salary > A.AvgSalary;



--CTE to Calculate Department-wise Salary
WITH DepartmentSalary AS
(
    SELECT
        DepartmentID,
        COUNT(EmployeeID) AS EmployeeCount,
        SUM(Salary) AS TotalSalary,
        AVG(Salary) AS AverageSalary
    FROM Employees
    GROUP BY DepartmentID
)
SELECT
    DS.DepartmentID,
    D.DepartmentName,
    DS.EmployeeCount,
    DS.TotalSalary,
    DS.AverageSalary
FROM DepartmentSalary DS
INNER JOIN Departments D
    ON DS.DepartmentID = D.DepartmentID;
*/


--CTE with Ranking
WITH EmployeeRanking AS
(
    SELECT
        EmployeeID,
        FirstName,
        LastName,
        DepartmentID,
        Salary,
        RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
    FROM Employees
)
SELECT *
FROM EmployeeRanking
ORDER BY SalaryRank;


--CTE = Common Table Expression
--A CTE is a temporary named result set that exists only for the duration of a single SQL statement.
--Basic syntax:
/*
WITH CTE_Name AS
(
    SELECT ...
)
SELECT *
FROM CTE_Name;
*/