--VISTAS

-- Vacaciones activas
CREATE VIEW vw_ActiveVacations AS
SELECT v.VacationID, e.FirstName, e.LastName, v.StartDate, v.EndDate, v.Status
FROM Vacations v
JOIN CompanyDB.dbo.Employees e ON v.EmployeeID = e.EmployeeID
WHERE v.Status = 'Approved' AND GETDATE() BETWEEN v.StartDate AND v.EndDate;

-- Empleados con su departamento y empresa
CREATE VIEW vw_DepartmentEmployees AS
SELECT e.EmployeeID, e.FirstName, e.LastName, d.Name AS Department, c.Name AS Company
FROM CompanyDB.dbo.Employees e
JOIN CompanyDB.dbo.Departments d ON e.DepartmentID = d.DepartmentID
JOIN CompanyDB.dbo.Companies c ON d.CompanyID = c.CompanyID;

-- Fichajes tardíos (después de las 9:00 AM)
CREATE VIEW vw_LateClockIns AS
SELECT e.FirstName, e.LastName, c.ClockInTime
FROM ClockIns c
JOIN CompanyDB.dbo.Employees e ON c.EmployeeID = e.EmployeeID
WHERE CAST(c.ClockInTime AS TIME) > '09:00:00';


--STORED PROCEDURES

-- Aprobar vacaciones
CREATE PROCEDURE sp_ApproveVacation
    @VacationID INT,
    @ManagerID INT
AS
BEGIN
    UPDATE Vacations
    SET Status = 'Approved'
    WHERE VacationID = @VacationID;
    
    INSERT INTO Notifications (EmployeeID, Message)
    SELECT EmployeeID, 'Tu solicitud de vacaciones ha sido aprobada por el Manager ' + CAST(@ManagerID AS NVARCHAR)
    FROM Vacations WHERE VacationID = @VacationID;
END
GO

-- Calcular horas trabajadas
CREATE PROCEDURE sp_GetWorkedHours
    @EmployeeID INT,
    @StartDate DATE,
    @EndDate DATE
AS
BEGIN
    SELECT e.FirstName, e.LastName,
           SUM(DATEDIFF(HOUR, c.ClockInTime, c.ClockOutTime)) AS TotalHours
    FROM ClockIns c
    JOIN CompanyDB.dbo.Employees e ON c.EmployeeID = e.EmployeeID
    WHERE c.EmployeeID = @EmployeeID
      AND CAST(c.ClockInTime AS DATE) BETWEEN @StartDate AND @EndDate
    GROUP BY e.FirstName, e.LastName;
END
GO

--TRIGGER

-- Evitar solapamiento de vacaciones aprobadas
CREATE TRIGGER trg_CheckVacationOverlap
ON Vacations
FOR INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Vacations v
        JOIN inserted i ON v.EmployeeID = i.EmployeeID
        WHERE v.Status = 'Approved'
          AND i.Status = 'Approved'
          AND v.VacationID <> i.VacationID
          AND (i.StartDate BETWEEN v.StartDate AND v.EndDate
               OR i.EndDate BETWEEN v.StartDate AND v.EndDate)
    )
    BEGIN
        RAISERROR ('El empleado ya tiene vacaciones aprobadas en ese rango de fechas.', 16, 1);
        ROLLBACK TRANSACTION;
    END
END
GO