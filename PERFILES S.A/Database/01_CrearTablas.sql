USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'PerfilesSA')
BEGIN
    CREATE DATABASE PerfilesSA;
    PRINT 'Base de datos PerfilesSA creada exitosamente';
END
ELSE
BEGIN
    PRINT 'Base de datos PerfilesSA ya existe';
END
GO

USE PerfilesSA;
GO

-- =============================================
-- Tabla: Departamentos
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Departamentos]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Departamentos] (
        [DepartamentoID] INT IDENTITY(1,1) NOT NULL,
        [Nombre] NVARCHAR(100) NOT NULL,
        [Descripcion] NVARCHAR(500) NULL,
        [Estado] BIT NOT NULL DEFAULT 1,
        [FechaCreacion] DATETIME NOT NULL DEFAULT GETDATE(),
        [FechaModificacion] DATETIME NULL,

        CONSTRAINT [PK_Departamentos] PRIMARY KEY CLUSTERED ([DepartamentoID] ASC),
        CONSTRAINT [UK_Departamentos_Nombre] UNIQUE NONCLUSTERED ([Nombre] ASC)
    );

    -- Índice en Estado para filtrado rápido
    CREATE NONCLUSTERED INDEX [IX_Departamentos_Estado]
        ON [dbo].[Departamentos]([Estado] ASC);

    PRINT 'Tabla Departamentos creada exitosamente';
END
ELSE
BEGIN
    PRINT 'Tabla Departamentos ya existe';
END
GO

-- =============================================
-- Tabla: Empleados
-- =============================================
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[Empleados]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[Empleados] (
        [EmpleadoID] INT IDENTITY(1,1) NOT NULL,
        [Nombres] NVARCHAR(200) NOT NULL,
        [DPI] NVARCHAR(13) NOT NULL,
        [FechaNacimiento] DATE NOT NULL,
        [Sexo] CHAR(1) NOT NULL,
        [FechaIngreso] DATE NOT NULL,
        [Direccion] NVARCHAR(500) NULL,
        [NIT] NVARCHAR(12) NULL,
        [DepartamentoID] INT NOT NULL,
        [Estado] BIT NOT NULL DEFAULT 1,
        [FechaCreacion] DATETIME NOT NULL DEFAULT GETDATE(),
        [FechaModificacion] DATETIME NULL,

        CONSTRAINT [PK_Empleados] PRIMARY KEY CLUSTERED ([EmpleadoID] ASC),
        CONSTRAINT [UK_Empleados_DPI] UNIQUE NONCLUSTERED ([DPI] ASC),
        CONSTRAINT [FK_Empleados_Departamentos] FOREIGN KEY ([DepartamentoID])
            REFERENCES [dbo].[Departamentos]([DepartamentoID]),
        CONSTRAINT [CK_Empleados_Sexo] CHECK ([Sexo] IN ('M','F')),
        CONSTRAINT [CK_Empleados_FechaNacimiento] CHECK ([FechaNacimiento] < GETDATE()),
        CONSTRAINT [CK_Empleados_FechaIngreso] CHECK ([FechaIngreso] >= [FechaNacimiento])
    );

    -- Índice en DepartamentoID para JOINs
    CREATE NONCLUSTERED INDEX [IX_Empleados_DepartamentoID]
        ON [dbo].[Empleados]([DepartamentoID] ASC);

    -- Índice en Estado para filtrado
    CREATE NONCLUSTERED INDEX [IX_Empleados_Estado]
        ON [dbo].[Empleados]([Estado] ASC);

    -- Índice en FechaIngreso para reportes con filtros de fecha
    CREATE NONCLUSTERED INDEX [IX_Empleados_FechaIngreso]
        ON [dbo].[Empleados]([FechaIngreso] ASC);

    -- Índice en DPI para búsquedas rápidas
    CREATE NONCLUSTERED INDEX [IX_Empleados_DPI]
        ON [dbo].[Empleados]([DPI] ASC);

    PRINT 'Tabla Empleados creada exitosamente';
END
ELSE
BEGIN
    PRINT 'Tabla Empleados ya existe';
END
GO

PRINT '';
PRINT '==============================================';
PRINT 'Creación de tablas completada exitosamente';
PRINT 'Total de tablas: 2 (Departamentos, Empleados)';
PRINT '==============================================';
GO
