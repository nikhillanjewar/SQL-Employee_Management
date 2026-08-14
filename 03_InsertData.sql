USE EmployeeManagement;
GO

/*Inserting data into Departments table*/
INSERT INTO Departments
(
    DepartmentName,
    Location,
    Budget
)
VALUES
('Information Technology', 'Mumbai', 25000000),
('Finance', 'Pune', 15000000),
('Human Resources', 'Mumbai', 10000000),
('Sales', 'Delhi', 20000000),
('Marketing', 'Bangalore', 18000000),
('Operations', 'Hyderabad', 22000000),
('Procurement', 'Pune', 12000000),
('Quality Assurance', 'Mumbai', 14000000),
('Research and Development', 'Bangalore', 30000000),
('Customer Support', 'Chennai', 11000000);
GO

/*to check the data inserted into Departments table*/
SELECT *
FROM Departments;

/*Inserting data into Designations table*/
INSERT INTO Designations
(
    DesignationName,
    MinimumSalary
)
VALUES
('Intern', 15000),
('Junior Developer', 30000),
('Software Developer', 50000),
('Senior Software Developer', 80000),
('Team Lead', 100000),
('Project Manager', 120000),
('Business Analyst', 60000),
('HR Executive', 35000),
('Finance Analyst', 45000),
('Sales Executive', 30000),
('Marketing Executive', 35000),
('QA Engineer', 45000),
('Senior QA Engineer', 70000),
('DevOps Engineer', 65000),
('Solution Architect', 130000);
GO

/*to check the data inserted into Designations table*/
SELECT *
FROM Designations;


/*inserting data into Projects table*/
INSERT INTO Projects
(
    ProjectName,
    ClientName,
    StartDate,
    EndDate,
    ProjectBudget,
    Status
)
VALUES
('ERP Implementation', 'Mahavir Industries', '2026-01-10', NULL, 5000000, 'In Progress'),
('CRM Development', 'Techno Solutions Pvt Ltd', '2026-02-01', NULL, 3500000, 'In Progress'),
('HR Management Portal', 'Global Enterprises', '2026-03-15', NULL, 1800000, 'In Progress'),
('Mobile Banking Application', 'Secure Bank Ltd', '2025-11-01', '2026-07-31', 6000000, 'Completed'),
('E-Commerce Platform', 'Retail World Pvt Ltd', '2026-04-01', NULL, 4500000, 'In Progress'),
('Data Migration Project', 'Mahavir Industries', '2026-05-01', NULL, 2200000, 'In Progress'),
('Power BI Analytics Dashboard', 'Analytics Corp', '2026-06-01', NULL, 1200000, 'Planned'),
('Customer Service Portal', 'Customer First Ltd', '2026-01-20', NULL, 2800000, 'In Progress'),
('Inventory Management System', 'Manufacturing Solutions', '2026-02-15', NULL, 3200000, 'On Hold'),
('Cloud Infrastructure Migration', 'Tech Solutions India', '2026-07-01', NULL, 7000000, 'Planned');
GO

/*to check the data inserted into Projects table*/
SELECT *
FROM Projects;


/*Inserting emploeyees data into Employees table*/
DECLARE @Counter INT = 1;

