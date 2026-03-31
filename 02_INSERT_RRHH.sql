/* ==========================================
   1. LIMPIEZA Y REINICIO DE IDs (ESTILO POSTGRESQL)
   ========================================================= */
TRUNCATE TABLE 
    Ausencias, 
    EvaluacionesDesempeno, 
    EmpleadosCapacitaciones, 
    Capacitaciones, 
    Empleados, 
    Puestos, 
    Departamentos, 
    Oficinas 
RESTART IDENTITY CASCADE; /*CON ESTA LÍNEA DE CÓDIGO REINICIO TODOS IDS A CERO */

/* ==========================================
   2. INSERT OFICINAS
   ========================================================= */
INSERT INTO Oficinas (CodigoOficina, Ciudad, Pais, Region, CodigoPostal, Telefono, Direccion)
VALUES
('MAD-CENTRO', 'Madrid', 'España', 'Europa', '28001', '+34-910000001', 'Calle Gran Vía 100'),
('BOG-NORTE', 'Bogotá', 'Colombia', 'LatAm', '110111', '+57-601000001', 'Carrera 15 #100-20'),
('MEX-POLANCO', 'Ciudad de México', 'México', 'LatAm', '11560', '+52-550000001', 'Av. Ejército Nacional 250'),
('LIM-SANISIDRO', 'Lima', 'Perú', 'LatAm', '15073', '+51-100000001', 'Av. Javier Prado 850'),
('BUE-PUERTO', 'Buenos Aires', 'Argentina', 'Cono Sur', 'C1107', '+54-110000001', 'Av. Alicia Moreau 300');

DO $$ 
BEGIN 
    RAISE NOTICE 'Oficinas insertadas exitosamente.'; 
END $$; /* VALIDACIÓN SI LAS OFICINAS QUEDARON INSERTADAS EXITOSAMENTE */
/* ==========================================
   3. INSERT DEPARTAMENTOS
   ========================================================= */
INSERT INTO Departamentos (NombreDepartamento, Descripcion, OficinaID)
SELECT 'Recursos Humanos', 'Gestión integral de talento humano', OficinaID FROM Oficinas WHERE CodigoOficina = 'BOG-NORTE';

INSERT INTO Departamentos (NombreDepartamento, Descripcion, OficinaID)
SELECT 'Tecnología', 'Desarrollo, soporte e infraestructura', OficinaID FROM Oficinas WHERE CodigoOficina = 'MAD-CENTRO';

INSERT INTO Departamentos (NombreDepartamento, Descripcion, OficinaID)
SELECT 'Ventas', 'Gestión comercial y cierre de negocios', OficinaID FROM Oficinas WHERE CodigoOficina = 'MEX-POLANCO';

INSERT INTO Departamentos (NombreDepartamento, Descripcion, OficinaID)
SELECT 'Finanzas', 'Planeación financiera y contabilidad', OficinaID FROM Oficinas WHERE CodigoOficina = 'LIM-SANISIDRO';

INSERT INTO Departamentos (NombreDepartamento, Descripcion, OficinaID)
SELECT 'Marketing', 'Marca, campañas y estrategia digital', OficinaID FROM Oficinas WHERE CodigoOficina = 'BUE-PUERTO';

DO $$ 
BEGIN 
    RAISE NOTICE 'Departamentos insertados exitosamente.'; 
END $$; /* MUESTRA SI LOS DEPARTAMENTOS QUEDARON INSERTADOS EXITOSAMENTE */
/* ==========================================
   4. INSERT PUESTOS
   ========================================================= */
INSERT INTO Puestos (NombrePuesto, NivelSalarial, SalarioMinimo, SalarioMaximo)
VALUES
('Gerente RRHH', 'Senior', 8000, 14000),
('Analista RRHH', 'Mid-Level', 3500, 7000),
('Desarrollador Junior', 'Junior', 3000, 5500),
('Desarrollador Senior', 'Senior', 7000, 13000),
('Administrador de Infraestructura', 'Mid-Level', 4500, 8500),
('Analista de Ventas', 'Mid-Level', 3500, 7500),
('Ejecutivo Comercial', 'Junior', 2800, 6000),
('Analista Financiero', 'Mid-Level', 4000, 8000),
('Contador Senior', 'Senior', 7000, 12000),
('Especialista Marketing Digital', 'Mid-Level', 3500, 7800);

