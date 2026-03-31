
/* =========================================================
   LIMPIEZA DE CARGA
   ========================================================= */
-- En PostgreSQL agrupamos todo en un solo TRUNCATE con CASCADE para evitar conflictos con las llaves foráneas
TRUNCATE TABLE 
    FactCapacitaciones, FactEvaluaciones, FactAusencias,
    DimCapacitacion, DimTipoAusencia, DimEmpleado,
    DimPuesto, DimDepartamento, DimOficina, DimFecha 
RESTART IDENTITY CASCADE;

/* =========================================================
                        DIMFECHA
   ========================================================= */
-- PostgreSQL tiene "generate_series", lo que evita hacer cálculos recursivos complejos
INSERT INTO DimFecha (FechaKey, FechaCompleta, Anio, Semestre, Trimestre, Mes, NombreMes, Dia, NombreDiaSemana)
SELECT
    to_char(fecha, 'YYYYMMDD')::INT AS FechaKey,
    fecha::DATE AS FechaCompleta,
    EXTRACT(YEAR FROM fecha)::INT AS Anio,
    CASE WHEN EXTRACT(MONTH FROM fecha) BETWEEN 1 AND 6 THEN 1 ELSE 2 END AS Semestre,
    EXTRACT(QUARTER FROM fecha)::INT AS Trimestre,
    EXTRACT(MONTH FROM fecha)::INT AS Mes,
    TRIM(to_char(fecha, 'Month')) AS NombreMes,
    EXTRACT(DAY FROM fecha)::INT AS Dia,
    TRIM(to_char(fecha, 'Day')) AS NombreDiaSemana
FROM generate_series('2023-01-01'::DATE, '2025-12-31'::DATE, '1 day'::INTERVAL) AS fecha;

SELECT * FROM DimFecha;

/* =========================================================
                      DIMENSIONES
   ========================================================= */
INSERT INTO DimOficina (OficinaID_OLTP, CodigoOficina, Ciudad, Pais, Region, CodigoPostal)
SELECT OficinaID, CodigoOficina, Ciudad, Pais, Region, CodigoPostal
FROM Oficinas;

INSERT INTO DimDepartamento (DepartamentoID_OLTP, NombreDepartamento, Descripcion)
SELECT DepartamentoID, NombreDepartamento, Descripcion
FROM Departamentos;

INSERT INTO DimPuesto (PuestoID_OLTP, NombrePuesto, NivelSalarial, SalarioMinimo, SalarioMaximo)
SELECT PuestoID, NombrePuesto, NivelSalarial, SalarioMinimo, SalarioMaximo
FROM Puestos;

INSERT INTO DimEmpleado
(EmpleadoID_OLTP, Identificacion, NombreCompleto, Genero, EstadoCivil, Edad, FechaContratacion,
 AntiguedadAnios, Activo, DepartamentoID_OLTP, PuestoID_OLTP, OficinaID_OLTP, JefeID_OLTP)
SELECT
    e.EmpleadoID,
    e.Identificacion,
    CONCAT(e.Nombre, ' ', e.Apellidos) AS NombreCompleto,
    e.Genero,
    e.EstadoCivil,
    -- PostgreSQL calcula la edad exacta automáticamente con "age()"
    EXTRACT(YEAR FROM age(CURRENT_DATE, e.FechaNacimiento))::INT AS Edad,
    e.FechaContratacion,
    EXTRACT(YEAR FROM age(CURRENT_DATE, e.FechaContratacion))::INT AS AntiguedadAnios,
    e.Activo,
    e.DepartamentoID,
    e.PuestoID,
    e.OficinaID,
    e.JefeID
FROM Empleados e;

SELECT * FROM DimOficina;

INSERT INTO DimTipoAusencia (TipoAusencia)
SELECT DISTINCT TipoAusencia
FROM Ausencias;

SELECT * FROM DimTipoAusencia;

INSERT INTO DimCapacitacion
(CapacitacionID_OLTP, NombreCapacitacion, Proveedor, Costo, DuracionDias)
SELECT
    CapacitacionID,
    NombreCapacitacion,
    Proveedor,
    Costo,
    DuracionDias
