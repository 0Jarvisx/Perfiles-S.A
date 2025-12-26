using System.Collections.Generic;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.BLL.Interfaces
{
    /// Interfaz para el servicio de Departamentos
    public interface IDepartamentoService
    {
        DepartamentoDTO ObtenerPorId(int id);
        IEnumerable<DepartamentoDTO> ObtenerTodos();
        IEnumerable<DepartamentoDTO> ObtenerActivos();
        int Crear(DepartamentoDTO departamento);
        void Actualizar(int id, DepartamentoDTO departamento);
        void CambiarEstado(int id, bool estado);
    }
}
