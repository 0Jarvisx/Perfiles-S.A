using System;
using System.Collections.Generic;
using PERFILES_S.A.Models.Entities;

namespace PERFILES_S.A.DAL.Interfaces
{
    public interface IEmpleadoRepository : IRepository<Empleado>
    {
        IEnumerable<Empleado> ObtenerPorDepartamento(int departamentoId);

        IEnumerable<Empleado> ObtenerPorFiltros(int? departamentoId, bool? estado, DateTime? fechaDesde, DateTime? fechaHasta);

        bool ExisteDPI(string dpi, int? empleadoIdExcluir = null);
    }
}
