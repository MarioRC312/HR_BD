--TABLAS DE COmpanyDB
USE CompanyDB;
GO

-- Empresas
CREATE TABLE Companies (
    CompanyID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Address NVARCHAR(200),
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- Departamentos
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    CompanyID INT NOT NULL,
    FOREIGN KEY (CompanyID) REFERENCES Companies(CompanyID)
);

-- Empleados
CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) UNIQUE NOT NULL,
    HireDate DATE NOT NULL DEFAULT GETDATE(),
    DepartmentID INT NOT NULL,
    ManagerID INT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);


--TABLAS DE TimeTrackerDB

USE TimeTrackerDB;
GO

-- Vacaciones
CREATE TABLE Vacations (
    VacationID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Status NVARCHAR(20) NOT NULL CHECK (Status IN ('Pending','Approved','Rejected')),
    FOREIGN KEY (EmployeeID) REFERENCES CompanyDB.dbo.Employees(EmployeeID)
);

-- Fichajes
CREATE TABLE ClockIns (
    ClockInID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    ClockInTime DATETIME NOT NULL DEFAULT GETDATE(),
    ClockOutTime DATETIME NULL,
    CONSTRAINT CK_ClockTimes CHECK (ClockOutTime IS NULL OR ClockOutTime >= ClockInTime),
    FOREIGN KEY (EmployeeID) REFERENCES CompanyDB.dbo.Employees(EmployeeID)
);

-- Notificaciones
CREATE TABLE Notifications (
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    Message NVARCHAR(255),
    SentAt DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (EmployeeID) REFERENCES CompanyDB.dbo.Employees(EmployeeID)
);