WHILE @Counter <= 100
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
        CASE (@Counter % 20)
            WHEN 1 THEN 'Rahul'
            WHEN 2 THEN 'Priya'
            WHEN 3 THEN 'Amit'
            WHEN 4 THEN 'Sneha'
            WHEN 5 THEN 'Rohan'
            WHEN 6 THEN 'Neha'
            WHEN 7 THEN 'Vikram'
            WHEN 8 THEN 'Pooja'
            WHEN 9 THEN 'Aditya'
            WHEN 10 THEN 'Kavita'
            WHEN 11 THEN 'Akash'
            WHEN 12 THEN 'Anjali'
            WHEN 13 THEN 'Saurabh'
            WHEN 14 THEN 'Meera'
            WHEN 15 THEN 'Karan'
            WHEN 16 THEN 'Shweta'
            WHEN 17 THEN 'Arjun'
            WHEN 18 THEN 'Nikita'
            WHEN 19 THEN 'Varun'
            ELSE 'Simran'
        END,

        CASE (@Counter % 20)
            WHEN 1 THEN 'Sharma'
            WHEN 2 THEN 'Patil'
            WHEN 3 THEN 'Kulkarni'
            WHEN 4 THEN 'Deshmukh'
            WHEN 5 THEN 'Joshi'
            WHEN 6 THEN 'Pawar'
            WHEN 7 THEN 'Jadhav'
            WHEN 8 THEN 'More'
            WHEN 9 THEN 'Mehta'
            WHEN 10 THEN 'Chavan'
            WHEN 11 THEN 'Kadam'
            WHEN 12 THEN 'Bhosale'
            WHEN 13 THEN 'Desai'
            WHEN 14 THEN 'Mishra'
            WHEN 15 THEN 'Gupta'
            WHEN 16 THEN 'Verma'
            WHEN 17 THEN 'Singh'
            WHEN 18 THEN 'Nair'
            WHEN 19 THEN 'Reddy'
            ELSE 'Iyer'
        END,

        'employee' + CAST(@Counter AS VARCHAR(10)) + '@company.com',

        '9' + RIGHT('000000000' + CAST(100000000 + @Counter AS VARCHAR(9)), 9),

        DATEADD(
            DAY,
            -(
                8000 +
                (@Counter * 37)
            ),
            CAST(GETDATE() AS DATE)
        ),

        DATEADD(
            DAY,
            -(
                @Counter * 25
            ),
            CAST(GETDATE() AS DATE)
        ),

        30000 + ((@Counter % 20) * 5000),

        CASE
            WHEN @Counter % 2 = 0 THEN 'Female'
            ELSE 'Male'
        END,

        ((@Counter - 1) % 10) + 1,

        ((@Counter - 1) % 15) + 1,

        CASE
            WHEN @Counter % 15 = 0 THEN 0
            ELSE 1
        END
    );

    SET @Counter = @Counter + 1;

END;
GO

/*to check the total number of employees inserted into Employees table*/
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

/*View the employee data*/
SELECT *
FROM Employees
ORDER BY EmployeeID;


/*Insert EmployeeProjects*/
INSERT INTO EmployeeProjects
(
    EmployeeID,
    ProjectID,
    AssignedDate,
    Role,
    AllocationPercentage
)
SELECT
    EmployeeID,
    ((EmployeeID - 1) % 10) + 1,
    DATEADD(DAY, -(EmployeeID * 3), CAST(GETDATE() AS DATE)),
    CASE
        WHEN DesignationID IN (1, 2, 3) THEN 'Developer'
        WHEN DesignationID IN (4, 5) THEN 'Senior Developer'
        WHEN DesignationID IN (6, 7) THEN 'Project Lead'
        WHEN DesignationID IN (8, 9) THEN 'Business Support'
        WHEN DesignationID IN (10, 11) THEN 'Business Team'
        WHEN DesignationID IN (12, 13) THEN 'Quality Engineer'
        WHEN DesignationID = 14 THEN 'DevOps Engineer'
        ELSE 'Technical Architect'
    END,
    CASE
        WHEN EmployeeID % 3 = 0 THEN 100
        WHEN EmployeeID % 2 = 0 THEN 75
        ELSE 50
    END
FROM Employees;
GO

/*to check the total number of employee projects inserted into EmployeeProjects table*/
SELECT COUNT(*) AS TotalEmployeeProjects
FROM EmployeeProjects;


/*Check all records*/
SELECT 'Departments' AS TableName, COUNT(*) AS TotalRecords
FROM Departments

UNION ALL

SELECT 'Designations', COUNT(*)
FROM Designations

UNION ALL

SELECT 'Employees', COUNT(*)
FROM Employees

UNION ALL

SELECT 'Projects', COUNT(*)
FROM Projects

UNION ALL

SELECT 'EmployeeProjects', COUNT(*)
FROM EmployeeProjects;