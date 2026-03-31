/* =========================================================
   06_AUDITORIA_CALIDAD.sql
   Detectar registros incoherentes en el Data Warehouse
   ========================================================= */

-- 1. Buscar empleados con calificaciones "imposibles" (fuera de rango)
SELECT NombreCompleto, CalificacionObtenida 
FROM FactCapacitaciones f
JOIN DimEmpleado e ON f.EmpleadoKey = e.EmpleadoKey
WHERE CalificacionObtenida > 100 OR CalificacionObtenida < 0;

-- 2. Buscar ausencias negativas o exageradas (más de 30 días seguidos)
SELECT e.NombreCompleto, fa.DiasAusencia
FROM FactAusencias fa
JOIN DimEmpleado e ON fa.EmpleadoKey = e.EmpleadoKey
WHERE fa.DiasAusencia > 30 OR fa.DiasAusencia <= 0;