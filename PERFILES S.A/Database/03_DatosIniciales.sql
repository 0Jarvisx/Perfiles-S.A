USE PerfilesSA;
GO

PRINT 'Insertando datos iniciales de prueba...';
PRINT '';


PRINT 'Insertando departamentos...';

DECLARE @DeptoRRHH INT, @DeptoIT INT, @DeptoVentas INT, @DeptoContabilidad INT, @DeptoProduccion INT;

-- Departamento 1: Recursos Humanos
EXEC sp_Departamentos_Insertar
    @Nombre = 'Recursos Humanos',
    @Descripcion = 'Departamento encargado de la gestión del personal y relaciones laborales',
    @DepartamentoID = @DeptoRRHH OUTPUT;

PRINT 'Departamento Recursos Humanos creado - ID: ' + CAST(@DeptoRRHH AS VARCHAR);

-- Departamento 2: Tecnología de la Información
EXEC sp_Departamentos_Insertar
    @Nombre = 'Tecnología de la Información',
    @Descripcion = 'Departamento de desarrollo de software y soporte técnico',
    @DepartamentoID = @DeptoIT OUTPUT;

PRINT 'Departamento TI creado - ID: ' + CAST(@DeptoIT AS VARCHAR);

-- Departamento 3: Ventas
EXEC sp_Departamentos_Insertar
    @Nombre = 'Ventas',
    @Descripcion = 'Departamento de ventas y atención al cliente',
    @DepartamentoID = @DeptoVentas OUTPUT;

PRINT 'Departamento Ventas creado - ID: ' + CAST(@DeptoVentas AS VARCHAR);

-- Departamento 4: Contabilidad
EXEC sp_Departamentos_Insertar
    @Nombre = 'Contabilidad',
    @Descripcion = 'Departamento financiero y contable',
    @DepartamentoID = @DeptoContabilidad OUTPUT;

PRINT 'Departamento Contabilidad creado - ID: ' + CAST(@DeptoContabilidad AS VARCHAR);

-- Departamento 5: Producción
EXEC sp_Departamentos_Insertar
    @Nombre = 'Producción',
    @Descripcion = 'Departamento de manufactura y control de calidad',
    @DepartamentoID = @DeptoProduccion OUTPUT;

PRINT 'Departamento Producción creado - ID: ' + CAST(@DeptoProduccion AS VARCHAR);
PRINT '';

PRINT 'Insertando empleados...';

DECLARE @EmpleadoID INT;

-- Empleados de Recursos Humanos (3)
EXEC sp_Empleados_Insertar
    @Nombres = 'María Elena Rodríguez García',
    @DPI = '2345678901201',
    @FechaNacimiento = '1985-03-15',
    @Sexo = 'F',
    @FechaIngreso = '2010-01-15',
    @Direccion = 'Zona 10, Ciudad de Guatemala',
    @NIT = '45678901-2',
    @DepartamentoID = @DeptoRRHH,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado María Elena creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Carlos Alberto Méndez López',
    @DPI = '1234567890101',
    @FechaNacimiento = '1990-07-20',
    @Sexo = 'M',
    @FechaIngreso = '2015-06-01',
    @Direccion = 'Zona 11, Mixco',
    @NIT = '12345678-9',
    @DepartamentoID = @DeptoRRHH,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Carlos Alberto creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Ana Lucía Hernández Pérez',
    @DPI = '3456789012301',
    @FechaNacimiento = '1992-11-08',
    @Sexo = 'F',
    @FechaIngreso = '2018-03-10',
    @Direccion = NULL,
    @NIT = NULL,
    @DepartamentoID = @DeptoRRHH,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Ana Lucía creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

-- Empleados de TI (4)
EXEC sp_Empleados_Insertar
    @Nombres = 'José Roberto Martínez Flores',
    @DPI = '4567890123401',
    @FechaNacimiento = '1988-05-12',
    @Sexo = 'M',
    @FechaIngreso = '2012-09-01',
    @Direccion = 'Zona 15, Guatemala',
    @NIT = '87654321-0',
    @DepartamentoID = @DeptoIT,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado José Roberto creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Gabriela María Castillo Ramírez',
    @DPI = '5678901234501',
    @FechaNacimiento = '1995-09-25',
    @Sexo = 'F',
    @FechaIngreso = '2019-02-15',
    @Direccion = 'Zona 12, Villa Nueva',
    @NIT = '23456789-1',
    @DepartamentoID = @DeptoIT,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Gabriela María creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Luis Fernando González Díaz',
    @DPI = '6789012345601',
    @FechaNacimiento = '1987-02-18',
    @Sexo = 'M',
    @FechaIngreso = '2011-11-20',
    @Direccion = 'Zona 7, Guatemala',
    @NIT = '34567890-2',
    @DepartamentoID = @DeptoIT,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Luis Fernando creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Patricia Elena Morales Cruz',
    @DPI = '7890123456701',
    @FechaNacimiento = '1993-12-03',
    @Sexo = 'F',
    @FechaIngreso = '2020-01-08',
    @Direccion = NULL,
    @NIT = NULL,
    @DepartamentoID = @DeptoIT,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Patricia Elena creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

