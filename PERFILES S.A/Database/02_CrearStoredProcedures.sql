USE PerfilesSA;
GO


-- =============================================
-- SP 1: sp_Departamentos_Insertar
-- Descripción: Inserta un nuevo departamento
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Departamentos_Insertar]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Departamentos_Insertar];
GO

CREATE PROCEDURE [dbo].[sp_Departamentos_Insertar]
    @Nombre NVARCHAR(100),
    @Descripcion NVARCHAR(500),
    @DepartamentoID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        INSERT INTO [dbo].[Departamentos] ([Nombre], [Descripcion], [Estado])
        VALUES (@Nombre, @Descripcion, 1);

        SET @DepartamentoID = SCOPE_IDENTITY();

        SELECT @DepartamentoID AS DepartamentoID;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

PRINT 'SP sp_Departamentos_Insertar creado exitosamente';
GO

-- =============================================
-- SP 2: sp_Departamentos_Actualizar
-- Descripción: Actualiza un departamento existente
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Departamentos_Actualizar]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Departamentos_Actualizar];
GO

CREATE PROCEDURE [dbo].[sp_Departamentos_Actualizar]
    @DepartamentoID INT,
    @Nombre NVARCHAR(100),
    @Descripcion NVARCHAR(500)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        UPDATE [dbo].[Departamentos]
        SET [Nombre] = @Nombre,
            [Descripcion] = @Descripcion,
            [FechaModificacion] = GETDATE()
        WHERE [DepartamentoID] = @DepartamentoID;

        IF @@ROWCOUNT = 0
        BEGIN
            RAISERROR('El departamento no existe', 16, 1);
        END
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

PRINT 'SP sp_Departamentos_Actualizar creado exitosamente';
GO

-- =============================================
-- SP 3: sp_Departamentos_CambiarEstado
-- Descripción: Activa/Desactiva departamento con cascada a empleados
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Departamentos_CambiarEstado]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Departamentos_CambiarEstado];
GO

CREATE PROCEDURE [dbo].[sp_Departamentos_CambiarEstado]
    @DepartamentoID INT,
    @Estado BIT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        BEGIN TRANSACTION;

        -- Actualizar estado del departamento
        UPDATE [dbo].[Departamentos]
        SET [Estado] = @Estado,
            [FechaModificacion] = GETDATE()
        WHERE [DepartamentoID] = @DepartamentoID;

        IF @@ROWCOUNT = 0
        BEGIN
            RAISERROR('El departamento no existe', 16, 1);
        END

        -- Si se desactiva el departamento, desactivar empleados (CASCADA)
        IF @Estado = 0
        BEGIN
            UPDATE [dbo].[Empleados]
            SET [Estado] = 0,
                [FechaModificacion] = GETDATE()
            WHERE [DepartamentoID] = @DepartamentoID
              AND [Estado] = 1;

            PRINT 'Empleados del departamento desactivados: ' + CAST(@@ROWCOUNT AS VARCHAR);
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

PRINT 'SP sp_Departamentos_CambiarEstado creado exitosamente';
GO

-- =============================================
-- SP 4: sp_Departamentos_ObtenerPorID
-- Descripción: Obtiene un departamento por su ID
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Departamentos_ObtenerPorID]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Departamentos_ObtenerPorID];
GO

CREATE PROCEDURE [dbo].[sp_Departamentos_ObtenerPorID]
    @DepartamentoID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        [DepartamentoID],
        [Nombre],
        [Descripcion],
        [Estado],
        [FechaCreacion],
        [FechaModificacion]
    FROM [dbo].[Departamentos]
    WHERE [DepartamentoID] = @DepartamentoID;
END
GO

PRINT 'SP sp_Departamentos_ObtenerPorID creado exitosamente';
GO

-- =============================================
-- SP 5: sp_Departamentos_Listar
-- Descripción: Lista todos los departamentos con contador de empleados
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Departamentos_Listar]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Departamentos_Listar];
GO

CREATE PROCEDURE [dbo].[sp_Departamentos_Listar]
    @IncluirInactivos BIT = 0
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        d.[DepartamentoID],
        d.[Nombre],
        d.[Descripcion],
        d.[Estado],
        d.[FechaCreacion],
        d.[FechaModificacion],
        (SELECT COUNT(*) FROM [dbo].[Empleados] WHERE [DepartamentoID] = d.[DepartamentoID]) AS CantidadEmpleados
    FROM [dbo].[Departamentos] d
    WHERE (@IncluirInactivos = 1 OR d.[Estado] = 1)
    ORDER BY d.[DepartamentoID] ASC;
END
GO

PRINT 'SP sp_Departamentos_Listar creado exitosamente';
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: EMPLEADOS (5)
-- =============================================

-- =============================================
-- SP 6: sp_Empleados_Insertar
-- Descripción: Inserta un nuevo empleado
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Empleados_Insertar]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Empleados_Insertar];
GO