DO $$ 
BEGIN 
    RAISE NOTICE 'Puestos insertados exitosamente.'; 
END $$; /* INFORMA SI POS PUESTOS QUEDARON INSERTADOS EXITOSAMENTE */
/* ==========================================
   5. INSERT 5 JEFES / RESPONSABLES DE ÁREA
   ========================================================= */
INSERT INTO Empleados (Identificacion, Nombre, Apellidos, FechaNacimiento, Genero, EstadoCivil, Email, Telefono, FechaContratacion, DepartamentoID, PuestoID, SalarioActual, JefeID, OficinaID, Activo)
SELECT 'EMP001','Laura','Gómez','1985-03-10','Femenino','Casado(a)','laura.gomez@talentcorp.com','300000001','2018-01-15', d.DepartamentoID, p.PuestoID, 12000, NULL, d.OficinaID, TRUE FROM Departamentos d JOIN Puestos p ON p.NombrePuesto = 'Gerente RRHH' WHERE d.NombreDepartamento = 'Recursos Humanos';

INSERT INTO Empleados (Identificacion, Nombre, Apellidos, FechaNacimiento, Genero, EstadoCivil, Email, Telefono, FechaContratacion, DepartamentoID, PuestoID, SalarioActual, JefeID, OficinaID, Activo)
SELECT 'EMP002','Carlos','Ruiz','1984-06-21','Masculino','Casado(a)','carlos.ruiz@talentcorp.com','300000002','2017-04-03', d.DepartamentoID, p.PuestoID, 12500, NULL, d.OficinaID, TRUE FROM Departamentos d JOIN Puestos p ON p.NombrePuesto = 'Desarrollador Senior' WHERE d.NombreDepartamento = 'Tecnología';

INSERT INTO Empleados (Identificacion, Nombre, Apellidos, FechaNacimiento, Genero, EstadoCivil, Email, Telefono, FechaContratacion, DepartamentoID, PuestoID, SalarioActual, JefeID, OficinaID, Activo)
SELECT 'EMP003','Mariana','López','1987-11-08','Femenino','Soltero(a)','mariana.lopez@talentcorp.com','300000003','2019-07-01', d.DepartamentoID, p.PuestoID, 11000, NULL, d.OficinaID, TRUE FROM Departamentos d JOIN Puestos p ON p.NombrePuesto = 'Analista de Ventas' WHERE d.NombreDepartamento = 'Ventas';

INSERT INTO Empleados (Identificacion, Nombre, Apellidos, FechaNacimiento, Genero, EstadoCivil, Email, Telefono, FechaContratacion, DepartamentoID, PuestoID, SalarioActual, JefeID, OficinaID, Activo)
SELECT 'EMP004','Andrés','Morales','1982-02-18','Masculino','Casado(a)','andres.morales@talentcorp.com','300000004','2016-09-12', d.DepartamentoID, p.PuestoID, 11500, NULL, d.OficinaID, TRUE FROM Departamentos d JOIN Puestos p ON p.NombrePuesto = 'Contador Senior' WHERE d.NombreDepartamento = 'Finanzas';

INSERT INTO Empleados (Identificacion, Nombre, Apellidos, FechaNacimiento, Genero, EstadoCivil, Email, Telefono, FechaContratacion, DepartamentoID, PuestoID, SalarioActual, JefeID, OficinaID, Activo)
SELECT 'EMP005','Sofía','Paredes','1988-05-27','Femenino','Soltero(a)','sofia.paredes@talentcorp.com','300000005','2020-03-20', d.DepartamentoID, p.PuestoID, 9800, NULL, d.OficinaID, TRUE FROM Departamentos d JOIN Puestos p ON p.NombrePuesto = 'Especialista Marketing Digital' WHERE d.NombreDepartamento = 'Marketing';


/* ==========================================
   6. INSERT 45 EMPLEADOS ADICIONALES
   ========================================================= */
