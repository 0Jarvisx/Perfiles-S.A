using System.Collections.Generic;
using PERFILES_S.A.Models.Entities;

namespace PERFILES_S.A.DAL.Interfaces
{
    public interface IDepartamentoRepository : IRepository<Departamento>
    {
        IEnumerable<Departamento> ObtenerActivos();

        bool ExisteNombre(string nombre, int? departamentoIdExcluir = null);
    }
}