CREATE PROCEDURE [dbo].[sp_Empleados_Insertar]
    @Nombres NVARCHAR(200),
    @DPI NVARCHAR(13),
    @FechaNacimiento DATE,
    @Sexo CHAR(1),
    @FechaIngreso DATE,
    @Direccion NVARCHAR(500),
    @NIT NVARCHAR(12),
    @DepartamentoID INT,
    @EmpleadoID INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- Validar que el departamento existe y está activo
        IF NOT EXISTS (SELECT 1 FROM [dbo].[Departamentos]
                      WHERE [DepartamentoID] = @DepartamentoID AND [Estado] = 1)
        BEGIN
            RAISERROR('El departamento no existe o está inactivo', 16, 1);
            RETURN;
        END

        INSERT INTO [dbo].[Empleados] (
            [Nombres], [DPI], [FechaNacimiento], [Sexo], [FechaIngreso],
            [Direccion], [NIT], [DepartamentoID], [Estado]
        )
        VALUES (
            @Nombres, @DPI, @FechaNacimiento, @Sexo, @FechaIngreso,
            @Direccion, @NIT, @DepartamentoID, 1
        );

        SET @EmpleadoID = SCOPE_IDENTITY();

        SELECT @EmpleadoID AS EmpleadoID;
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

PRINT 'SP sp_Empleados_Insertar creado exitosamente';
GO

-- =============================================
-- SP 7: sp_Empleados_Actualizar
-- Descripción: Actualiza un empleado existente
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Empleados_Actualizar]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Empleados_Actualizar];
GO

CREATE PROCEDURE [dbo].[sp_Empleados_Actualizar]
    @EmpleadoID INT,
    @Nombres NVARCHAR(200),
    @DPI NVARCHAR(13),
    @FechaNacimiento DATE,
    @Sexo CHAR(1),
    @FechaIngreso DATE,
    @Direccion NVARCHAR(500),
    @NIT NVARCHAR(12),
    @DepartamentoID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- Validar que el departamento existe y está activo
        IF NOT EXISTS (SELECT 1 FROM [dbo].[Departamentos]
                      WHERE [DepartamentoID] = @DepartamentoID AND [Estado] = 1)
        BEGIN
            RAISERROR('El departamento no existe o está inactivo', 16, 1);
            RETURN;
        END

        UPDATE [dbo].[Empleados]
        SET [Nombres] = @Nombres,
            [DPI] = @DPI,
            [FechaNacimiento] = @FechaNacimiento,
            [Sexo] = @Sexo,
            [FechaIngreso] = @FechaIngreso,
            [Direccion] = @Direccion,
            [NIT] = @NIT,
            [DepartamentoID] = @DepartamentoID,
            [FechaModificacion] = GETDATE()
        WHERE [EmpleadoID] = @EmpleadoID;

        IF @@ROWCOUNT = 0
        BEGIN
            RAISERROR('El empleado no existe', 16, 1);
        END
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

PRINT 'SP sp_Empleados_Actualizar creado exitosamente';
GO

-- =============================================
-- SP 8: sp_Empleados_CambiarEstado
-- Descripción: Activa/Desactiva un empleado
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Empleados_CambiarEstado]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Empleados_CambiarEstado];
GO

CREATE PROCEDURE [dbo].[sp_Empleados_CambiarEstado]
    @EmpleadoID INT,
    @Estado BIT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        UPDATE [dbo].[Empleados]
        SET [Estado] = @Estado,
            [FechaModificacion] = GETDATE()
        WHERE [EmpleadoID] = @EmpleadoID;

        IF @@ROWCOUNT = 0
        BEGIN
            RAISERROR('El empleado no existe', 16, 1);
        END
    END TRY
    BEGIN CATCH
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR(@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END
GO

PRINT 'SP sp_Empleados_CambiarEstado creado exitosamente';
GO

-- =============================================
-- SP 9: sp_Empleados_ObtenerPorID
-- Descripción: Obtiene un empleado por su ID con nombre de departamento
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Empleados_ObtenerPorID]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Empleados_ObtenerPorID];
GO

CREATE PROCEDURE [dbo].[sp_Empleados_ObtenerPorID]
    @EmpleadoID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        e.[EmpleadoID],
        e.[Nombres],
        e.[DPI],
        e.[FechaNacimiento],
        e.[Sexo],
        e.[FechaIngreso],
        e.[Direccion],
        e.[NIT],
        e.[DepartamentoID],
        e.[Estado],
        e.[FechaCreacion],
        e.[FechaModificacion],
        d.[Nombre] AS DepartamentoNombre
    FROM [dbo].[Empleados] e
    INNER JOIN [dbo].[Departamentos] d ON e.[DepartamentoID] = d.[DepartamentoID]
    WHERE e.[EmpleadoID] = @EmpleadoID;
