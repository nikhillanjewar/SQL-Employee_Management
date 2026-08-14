USE EmployeeManagement;
GO
/*--SELECT 
FROM Employees
WHERE EmployeeID = 10;

--Procedure 1: Insert Employee
CREATE PROCEDURE sp_InsertEmployee
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Email VARCHAR(100),
    @Phone VARCHAR(20),
    @DateOfBirth DATE,
    @HireDate DATE,
    @Salary DECIMAL(18,2),
    @Gender VARCHAR(10),
    @DepartmentID INT,
    @DesignationID INT,
    @IsActive BIT
AS
BEGIN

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
        @FirstName,
        @LastName,
        @Email,
        @Phone,
        @DateOfBirth,
        @HireDate,
        @Salary,
        @Gender,
        @DepartmentID,
        @DesignationID,
        @IsActive
    );

END;
GO


EXEC sp_InsertEmployee
    @FirstName = 'Rahul',
    @LastName = 'Joshi',
    @Email = 'rahul.joshi@company.com',
    @Phone = '9876543211',
    @DateOfBirth = '1998-07-20',
    @HireDate = '2026-08-14',
    @Salary = 65000,
    @Gender = 'Male',
    @DepartmentID = 1,
    @DesignationID = 3,
    @IsActive = 1;

SELECT *
FROM Employees
WHERE Email = 'rahul.joshi@company.com';


--Procedure 2: Get Employee by ID
CREATE PROCEDURE sp_GetEmployeeByID
    @EmployeeID INT
AS
BEGIN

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
        ON E.DesignationID = DG.DesignationID
    WHERE E.EmployeeID = @EmployeeID;

END;
GO

SELECT *
FROM Employees

--Test Procedure 2
EXEC sp_GetEmployeeByID
    @EmployeeID = 101;


--Procedure 3: Get All Employees
CREATE PROCEDURE sp_GetAllEmployees
AS
BEGIN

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
        ON E.DesignationID = DG.DesignationID
    ORDER BY E.EmployeeID;

END;
GO
EXEC sp_GetAllEmployees;


--Procedure 4: Update Employee 
CREATE PROCEDURE sp_UpdateEmployee
    @EmployeeID INT,
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @Phone VARCHAR(20),
    @Salary DECIMAL(18,2),
    @DepartmentID INT,
    @DesignationID INT,
    @IsActive BIT
AS
BEGIN

    UPDATE Employees
    SET
        FirstName = @FirstName,
        LastName = @LastName,
        Phone = @Phone,
        Salary = @Salary,
        DepartmentID = @DepartmentID,
        DesignationID = @DesignationID,
        IsActive = @IsActive
    WHERE EmployeeID = @EmployeeID;

END;
GO


--Test Procedure 4
EXEC sp_UpdateEmployee
    @EmployeeID = 101,
    @FirstName = 'Rahul',
    @LastName = 'Sharma',
    @Phone = '9999999999',
    @Salary = 75000,
    @DepartmentID = 2,
    @DesignationID = 4,
    @IsActive = 1;

SELECT *
FROM Employees
WHERE EmployeeID = 101;


--Procedure 5: Delete Employee
CREATE PROCEDURE sp_DeleteEmployee
    @EmployeeID INT
AS
BEGIN

    DELETE FROM EmployeeProjects
    WHERE EmployeeID = @EmployeeID;

    DELETE FROM Employees
    WHERE EmployeeID = @EmployeeID;

END;
GO