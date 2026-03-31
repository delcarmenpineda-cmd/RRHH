/* =========================================================
   05_KPI_EXTRAS_RRHH.sql
   ========================================================= */

-- KPI 1: Desempeño Promedio por Departamento
SELECT 
    d.NombreDepartamento,
    ROUND(AVG(fe.Calificacion), 2) AS Desempeño_Promedio,
    COUNT(fe.FactEvaluacionKey) AS Total_Evaluaciones
FROM FactEvaluaciones fe
JOIN DimDepartamento d ON fe.DepartamentoKey = d.DepartamentoKey
GROUP BY d.NombreDepartamento
ORDER BY Desempeño_Promedio DESC;


-- KPI 2: ROI de Capacitación (Inversión vs Nota)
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


-- KPI 3: Análisis Estacional de Ausentismo
SELECT 
    fe.Anio,
    fe.NombreMes,
    SUM(fa.DiasAusencia) AS Total_Dias_Perdidos
FROM FactAusencias fa
JOIN DimFecha fe ON fa.FechaKey = fe.FechaKey
GROUP BY fe.Anio, fe.Mes, fe.NombreMes
ORDER BY fe.Anio, fe.Mes;


-- KPI 4: Impacto Financiero del Ausentismo (Costo de Oportunidad)
SELECT 
    d.NombreDepartamento,
    SUM(fa.DiasAusencia) AS Total_Dias_Ausentes,
    SUM(fa.DiasAusencia * 50) AS Costo_Estimado_Perdida_USD
FROM FactAusencias fa
JOIN DimDepartamento d ON fa.DepartamentoKey = d.DepartamentoKey
GROUP BY d.NombreDepartamento
ORDER BY Costo_Estimado_Perdida_USD DESC;


-- KPI 5: Calificación por Puesto (Detección de Brechas)
SELECT 
    p.NombrePuesto,
    p.NivelSalarial,
    ROUND(AVG(fe.Calificacion), 2) AS Calificacion_Promedio,
    COUNT(fe.FactEvaluacionKey) AS Cantidad_Evaluados
FROM FactEvaluaciones fe
JOIN DimPuesto p ON fe.PuestoKey = p.PuestoKey
GROUP BY p.NombrePuesto, p.NivelSalarial
ORDER BY Calificacion_Promedio ASC;