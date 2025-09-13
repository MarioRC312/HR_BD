--DATOS DE EJEMPLO RANDOM
USE CompanyDB;
GO
INSERT INTO Companies (Name, Address) VALUES ('TechCorp', 'Barcelona'), ('HealthPlus', 'Madrid');

INSERT INTO Departments (Name, CompanyID) VALUES ('IT',1), ('HR',1), ('Medicina',2);

INSERT INTO Employees (FirstName, LastName, Email, DepartmentID, ManagerID)
VALUES ('Mario','Ruiz','mario@techcorp.com',1,NULL),
       ('Laura','Martinez','laura@techcorp.com',2,1),
       ('Carlos','Sanchez','carlos@healthplus.com',3,NULL);


USE TimeTrackerDB;
GO
INSERT INTO Vacations (EmployeeID, StartDate, EndDate, Status)
VALUES (1,'2025-09-15','2025-09-20','Pending'),
       (2,'2025-09-18','2025-09-22','Approved');

INSERT INTO ClockIns (EmployeeID, ClockInTime, ClockOutTime)
VALUES (1,'2025-09-10 08:55','2025-09-10 17:30'),
       (2,'2025-09-10 09:15','2025-09-10 18:00');