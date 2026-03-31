/* =========================================================
   03_DW_RRHH.sql
   Data Warehouse RRHH_DW - PostgreSQL
   Modelo estrella
   ========================================================= */

/* =========================================================
                          DIMENSIONES
   ========================================================= */

CREATE TABLE DimFecha (
    FechaKey            INT PRIMARY KEY,       -- yyyymmdd
    FechaCompleta       DATE NOT NULL,
    Anio                INT NOT NULL,
    Semestre            INT NOT NULL,
    Trimestre           INT NOT NULL,
    Mes                 INT NOT NULL,
    NombreMes           VARCHAR(20) NOT NULL,
    Dia                 INT NOT NULL,
    NombreDiaSemana     VARCHAR(20) NOT NULL
);
SELECT 'Tabla DimFecha creada exitosamente.' AS Mensaje;

CREATE TABLE DimOficina (
    OficinaKey          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    OficinaID_OLTP      INT NOT NULL,
    CodigoOficina       VARCHAR(20) NOT NULL,
    Ciudad              VARCHAR(100) NOT NULL,
    Pais                VARCHAR(100) NOT NULL,
    Region              VARCHAR(100) NOT NULL,
    CodigoPostal        VARCHAR(20) NULL
);
SELECT 'Tabla DimOficina creada exitosamente.' AS Mensaje;
SELECT * FROM DimOficina; /* REVISIÓN DADO QUE ME INDICA QUE NO CREE LA TABLA OFICINA */

CREATE TABLE DimDepartamento (
    DepartamentoKey         INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    DepartamentoID_OLTP     INT NOT NULL,
    NombreDepartamento      VARCHAR(100) NOT NULL,
    Descripcion             VARCHAR(250) NULL
);
SELECT 'Tabla DimDepartamento creada exitosamente.' AS Mensaje;

CREATE TABLE DimPuesto (
    PuestoKey            INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    PuestoID_OLTP        INT NOT NULL,
    NombrePuesto         VARCHAR(120) NOT NULL,
    NivelSalarial        VARCHAR(20) NOT NULL,
    SalarioMinimo        DECIMAL(12,2) NOT NULL,
    SalarioMaximo        DECIMAL(12,2) NOT NULL
);
SELECT 'Tabla DimPuesto creada exitosamente.' AS Mensaje;

CREATE TABLE DimEmpleado (
    EmpleadoKey              INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    EmpleadoID_OLTP          INT NOT NULL,
    Identificacion           VARCHAR(30) NOT NULL,
    NombreCompleto           VARCHAR(220) NOT NULL,
    Genero                   VARCHAR(20) NOT NULL,
    EstadoCivil              VARCHAR(30) NOT NULL,
    Edad                     INT NOT NULL,
    FechaContratacion        DATE NOT NULL,
    AntiguedadAnios          INT NOT NULL,
    Activo                   BOOLEAN NOT NULL,
    DepartamentoID_OLTP      INT NOT NULL,
    PuestoID_OLTP            INT NOT NULL,
    OficinaID_OLTP           INT NOT NULL,
    JefeID_OLTP              INT NULL
);
SELECT 'Tabla DimEmpleado creada exitosamente.' AS Mensaje;

CREATE TABLE DimTipoAusencia (
    TipoAusenciaKey      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    TipoAusencia         VARCHAR(30) NOT NULL UNIQUE
);
SELECT 'Tabla DimTipoAusencia creada exitosamente.' AS Mensaje;

CREATE TABLE DimCapacitacion (
    CapacitacionKey          INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    CapacitacionID_OLTP      INT NOT NULL,
    NombreCapacitacion       VARCHAR(150) NOT NULL,
    Proveedor                VARCHAR(150) NOT NULL,
    Costo                    DECIMAL(12,2) NOT NULL,
    DuracionDias             INT NOT NULL
);
SELECT 'Tabla DimCapacitacion creada exitosamente.' AS Mensaje;

/* =========================================================
                      TABLA HECHOS
   ========================================================= */

CREATE TABLE FactAusencias (
    FactAusenciaKey      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    FechaKey             INT NOT NULL,
    EmpleadoKey          INT NOT NULL,
    OficinaKey           INT NOT NULL,
    DepartamentoKey      INT NOT NULL,
    TipoAusenciaKey      INT NOT NULL,
    CantidadAusencias    INT NOT NULL,
    DiasAusencia         INT NOT NULL,
    JustificadaFlag      BOOLEAN NOT NULL,
    CONSTRAINT FK_FactAusencias_Fecha FOREIGN KEY (FechaKey) REFERENCES DimFecha(FechaKey),
    CONSTRAINT FK_FactAusencias_Empleado FOREIGN KEY (EmpleadoKey) REFERENCES DimEmpleado(EmpleadoKey),
    CONSTRAINT FK_FactAusencias_Oficina FOREIGN KEY (OficinaKey) REFERENCES DimOficina(OficinaKey),
    CONSTRAINT FK_FactAusencias_Departamento FOREIGN KEY (DepartamentoKey) REFERENCES DimDepartamento(DepartamentoKey),
    CONSTRAINT FK_FactAusencias_Tipo FOREIGN KEY (TipoAusenciaKey) REFERENCES DimTipoAusencia(TipoAusenciaKey)
);
SELECT 'Tabla FactAusencias creada exitosamente.' AS Mensaje;
SELECT * FROM FactAusencias;

CREATE TABLE FactEvaluaciones (
    FactEvaluacionKey        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    FechaKey                 INT NOT NULL,
    EmpleadoKey              INT NOT NULL,
    EvaluadorEmpleadoKey     INT NOT NULL,
    OficinaKey               INT NOT NULL,
    DepartamentoKey          INT NOT NULL,
    PuestoKey                INT NOT NULL,
    Calificacion             DECIMAL(3,1) NOT NULL,
    CantidadEvaluaciones     INT NOT NULL,
    CONSTRAINT FK_FactEvaluaciones_Fecha FOREIGN KEY (FechaKey) REFERENCES DimFecha(FechaKey),
    CONSTRAINT FK_FactEvaluaciones_Empleado FOREIGN KEY (EmpleadoKey) REFERENCES DimEmpleado(EmpleadoKey),
    CONSTRAINT FK_FactEvaluaciones_Evaluador FOREIGN KEY (EvaluadorEmpleadoKey) REFERENCES DimEmpleado(EmpleadoKey),
    CONSTRAINT FK_FactEvaluaciones_Oficina FOREIGN KEY (OficinaKey) REFERENCES DimOficina(OficinaKey),
    CONSTRAINT FK_FactEvaluaciones_Departamento FOREIGN KEY (DepartamentoKey) REFERENCES DimDepartamento(DepartamentoKey),
    CONSTRAINT FK_FactEvaluaciones_Puesto FOREIGN KEY (PuestoKey) REFERENCES DimPuesto(PuestoKey)
);