WITH N AS (
       SELECT generate_series(1, 45) AS n
),
Base AS (
    SELECT
        n,
        CONCAT('EMP', RIGHT('000' || CAST(n + 5 AS VARCHAR(10)), 3)) AS Identificacion,
        CASE (mod(n , 10)) WHEN 1 THEN 'Juan' WHEN 2 THEN 'Ana' WHEN 3 THEN 'Pedro' WHEN 4 THEN 'Luisa' WHEN 5 THEN 'Miguel' WHEN 6 THEN 'Valentina' WHEN 7 THEN 'Diego' WHEN 8 THEN 'Camila' WHEN 9 THEN 'Jorge' ELSE 'Daniela' END AS Nombre,
        CASE (mod(n , 10)) WHEN 1 THEN 'Pérez' WHEN 2 THEN 'Martínez' WHEN 3 THEN 'Rodríguez' WHEN 4 THEN 'Fernández' WHEN 5 THEN 'Torres' WHEN 6 THEN 'Ramírez' WHEN 7 THEN 'Castro' WHEN 8 THEN 'Sánchez' WHEN 9 THEN 'Vargas' ELSE 'Mendoza' END AS Apellidos,
        (n * 200) * INTERVAL '1 DAY' + CAST('1988-01-01' AS DATE) AS FechaNacimiento,
        CASE WHEN mod(n , 2) = 0 THEN 'Femenino' ELSE 'Masculino' END AS Genero,
        CASE WHEN mod(n , 3) = 0 THEN 'Casado(a)' ELSE 'Soltero(a)' END AS EstadoCivil,
        CONCAT('empleado', n + 5, '@talentcorp.com') AS Email,
        CONCAT('310000', RIGHT('000' || CAST(n AS VARCHAR(10)), 3)) AS Telefono,
        (n * 30) * INTERVAL '1 DAY' + CAST('2020-01-01' AS DATE) AS FechaContratacion,
        CASE WHEN n BETWEEN 1  AND 8  THEN 'Recursos Humanos' WHEN n BETWEEN 9  AND 20 THEN 'Tecnología' WHEN n BETWEEN 21 AND 30 THEN 'Ventas' WHEN n BETWEEN 31 AND 38 THEN 'Finanzas' ELSE 'Marketing' END AS DepartamentoNombre
    FROM N
),
Jefes AS (
    SELECT d.NombreDepartamento, e.EmpleadoID AS JefeID FROM Empleados e JOIN Departamentos d ON e.DepartamentoID = d.DepartamentoID WHERE e.JefeID IS NULL
)
INSERT INTO Empleados (Identificacion, Nombre, Apellidos, FechaNacimiento, Genero, EstadoCivil, Email, Telefono, FechaContratacion, DepartamentoID, PuestoID, SalarioActual, JefeID, OficinaID, Activo)
SELECT
    b.Identificacion, b.Nombre, b.Apellidos, b.FechaNacimiento, b.Genero, b.EstadoCivil, b.Email, b.Telefono, b.FechaContratacion, d.DepartamentoID,
    CASE WHEN b.DepartamentoNombre = 'Recursos Humanos' THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Analista RRHH') WHEN b.DepartamentoNombre = 'Tecnología' AND mod(b.n , 2) = 0 THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Desarrollador Junior') WHEN b.DepartamentoNombre = 'Tecnología' AND mod(b.n , 2) = 1 THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Administrador de Infraestructura') WHEN b.DepartamentoNombre = 'Ventas' AND mod(b.n , 2) = 0 THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Ejecutivo Comercial') WHEN b.DepartamentoNombre = 'Ventas' AND mod(b.n , 2) = 1 THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Analista de Ventas') WHEN b.DepartamentoNombre = 'Finanzas' THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Analista Financiero') WHEN b.DepartamentoNombre = 'Marketing' THEN (SELECT PuestoID FROM Puestos WHERE NombrePuesto = 'Especialista Marketing Digital') END AS PuestoID,
    CASE WHEN b.DepartamentoNombre = 'Recursos Humanos' THEN 4200 + (b.n * 20) WHEN b.DepartamentoNombre = 'Tecnología' THEN 5000 + (b.n * 50) WHEN b.DepartamentoNombre = 'Ventas' THEN 3900 + (b.n * 30) WHEN b.DepartamentoNombre = 'Finanzas' THEN 4700 + (b.n * 35) WHEN b.DepartamentoNombre = 'Marketing' THEN 4100 + (b.n * 25) END AS SalarioActual,
    j.JefeID, d.OficinaID, TRUE 