END
GO

PRINT 'SP sp_Empleados_ObtenerPorID creado exitosamente';
GO

-- =============================================
-- SP 10: sp_Empleados_Listar
-- Descripción: Lista empleados con filtros, calculando edad y días laborando
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Empleados_Listar]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Empleados_Listar];
GO

CREATE PROCEDURE [dbo].[sp_Empleados_Listar]
    @DepartamentoID INT = NULL,
    @Estado BIT = NULL,
    @FechaIngresoDesde DATE = NULL,
    @FechaIngresoHasta DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        e.[EmpleadoID],
        e.[Nombres],
        e.[DPI],
        e.[FechaNacimiento],
        -- Calcular edad exacta
        DATEDIFF(YEAR, e.[FechaNacimiento], GETDATE()) -
            CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, e.[FechaNacimiento], GETDATE()),
                 e.[FechaNacimiento]) > GETDATE() THEN 1 ELSE 0 END AS Edad,
        e.[Sexo],
        e.[FechaIngreso],
        -- Días laborando
        DATEDIFF(DAY, e.[FechaIngreso], GETDATE()) AS DiasLaborando,
        e.[Direccion],
        e.[NIT],
        e.[DepartamentoID],
        d.[Nombre] AS DepartamentoNombre,
        e.[Estado],
        CASE WHEN e.[Estado] = 1 THEN 'Activo' ELSE 'Inactivo' END AS EstadoTexto,
        e.[FechaCreacion],
        e.[FechaModificacion]
    FROM [dbo].[Empleados] e
    INNER JOIN [dbo].[Departamentos] d ON e.[DepartamentoID] = d.[DepartamentoID]
    WHERE (@DepartamentoID IS NULL OR e.[DepartamentoID] = @DepartamentoID)
      AND (@Estado IS NULL OR e.[Estado] = @Estado)
      AND (@FechaIngresoDesde IS NULL OR e.[FechaIngreso] >= @FechaIngresoDesde)
      AND (@FechaIngresoHasta IS NULL OR e.[FechaIngreso] <= @FechaIngresoHasta)
    ORDER BY e.[EmpleadoID] ASC;
END
GO

PRINT 'SP sp_Empleados_Listar creado exitosamente';
GO

-- =============================================
-- PROCEDIMIENTOS ALMACENADOS: REPORTES (1)
-- =============================================

-- =============================================
-- SP 11: sp_Reportes_EmpleadosPorDepartamento
-- Descripción: Reporte de empleados agrupados por departamento con filtro de fechas
-- =============================================
IF EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[sp_Reportes_EmpleadosPorDepartamento]') AND type in (N'P', N'PC'))
    DROP PROCEDURE [dbo].[sp_Reportes_EmpleadosPorDepartamento];
GO

CREATE PROCEDURE [dbo].[sp_Reportes_EmpleadosPorDepartamento]
    @FechaIngresoDesde DATE = NULL,
    @FechaIngresoHasta DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        d.[DepartamentoID],
        d.[Nombre] AS Departamento,
        d.[Estado] AS DepartamentoEstado,
        e.[EmpleadoID],
        e.[Nombres],
        e.[DPI],
        e.[FechaNacimiento],
        -- Calcular edad exacta
        DATEDIFF(YEAR, e.[FechaNacimiento], GETDATE()) -
            CASE WHEN DATEADD(YEAR, DATEDIFF(YEAR, e.[FechaNacimiento], GETDATE()),
                 e.[FechaNacimiento]) > GETDATE() THEN 1 ELSE 0 END AS Edad,
        e.[Sexo],
        e.[FechaIngreso],
        -- Días laborando
        DATEDIFF(DAY, e.[FechaIngreso], GETDATE()) AS DiasLaborando,
        e.[Estado],
        CASE WHEN e.[Estado] = 1 THEN 'Activo' ELSE 'Inactivo' END AS EstadoTexto
    FROM [dbo].[Departamentos] d
    LEFT JOIN [dbo].[Empleados] e ON d.[DepartamentoID] = e.[DepartamentoID]
        AND (@FechaIngresoDesde IS NULL OR e.[FechaIngreso] >= @FechaIngresoDesde)
        AND (@FechaIngresoHasta IS NULL OR e.[FechaIngreso] <= @FechaIngresoHasta)
    ORDER BY d.[DepartamentoID] ASC, e.[EmpleadoID] ASC;
END
GO

PRINT 'SP sp_Reportes_EmpleadosPorDepartamento creado exitosamente';
GO

PRINT '';
PRINT '==============================================';
PRINT 'Creación de procedimientos almacenados completada';
PRINT 'Total de SPs creados: 11';
PRINT '  - Departamentos: 5 SPs';
PRINT '  - Empleados: 5 SPs';
PRINT '  - Reportes: 1 SP';
PRINT '==============================================';
GO
