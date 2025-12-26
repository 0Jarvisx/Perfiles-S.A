using System.Collections.Generic;

namespace PERFILES_S.A.DAL.Interfaces
{
    public interface IRepository<T> where T : class
    {
        T ObtenerPorId(int id);

        IEnumerable<T> ObtenerTodos();

        int Insertar(T entidad);

        void Actualizar(T entidad);

        void CambiarEstado(int id, bool estado);
    }
}
