USE EmployeeManagement;
GO

/*Table Departments*/
CREATE TABLE Departments
(
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    Location VARCHAR(100) NOT NULL,
    Budget DECIMAL(15,2) NOT NULL CHECK (Budget >= 0),
    CreatedDate DATE NOT NULL DEFAULT GETDATE()
);
GO

/*Table Designations*/
CREATE TABLE Designations
(
    DesignationID INT IDENTITY(1,1) PRIMARY KEY,
    DesignationName VARCHAR(100) NOT NULL UNIQUE,
    MinimumSalary DECIMAL(12,2) NOT NULL CHECK (MinimumSalary >= 0)
);
GO

/*Table Emplooyess*/
CREATE TABLE Employees
(
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,

    FirstName VARCHAR(50) NOT NULL,

    LastName VARCHAR(50) NOT NULL,

    Email VARCHAR(150) NOT NULL UNIQUE,

    Phone VARCHAR(15) UNIQUE,

    DateOfBirth DATE NOT NULL,

    HireDate DATE NOT NULL DEFAULT GETDATE(),

    Salary DECIMAL(12,2) NOT NULL CHECK (Salary > 0),

    Gender VARCHAR(10) NOT NULL
        CHECK (Gender IN ('Male', 'Female', 'Other')),

    DepartmentID INT NOT NULL,

    DesignationID INT NOT NULL,

    IsActive BIT NOT NULL DEFAULT 1,

    CONSTRAINT FK_Employees_Departments
        FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID),

    CONSTRAINT FK_Employees_Designations
        FOREIGN KEY (DesignationID)
        REFERENCES Designations(DesignationID)
);
GO

/*Table Projects*/
CREATE TABLE Projects
(
    ProjectID INT IDENTITY(1,1) PRIMARY KEY,

    ProjectName VARCHAR(150) NOT NULL UNIQUE,

    ClientName VARCHAR(150) NOT NULL,

    StartDate DATE NOT NULL,

    EndDate DATE NULL,

    ProjectBudget DECIMAL(15,2) NOT NULL
        CHECK (ProjectBudget >= 0),

    Status VARCHAR(30) NOT NULL
        DEFAULT 'Planned',

    CONSTRAINT CK_Projects_Status
        CHECK (Status IN
        ('Planned', 'In Progress', 'Completed', 'On Hold'))
);
GO

/*Table EmployeeProjects*/
CREATE TABLE EmployeeProjects
(
    EmployeeProjectID INT IDENTITY(1,1) PRIMARY KEY,

    EmployeeID INT NOT NULL,
    ProjectID INT NOT NULL,

    AssignedDate DATE NOT NULL DEFAULT GETDATE(),

    Role VARCHAR(100) NOT NULL,

    AllocationPercentage INT NOT NULL
        CHECK (AllocationPercentage BETWEEN 1 AND 100),

    CONSTRAINT FK_EmployeeProjects_Employees
        FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID),

    CONSTRAINT FK_EmployeeProjects_Projects
        FOREIGN KEY (ProjectID)
        REFERENCES Projects(ProjectID),

    CONSTRAINT UQ_Employee_Project
        UNIQUE (EmployeeID, ProjectID)
);
GO
SELECT *
FROM EmployeeProjects;



/*chceking the relationships between the tables*/
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_NAME IN
(
    'Employees',
    'Departments',
    'Designations',
    'Projects',
    'EmployeeProjects'
)
ORDER BY TABLE_NAME;