FROM Base b JOIN Departamentos d ON d.NombreDepartamento = b.DepartamentoNombre JOIN Jefes j ON j.NombreDepartamento = b.DepartamentoNombre;

SELECT * FROM Empleados ORDER BY EmpleadoID;

/* =========================================================
   VALIDACIÓN: DEBEN EXISTIR 50 EMPLEADOS
   ========================================================= */
SELECT COUNT(*) AS TotalEmpleados FROM Empleados;

/* ==========================================
   7. 100 AUSENCIAS 2023-2024
   ========================================================= */
WITH N AS (
    SELECT generate_series(1, 100) AS n
),
Emps AS (
    SELECT EmpleadoID, ROW_NUMBER() OVER (ORDER BY EmpleadoID) AS rn FROM Empleados
)
INSERT INTO Ausencias (EmpleadoID, TipoAusencia, FechaInicio, FechaFin, Justificada, Comentarios, FechaRegistro)
SELECT
    e.EmpleadoID,
    CASE (mod(n.n , 4)) WHEN 1 THEN 'Vacaciones' WHEN 2 THEN 'Enfermedad' WHEN 3 THEN 'Permiso Personal' ELSE 'Licencia Médica' END AS TipoAusencia,
    (n.n * 5) * INTERVAL '1 DAY' + CAST('2023-01-01' AS DATE) AS FechaInicio,
    (n.n * 5 + mod(n.n , 6)) * INTERVAL '1 DAY' + CAST('2023-01-01' AS DATE) AS FechaFin,
    CASE WHEN mod(n.n , 5) = 0 THEN FALSE ELSE TRUE END AS Justificada,
    CONCAT('Registro de ausencia #', n.n) AS Comentarios,
    (n.n * 5) * INTERVAL '1 DAY' + CAST('2023-01-01' AS DATE) AS FechaRegistro
FROM N n JOIN Emps e ON e.rn = (MOD((n.n - 1) , (SELECT COUNT(*) FROM Empleados))) + 1;

SELECT * FROM Ausencias ORDER BY FechaInicio DESC;
/* ==========================================
   8. 80 EVALUACIONES 
   ========================================================= */
WITH N AS (
    SELECT generate_series(1, 80) AS n
),
Emps AS (
    SELECT EmpleadoID, DepartamentoID, ROW_NUMBER() OVER (ORDER BY EmpleadoID) AS rn FROM Empleados
),
Jefes AS (
    SELECT DepartamentoID, EmpleadoID AS EvaluadorID FROM Empleados WHERE JefeID IS NULL
)
INSERT INTO EvaluacionesDesempeno (EmpleadoEvaluadoID, FechaEvaluacion, Calificacion, EvaluadorID, Comentarios, FechaRegistro)
SELECT
    e.EmpleadoID AS EmpleadoEvaluadoID,
    (n.n * 12) * INTERVAL '1 DAY' + CAST('2023-01-15' AS DATE) AS FechaEvaluacion,
    CAST(ROUND(3.0 + ((mod(n.n , 20)) * 0.1), 1) AS DECIMAL(3,1)) AS Calificacion,
    j.EvaluadorID,
    CONCAT('Evaluación de desempeño #', n.n, '. Resultado satisfactorio con oportunidades de mejora.'),
    (n.n * 12) * INTERVAL '1 DAY' + CAST('2023-01-15' AS DATE) AS FechaRegistro
FROM N n JOIN Emps e ON e.rn = (MOD((n.n - 1) , (SELECT COUNT(*) FROM Empleados))) + 1 JOIN Jefes j ON j.DepartamentoID = e.DepartamentoID;

SELECT * FROM Ausencias ORDER BY FechaInicio DESC;
/* ==========================================
   9. CAPACITACIONES
   ========================================================= */
