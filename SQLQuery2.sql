USE ERD_Project;
GO

-- Drop child tables first (safe re-run)
DROP TABLE IF EXISTS dbo.Works_On;
DROP TABLE IF EXISTS dbo.Manages;
DROP TABLE IF EXISTS dbo.Dependent;
DROP TABLE IF EXISTS dbo.Project;
DROP TABLE IF EXISTS dbo.Employee;
DROP TABLE IF EXISTS dbo.Department_Location;
DROP TABLE IF EXISTS dbo.Department;
GO

-- Department
CREATE TABLE dbo.Department (
    DNUM INT PRIMARY KEY,
    DName NVARCHAR(100) NOT NULL,
    CONSTRAINT UQ_Department_DName UNIQUE (DName)
);
GO

-- Department_Location (normalize multi-valued Locations)
CREATE TABLE dbo.Department_Location (
    DNUM INT NOT NULL,
    Location NVARCHAR(200) NOT NULL,
    CONSTRAINT PK_Department_Location PRIMARY KEY (DNUM, Location),
    CONSTRAINT FK_DepLoc_Department FOREIGN KEY (DNUM) REFERENCES dbo.Department (DNUM) ON DELETE CASCADE
);
GO

-- Employee
CREATE TABLE dbo.Employee (
    SSN VARCHAR(11) PRIMARY KEY,        -- allow format '123-45-6789'
    Fname NVARCHAR(50) NOT NULL,
    Lname NVARCHAR(50) NOT NULL,
    BirthDate DATE NOT NULL,
    Gender CHAR(1) NOT NULL CHECK (Gender IN ('M','F')),
    DepartmentID INT NOT NULL,
    SupervisorSSN VARCHAR(11) NULL,
    CONSTRAINT FK_Employee_Department FOREIGN KEY (DepartmentID) REFERENCES dbo.Department (DNUM),
    CONSTRAINT FK_Employee_Supervisor FOREIGN KEY (SupervisorSSN) REFERENCES dbo.Employee (SSN)
);
GO

-- Project
CREATE TABLE dbo.Project (
    PNumber INT PRIMARY KEY,
    PName NVARCHAR(100) NOT NULL,
    Location NVARCHAR(100) NULL,
    City NVARCHAR(100) NULL,
    DepartmentID INT NOT NULL,
    CONSTRAINT FK_Project_Department FOREIGN KEY (DepartmentID) REFERENCES dbo.Department (DNUM)
);
GO

-- Works_On (many-to-many between Employee and Project; has WorkingHours)
CREATE TABLE dbo.Works_On (
    SSN VARCHAR(11) NOT NULL,
    PNumber INT NOT NULL,
    WorkingHours DECIMAL(6,2) NOT NULL CHECK (WorkingHours >= 0),
    CONSTRAINT PK_WorksOn PRIMARY KEY (SSN, PNumber),
    CONSTRAINT FK_WorksOn_Employee FOREIGN KEY (SSN) REFERENCES dbo.Employee (SSN),
    CONSTRAINT FK_WorksOn_Project FOREIGN KEY (PNumber) REFERENCES dbo.Project (PNumber)
);
GO

-- Dependent (exists only while employee employed; cascade delete)
CREATE TABLE dbo.Dependent (
    SSN VARCHAR(11) NOT NULL,
    DependentName NVARCHAR(100) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M','F')),
    BirthDate DATE NULL,
    CONSTRAINT PK_Dependent PRIMARY KEY (SSN, DependentName),
    CONSTRAINT FK_Dependent_Employee FOREIGN KEY (SSN) REFERENCES dbo.Employee (SSN) ON DELETE CASCADE
);
GO

-- Manages (one manager per department; store HireDate)
CREATE TABLE dbo.Manages (
    DNUM INT PRIMARY KEY,    -- one manager per department
    SSN VARCHAR(11) NOT NULL,
    HireDate DATE NOT NULL,
    CONSTRAINT FK_Manages_Department FOREIGN KEY (DNUM) REFERENCES dbo.Department (DNUM),
    CONSTRAINT FK_Manages_Employee FOREIGN KEY (SSN) REFERENCES dbo.Employee (SSN)
);
GO
