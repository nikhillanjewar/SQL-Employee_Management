--ROW_NUMBER()
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNumber
FROM Employees;


--RANK()
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Employees;


--DENSE_RANK()
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseSalaryRank
FROM Employees;


--LEAD()
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    LEAD(Salary) OVER (ORDER BY EmployeeID) AS NextEmployeeSalary
FROM Employees;


--LAG()
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    LAG(Salary) OVER (ORDER BY EmployeeID) AS PreviousEmployeeSalary
FROM Employees;