-- Empleados de Ventas (3)
EXEC sp_Empleados_Insertar
    @Nombres = 'Miguel Ángel Reyes Santos',
    @DPI = '8901234567801',
    @FechaNacimiento = '1991-04-22',
    @Sexo = 'M',
    @FechaIngreso = '2016-07-12',
    @Direccion = 'Zona 18, Guatemala',
    @NIT = '56789012-3',
    @DepartamentoID = @DeptoVentas,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Miguel Ángel creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Sandra Liseth Vásquez Mejía',
    @DPI = '9012345678901',
    @FechaNacimiento = '1989-08-14',
    @Sexo = 'F',
    @FechaIngreso = '2014-04-25',
    @Direccion = 'Zona 6, Mixco',
    @NIT = '67890123-4',
    @DepartamentoID = @DeptoVentas,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Sandra Liseth creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Roberto Carlos Aguilar Portillo',
    @DPI = '0123456789012',
    @FechaNacimiento = '1994-06-30',
    @Sexo = 'M',
    @FechaIngreso = '2021-05-17',
    @Direccion = 'Zona 3, Guatemala',
    @NIT = '78901234-5',
    @DepartamentoID = @DeptoVentas,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Roberto Carlos creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

-- Empleados de Contabilidad (3)
EXEC sp_Empleados_Insertar
    @Nombres = 'Claudia Marisol Pérez Álvarez',
    @DPI = '1357924680101',
    @FechaNacimiento = '1986-10-05',
    @Sexo = 'F',
    @FechaIngreso = '2013-02-01',
    @Direccion = 'Zona 9, Guatemala',
    @NIT = '89012345-6',
    @DepartamentoID = @DeptoContabilidad,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Claudia Marisol creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Jorge Luis Monterroso García',
    @DPI = '2468013579201',
    @FechaNacimiento = '1990-01-27',
    @Sexo = 'M',
    @FechaIngreso = '2017-08-14',
    @Direccion = 'Zona 14, Guatemala',
    @NIT = '90123456-7',
    @DepartamentoID = @DeptoContabilidad,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Jorge Luis creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Verónica Andrea Salazar Ortiz',
    @DPI = '3690258147301',
    @FechaNacimiento = '1992-03-19',
    @Sexo = 'F',
    @FechaIngreso = '2019-10-22',
    @Direccion = NULL,
    @NIT = NULL,
    @DepartamentoID = @DeptoContabilidad,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Verónica Andrea creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

-- Empleados de Producción (2)
EXEC sp_Empleados_Insertar
    @Nombres = 'Fernando José Ramírez Estrada',
    @DPI = '4815162342401',
    @FechaNacimiento = '1984-12-11',
    @Sexo = 'M',
    @FechaIngreso = '2009-05-03',
    @Direccion = 'Zona 21, Guatemala',
    @NIT = '01234567-8',
    @DepartamentoID = @DeptoProduccion,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Fernando José creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

EXEC sp_Empleados_Insertar
    @Nombres = 'Silvia Carolina Guzmán Flores',
    @DPI = '9638527410501',
    @FechaNacimiento = '1991-07-07',
    @Sexo = 'F',
    @FechaIngreso = '2016-12-01',
    @Direccion = 'Zona 5, Villa Nueva',
    @NIT = '11223344-9',
    @DepartamentoID = @DeptoProduccion,
    @EmpleadoID = @EmpleadoID OUTPUT;
PRINT 'Empleado Silvia Carolina creado - ID: ' + CAST(@EmpleadoID AS VARCHAR);

PRINT '';
PRINT '==============================================';
PRINT 'Datos iniciales insertados exitosamente';
PRINT '  - Departamentos: 5';
PRINT '  - Empleados: 15';
PRINT '==============================================';
PRINT '';
PRINT 'Resumen por departamento:';

SELECT
    d.Nombre AS Departamento,
    COUNT(e.EmpleadoID) AS CantidadEmpleados
FROM Departamentos d
LEFT JOIN Empleados e ON d.DepartamentoID = e.DepartamentoID
GROUP BY d.Nombre
ORDER BY d.Nombre;

GO
