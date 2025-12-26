# PERFILES S.A. - Sistema de Gestión de Empleados

Sistema completo de gestión de empleados por departamento desarrollado en ASP.NET Web Forms (.NET Framework 4.8) con arquitectura en capas.

## 🚀 Características

- **Gestión de Departamentos**: CRUD completo con activación/desactivación en cascada
- **Gestión de Empleados**: CRUD completo con validaciones cliente y servidor
- **Reportes**: Generación de reportes por departamento con filtros de fecha
- **Cálculos en Tiempo Real**: Edad y tiempo laborando calculados con JavaScript
- **Arquitectura en Capas**: DAL, BLL, Presentation con principios OOP
- **Base de Datos**: SQL Server con Stored Procedures (sin ORM)
- **REST API**: Backend con ASP.NET Web API 2
- **Responsive Design**: Bootstrap 5 con esquema de colores personalizado

## 📋 Requisitos Previos

- Visual Studio 2019 o superior
- .NET Framework 4.8
- SQL Server 2016 o superior
- IIS Express (incluido con Visual Studio)

## 🔧 Instalación

### 1. Clonar el Repositorio

```bash
git clone [URL-DEL-REPOSITORIO]
cd "PERFILES S.A"
```

### 2. Configurar la Base de Datos

1. Abrir SQL Server Management Studio (SSMS)
2. Ejecutar los scripts SQL en orden:
   ```sql
   Database/01_CrearTablas.sql
   Database/02_CrearStoredProcedures.sql
   Database/03_DatosIniciales.sql
   ```

### 3. Configurar Cadena de Conexión

Editar el archivo `Web.config` y actualizar la cadena de conexión:

```xml
<connectionStrings>
  <add name="PerfilesSADB"
       connectionString="Data Source=TU_SERVIDOR;Initial Catalog=PerfilesSA;User ID=TU_USUARIO;Password=TU_CONTRASEÑA;TrustServerCertificate=True"
       providerName="System.Data.SqlClient" />
</connectionStrings>
```

**Importante:**
- Reemplaza `TU_SERVIDOR` con tu servidor SQL (ej: `.`, `localhost`, `.\SQLEXPRESS`)
- Reemplaza `TU_USUARIO` y `TU_CONTRASEÑA` con tus credenciales
- Para Windows Authentication, usa: `Integrated Security=True` en lugar de User ID y Password

### 4. Restaurar Paquetes NuGet

En Visual Studio:
1. Click derecho en la solución
2. Seleccionar "Restore NuGet Packages"

O desde Package Manager Console:
```powershell
Update-Package -Reinstall
```

### 5. Compilar y Ejecutar

1. Presionar `F5` en Visual Studio
2. El navegador se abrirá automáticamente en `https://localhost:44398`

## 📁 Estructura del Proyecto

```
PERFILES S.A/
├── API/                          # Controladores REST API
│   └── Controllers/
├── BLL/                          # Business Logic Layer
│   ├── Interfaces/
│   ├── Services/
│   └── Validators/
├── DAL/                          # Data Access Layer
│   ├── DataAccess/
│   ├── Interfaces/
│   └── Repositories/
├── Database/                     # Scripts SQL
│   ├── 01_CrearTablas.sql
│   ├── 02_CrearStoredProcedures.sql
│   └── 03_DatosIniciales.sql
├── Models/                       # Entidades y DTOs
│   ├── DTOs/
│   └── Entities/
├── Pages/                        # Páginas Web Forms
│   ├── Departamentos/
│   ├── Empleados/
│   └── Reportes/
├── Scripts/app/                  # JavaScript personalizado
├── Content/app/                  # CSS personalizado
└── Utilities/                    # Clases de utilidad
```

## 🎯 Funcionalidades Principales

### Departamentos
- Listar todos los departamentos con contador de empleados
- Crear nuevo departamento
- Editar departamento existente
- Activar/Desactivar con cascada a empleados
- Click en cantidad de empleados redirige a lista filtrada

### Empleados
- Listar empleados con filtros (departamento, estado, fechas)
- Crear nuevo empleado con validaciones
- Editar empleado existente
- Cálculo automático de edad y tiempo laborando
- Validación de DPI único (13 dígitos)
- Validación de NIT (formato opcional)

### Reportes
- Reporte de empleados por departamento
- Filtros por fecha de ingreso
- Estadísticas generales
- Función de impresión optimizada (solo tabla, horizontal)


