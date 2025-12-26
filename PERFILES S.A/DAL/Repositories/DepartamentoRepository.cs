using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using PERFILES_S.A.DAL.Interfaces;
using PERFILES_S.A.Models.Entities;

namespace PERFILES_S.A.DAL.Repositories
{
    public class DepartamentoRepository : BaseRepository, IDepartamentoRepository
    {
        public Departamento ObtenerPorId(int id)
        {
            using (var conexion = CrearConexion())
            {
                var comando = CrearComando("sp_Departamentos_ObtenerPorID", conexion);
                AgregarParametro(comando, "@DepartamentoID", id, SqlDbType.Int);

                conexion.Open();
                using (var reader = comando.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        return MapearDepartamento(reader);
                    }
                }
            }
            return null;
        }

        public IEnumerable<Departamento> ObtenerTodos()
        {
            var departamentos = new List<Departamento>();

            using (var conexion = CrearConexion())
            {
                var comando = CrearComando("sp_Departamentos_Listar", conexion);
                AgregarParametro(comando, "@IncluirInactivos", true, SqlDbType.Bit);

                conexion.Open();
                using (var reader = comando.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        departamentos.Add(MapearDepartamento(reader));
                    }
                }
            }

            return departamentos;
        }

        public IEnumerable<Departamento> ObtenerActivos()
        {
            var departamentos = new List<Departamento>();

            using (var conexion = CrearConexion())
            {
                var comando = CrearComando("sp_Departamentos_Listar", conexion);
                AgregarParametro(comando, "@IncluirInactivos", false, SqlDbType.Bit);

                conexion.Open();
                using (var reader = comando.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        departamentos.Add(MapearDepartamento(reader));
                    }
                }
            }

            return departamentos;
        }

        public int Insertar(Departamento entidad)
        {
            var conexion = CrearConexion();
            var comando = CrearComando("sp_Departamentos_Insertar", conexion);

            AgregarParametro(comando, "@Nombre", entidad.Nombre, SqlDbType.NVarChar);
            AgregarParametro(comando, "@Descripcion", entidad.Descripcion, SqlDbType.NVarChar);
            AgregarParametroOutput(comando, "@DepartamentoID", SqlDbType.Int);

            return EjecutarComandoConID(comando);
        }

        public void Actualizar(Departamento entidad)
        {
            var conexion = CrearConexion();
            var comando = CrearComando("sp_Departamentos_Actualizar", conexion);

            AgregarParametro(comando, "@DepartamentoID", entidad.DepartamentoID, SqlDbType.Int);
            AgregarParametro(comando, "@Nombre", entidad.Nombre, SqlDbType.NVarChar);
            AgregarParametro(comando, "@Descripcion", entidad.Descripcion, SqlDbType.NVarChar);

            EjecutarComando(comando);
        }

        public void CambiarEstado(int id, bool estado)
        {
            var conexion = CrearConexion();
            var comando = CrearComando("sp_Departamentos_CambiarEstado", conexion);

            AgregarParametro(comando, "@DepartamentoID", id, SqlDbType.Int);
            AgregarParametro(comando, "@Estado", estado, SqlDbType.Bit);

            EjecutarComando(comando);
        }
        public bool ExisteNombre(string nombre, int? departamentoIdExcluir = null)
        {
            using (var conexion = CrearConexion())
            {
                var query = "SELECT COUNT(*) FROM Departamentos WHERE Nombre = @Nombre";
                if (departamentoIdExcluir.HasValue)
                    query += " AND DepartamentoID != @DepartamentoID";

                var comando = new SqlCommand(query, conexion);
                comando.Parameters.AddWithValue("@Nombre", nombre);
                if (departamentoIdExcluir.HasValue)
                    comando.Parameters.AddWithValue("@DepartamentoID", departamentoIdExcluir.Value);

                conexion.Open();
                var count = (int)comando.ExecuteScalar();
                return count > 0;
            }
        }

        private Departamento MapearDepartamento(SqlDataReader reader)
        {
            int cantidadEmpleados = 0;
            try
            {
                int ordinal = reader.GetOrdinal("CantidadEmpleados");
                cantidadEmpleados = Convert.ToInt32(reader["CantidadEmpleados"]);
            }
            catch
            {
                cantidadEmpleados = 0;
            }

            return new Departamento
            {
                DepartamentoID = Convert.ToInt32(reader["DepartamentoID"]),
                Nombre = reader["Nombre"].ToString(),
                Descripcion = ConvertirAString(reader["Descripcion"]),
                Estado = Convert.ToBoolean(reader["Estado"]),
                FechaCreacion = Convert.ToDateTime(reader["FechaCreacion"]),
                FechaModificacion = ConvertirANullable<DateTime>(reader["FechaModificacion"]),
                CantidadEmpleados = cantidadEmpleados
            };
        }
    }
}
