# HR_TimeTracker

Proyecto de **gestión de empleados, vacaciones y control horario** desarrollado en **SQL Server**.  
Este proyecto está diseñado como demostración de conocimientos en **modelado de bases de datos**, uso de **constraints, foreign keys, vistas, procedimientos almacenados y triggers**.

---------------------------------------------------------

## Características principales

- **Dos bases de datos relacionadas**
  - `CompanyDB`: Empresas, departamentos y empleados.
  - `TimeTrackerDB`: Vacaciones, fichajes y notificaciones.

- **Relaciones y Constraints**
  - Claves foráneas entre bases de datos (`Employees` ↔ `Vacations`, `ClockIns`, `Notifications`).
  - `CHECK` constraints para validación de datos (ej. estado de vacaciones, horas de entrada/salida).
  - Emails únicos por empleado.
  - Relación recursiva `ManagerID` en empleados.

- **Vistas**
  - `vw_ActiveVacations`: vacaciones activas.
  - `vw_DepartmentEmployees`: empleados con su departamento y empresa.
  - `vw_LateClockIns`: empleados que han fichado tarde.

- **Stored Procedures**
  - `sp_ApproveVacation`: aprobar vacaciones y enviar notificación.
  - `sp_GetWorkedHours`: calcular horas trabajadas en un rango.

- **Trigger**
  - `trg_CheckVacationOverlap`: evita solapamiento de vacaciones aprobadas.


---------------------------------------------------------

## Estructura de archivos

HR_TimeTracker/
	scripts/
		crearBD/
		tablas/
		vistas_constrains_procesos_triggers/
		datos/
	README.md
	diagrama.png

---------------------------------------------------------

## Instrucciones de uso

1. Clonar este repositorio:
   ```bash
   git clone https://github.com/MarioRC312/HR_BD.git

2. Abrir SQL Server Management Studio o Azure Data Studio (Lo que mas uses).

3. Ejecutar en orden los scripts dentro de /scripts:

	crearBD.sql
	tablas.sql
	vistas_constrains_procesos_triggers.sql
	datos.sql

4. Verificar las tablas y relaciones.


## Ejemplos de consultas

-- Ver empleados y sus vacaciones activas
SELECT * FROM vw_ActiveVacations;

-- Ver empleados con su empresa y departamento
SELECT * FROM vw_DepartmentEmployees;

-- Ver fichajes después de las 9:00
SELECT * FROM vw_LateClockIns;

-- Aprobar una vacación
EXEC sp_ApproveVacation @VacationID = 1, @ManagerID = 1;

-- Calcular horas trabajadas
EXEC sp_GetWorkedHours @EmployeeID = 1, @StartDate = '2025-09-01', @EndDate = '2025-09-10';


## Objetivo

Este proyecto sirve como portfolio técnico para mostrar experiencia en:

-Modelado relacional
-Optimización y validación con constraints
-Implementación de lógica de negocio en la BD (procedimientos y triggers)
-Generación de consultas avanzadas y vistas

## Autor

Mario Ruiz

https://www.linkedin.com/in/mario-ruiz-castillo-9b7a4027a/
