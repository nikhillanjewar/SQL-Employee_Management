--Function 1 — Get Employee Full Name

/*CREATE FUNCTION fn_GetFullName
(
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50)
)
RETURNS VARCHAR(101)
AS
BEGIN

    RETURN @FirstName + ' ' + @LastName;

END;

SELECT dbo.fn_GetFullName('Rahul', 'Sharma') AS FullName;


--Use Function 1 with Employees
SELECT
    EmployeeID,
    dbo.fn_GetFullName(FirstName, LastName) AS EmployeeName,
    Email,
    Salary
FROM Employees;


--Create Function 2
CREATE FUNCTION fn_GetAnnualSalary
(
    @MonthlySalary DECIMAL(18,2)
)
RETURNS DECIMAL(18,2)
AS
BEGIN

    RETURN @MonthlySalary * 12;

END;



--Test Function 2
SELECT dbo.fn_GetAnnualSalary(50000) AS AnnualSalary;


--Function 2 with Employees
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary AS MonthlySalary,
    dbo.fn_GetAnnualSalary(Salary) AS AnnualSalary
FROM Employees;


--Function 3
CREATE FUNCTION fn_GetExperienceYears
(
    @HireDate DATE
)
RETURNS INT
AS
BEGIN

    RETURN DATEDIFF(YEAR, @HireDate, GETDATE())
           - CASE
                WHEN DATEADD(YEAR, DATEDIFF(YEAR, @HireDate, GETDATE()), @HireDate) > GETDATE()
                THEN 1
                ELSE 0
             END;

END;

SELECT dbo.fn_GetExperienceYears('2020-08-14') AS ExperienceYears;



--Function 3 with Employees
SELECT
    EmployeeID,
    FirstName,
    LastName,
    HireDate,
    dbo.fn_GetExperienceYears(HireDate) AS ExperienceYears
FROM Employees;



--Create a complete employee report using all 3 functions
SELECT
    E.EmployeeID,

    dbo.fn_GetFullName(
        E.FirstName,
        E.LastName
    ) AS EmployeeName,

    E.Email,

    E.Salary AS MonthlySalary,

    dbo.fn_GetAnnualSalary(
        E.Salary
    ) AS AnnualSalary,

    E.HireDate,

    dbo.fn_GetExperienceYears(
        E.HireDate
    ) AS ExperienceYears

FROM Employees E;



DROP FUNCTION IF EXISTS dbo.fn_GetFullName;

DROP FUNCTION IF EXISTS dbo.fn_GetAnnualSalary;

DROP FUNCTION IF EXISTS dbo.fn_GetExperienceYears;
*/

SELECT
    name AS FunctionName
FROM sys.objects
WHERE type = 'FN'
AND name IN
(
    'fn_GetFullName',
    'fn_GetAnnualSalary',
    'fn_GetExperienceYears'
);