INSERT INTO Capacitaciones (NombreCapacitacion, Descripcion, Proveedor, Costo, FechaInicio, FechaFin)
VALUES
('Liderazgo', 'Habilidades de liderazgo y gestión de equipos', 'SkillCenter', 1500, '2023-02-10', '2023-02-12'),
('Excel Avanzado', 'Funciones avanzadas, Power Query y dashboards', 'DataAcademy', 800, '2023-03-05', '2023-03-06'),
('Power BI', 'Modelado de datos y visualización', 'BI Labs', 1200, '2023-04-15', '2023-04-17'),
('Python', 'Automatización y análisis de datos con Python', 'TechSchool', 1800, '2023-05-20', '2023-05-24'),
('Marketing Digital', 'Estrategia digital y campañas', 'GrowthHub', 1000, '2023-06-10', '2023-06-12'),
('SQL Server', 'Consultas T-SQL y optimización', 'DB Institute', 1600, '2023-07-05', '2023-07-08'),
('Comunicación Efectiva', 'Habilidades blandas corporativas', 'Talent Academy', 600, '2024-01-12', '2024-01-13'),
('Gestión del Tiempo', 'Productividad y priorización', 'SkillCenter', 500, '2024-02-20', '2024-02-20'),
('Finanzas para No Financieros', 'Conceptos base financieros', 'FinancePro', 900, '2024-03-14', '2024-03-15'),
('Analítica de RRHH', 'KPIs de talento y people analytics', 'HR Metrics', 1400, '2024-05-10', '2024-05-12');

SELECT * FROM Capacitaciones ORDER BY FechaInicio;
/* ==========================================
   10. 60 ASIGNACIONES DE CAPACITACIÓN (Corregido sys.objects)
   ========================================================= */
WITH N AS (
    SELECT generate_series(1, 60) AS n
),
Emps AS (
    SELECT EmpleadoID, ROW_NUMBER() OVER (ORDER BY EmpleadoID) AS rn FROM Empleados
),
Caps AS (
    SELECT CapacitacionID, ROW_NUMBER() OVER (ORDER BY CapacitacionID) AS rn FROM Capacitaciones
),
Base AS (
    SELECT
        n.n, e.EmpleadoID, c.CapacitacionID,
        ROW_NUMBER() OVER (PARTITION BY e.EmpleadoID, c.CapacitacionID ORDER BY n.n) AS rep
    FROM N n
    JOIN Emps e ON e.rn = (MOD((n.n - 1) , (SELECT COUNT(*) FROM Empleados))) + 1
    JOIN Caps c ON c.rn = (MOD((n.n - 1) , (SELECT COUNT(*) FROM Capacitaciones))) + 1
)
INSERT INTO EmpleadosCapacitaciones (EmpleadoID, CapacitacionID, CalificacionObtenida, FechaCompletado, Estado, Comentarios)
SELECT
    EmpleadoID, CapacitacionID,
    CASE WHEN mod(n , 4) = 0 THEN NULL ELSE CAST(60 + (mod(n , 41)) AS DECIMAL(5,2)) END,
    CASE WHEN mod(n , 4) = 0 THEN NULL ELSE (n * 10) * INTERVAL '1 DAY' + CAST('2023-02-15' AS DATE) END,
    CASE WHEN mod(n , 4) = 0 THEN 'En Curso' ELSE 'Completada' END,
    CONCAT('Seguimiento capacitación #', n)
FROM Base WHERE rep = 1;

DO $$ 
BEGIN 
    RAISE NOTICE 'Asignaciones de capacitación insertadas exitosamente.'; 
END $$;
/* ==========================================
   11. VALIDACIONES FINALES
   ========================================================= */
SELECT 'Oficinas' AS Tabla, COUNT(*) AS Total FROM Oficinas UNION ALL
SELECT 'Departamentos', COUNT(*) FROM Departamentos UNION ALL
SELECT 'Puestos', COUNT(*) FROM Puestos UNION ALL
SELECT 'Empleados', COUNT(*) FROM Empleados UNION ALL
SELECT 'Ausencias', COUNT(*) FROM Ausencias UNION ALL
SELECT 'Evaluaciones', COUNT(*) FROM EvaluacionesDesempeno UNION ALL
SELECT 'Capacitaciones', COUNT(*) FROM Capacitaciones UNION ALL
SELECT 'Empleados_Capacitaciones', COUNT(*) FROM EmpleadosCapacitaciones;