/* =========================================================
   05_KPI_RRHH.sql - INDICADORES ESTRATÉGICOS
   ========================================================= */

-- KPI 1: Tasa de Desempeño Promedio por Departamento
-- (Ayuda a decidir qué departamentos necesitan bonos o coaching)
SELECT 
    d.NombreDepartamento,
    ROUND(AVG(f.Calificacion), 2) AS Desempeño_Promedio,
    COUNT(f.FactEvaluacionKey) AS Total_Evaluaciones
FROM FactEvaluaciones f
JOIN DimDepartamento d ON f.DepartamentoKey = d.DepartamentoKey
GROUP BY d.NombreDepartamento
ORDER BY Desempeño_Promedio DESC;

-- KPI 2: Ranking de Capacitaciones más Efectivas
-- (Relaciona la inversión con el resultado de los empleados)
SELECT 
    c.NombreCapacitacion,
    COUNT(f.EmpleadoKey) AS Empleados_Certificados,
    ROUND(AVG(f.CalificacionObtenida), 2) AS Nota_Promedio,
    SUM(f.CostoCapacitacion) AS Inversion_Total
FROM FactCapacitaciones f
JOIN DimCapacitacion c ON f.CapacitacionKey = c.CapacitacionKey
WHERE f.Estado = 'Completada'
GROUP BY c.NombreCapacitacion
ORDER BY Nota_Promedio DESC;

-- KPI 3: Análisis de Ausentismo Crítico
-- (Detecta qué meses del año hay más bajas para planificar personal)
SELECT 
    fe.Anio,
    fe.NombreMes,
    SUM(fa.DiasAusencia) AS Total_Dias_Perdidos
FROM FactAusencias fa
JOIN DimFecha fe ON fa.FechaKey = fe.FechaKey
GROUP BY fe.Anio, fe.Mes, fe.NombreMes
ORDER BY fe.Anio, fe.Mes;