FROM Capacitaciones;

SELECT * FROM DimCapacitacion;

/* =========================================================
                      FACT AUSENCIAS
   ========================================================= */
INSERT INTO FactAusencias
(FechaKey, EmpleadoKey, OficinaKey, DepartamentoKey, TipoAusenciaKey,
 CantidadAusencias, DiasAusencia, JustificadaFlag)
SELECT
    to_char(a.FechaInicio, 'YYYYMMDD')::INT AS FechaKey,
    de.EmpleadoKey,
    dof.OficinaKey,
    dd.DepartamentoKey,
    dta.TipoAusenciaKey,
    1 AS CantidadAusencias,
    a.DiasTotales,
    a.Justificada
FROM Ausencias a
JOIN Empleados e ON a.EmpleadoID = e.EmpleadoID
JOIN DimEmpleado de ON de.EmpleadoID_OLTP = e.EmpleadoID
JOIN DimOficina dof ON dof.OficinaID_OLTP = e.OficinaID
JOIN DimDepartamento dd ON dd.DepartamentoID_OLTP = e.DepartamentoID
JOIN DimTipoAusencia dta ON dta.TipoAusencia = a.TipoAusencia;

SELECT * FROM FactAusencias;

/* =========================================================
                     FACT EVALUACIONES
   ========================================================= */
INSERT INTO FactEvaluaciones
(FechaKey, EmpleadoKey, EvaluadorEmpleadoKey, OficinaKey, DepartamentoKey, PuestoKey, Calificacion, CantidadEvaluaciones)
SELECT
    to_char(ev.FechaEvaluacion, 'YYYYMMDD')::INT AS FechaKey,
    de.EmpleadoKey,
    dev.EmpleadoKey AS EvaluadorEmpleadoKey,
    dof.OficinaKey,
    dd.DepartamentoKey,
    dp.PuestoKey,
    ev.Calificacion,
    1
FROM EvaluacionesDesempeno ev
JOIN Empleados e ON ev.EmpleadoEvaluadoID = e.EmpleadoID
JOIN DimEmpleado de ON de.EmpleadoID_OLTP = e.EmpleadoID
JOIN DimEmpleado dev ON dev.EmpleadoID_OLTP = ev.EvaluadorID
JOIN DimOficina dof ON dof.OficinaID_OLTP = e.OficinaID
JOIN DimDepartamento dd ON dd.DepartamentoID_OLTP = e.DepartamentoID
JOIN DimPuesto dp ON dp.PuestoID_OLTP = e.PuestoID;

SELECT * FROM FactEvaluaciones;

/* =========================================================
                    FACT CAPACITACIONES
   ========================================================= */
INSERT INTO FactCapacitaciones
(FechaKey, EmpleadoKey, CapacitacionKey, OficinaKey, DepartamentoKey, PuestoKey,
 Estado, CalificacionObtenida, CantidadAsignaciones, CostoCapacitacion)
SELECT
    -- ISNULL en SQL Server es COALESCE en PostgreSQL
    to_char(COALESCE(ec.FechaCompletado, c.FechaInicio), 'YYYYMMDD')::INT AS FechaKey,
    de.EmpleadoKey,
    dc.CapacitacionKey,
    dof.OficinaKey,
    dd.DepartamentoKey,
    dp.PuestoKey,
    ec.Estado,
    ec.CalificacionObtenida,
    1,
    c.Costo
FROM EmpleadosCapacitaciones ec
JOIN Empleados e ON ec.EmpleadoID = e.EmpleadoID
JOIN Capacitaciones c ON ec.CapacitacionID = c.CapacitacionID
JOIN DimEmpleado de ON de.EmpleadoID_OLTP = e.EmpleadoID
JOIN DimCapacitacion dc ON dc.CapacitacionID_OLTP = c.CapacitacionID
JOIN DimOficina dof ON dof.OficinaID_OLTP = e.OficinaID
JOIN DimDepartamento dd ON dd.DepartamentoID_OLTP = e.DepartamentoID
JOIN DimPuesto dp ON dp.PuestoID_OLTP = e.PuestoID;

SELECT * FROM FactCapacitaciones;