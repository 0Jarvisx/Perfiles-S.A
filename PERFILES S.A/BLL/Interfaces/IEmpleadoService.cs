using System;
using System.Collections.Generic;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.BLL.Interfaces
{
    /// Interfaz para el servicio de Empleados
    public interface IEmpleadoService
    {
        EmpleadoDTO ObtenerPorId(int id);
        IEnumerable<EmpleadoListDTO> ObtenerTodos(int? departamentoId = null, bool? estado = null);
        IEnumerable<EmpleadoListDTO> ObtenerPorFiltros(int? departamentoId, bool? estado, DateTime? fechaDesde, DateTime? fechaHasta);
        int Crear(EmpleadoDTO empleado);
        void Actualizar(int id, EmpleadoDTO empleado);
        void CambiarEstado(int id, bool estado);
    }
}
