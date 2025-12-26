using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using PERFILES_S.A.DAL.Interfaces;
using PERFILES_S.A.Models.Entities;

namespace PERFILES_S.A.DAL.Repositories
{
    public class EmpleadoRepository : BaseRepository, IEmpleadoRepository
    {
        public Empleado ObtenerPorId(int id)
        {
            using (var conexion = CrearConexion())
            {
                var comando = CrearComando("sp_Empleados_ObtenerPorID", conexion);
                AgregarParametro(comando, "@EmpleadoID", id, SqlDbType.Int);

                conexion.Open();
                using (var reader = comando.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        return MapearEmpleado(reader);
                    }
                }
            }
            return null;
        }

        public IEnumerable<Empleado> ObtenerTodos()
        {
            return ObtenerPorFiltros(null, null, null, null);
        }

        public IEnumerable<Empleado> ObtenerPorDepartamento(int departamentoId)
        {
            return ObtenerPorFiltros(departamentoId, null, null, null);
        }

        public IEnumerable<Empleado> ObtenerPorFiltros(int? departamentoId, bool? estado, DateTime? fechaDesde, DateTime? fechaHasta)
        {
            var empleados = new List<Empleado>();

            using (var conexion = CrearConexion())
            {
                var comando = CrearComando("sp_Empleados_Listar", conexion);

                AgregarParametro(comando, "@DepartamentoID",
                    departamentoId.HasValue ? (object)departamentoId.Value : DBNull.Value,
                    SqlDbType.Int);
                AgregarParametro(comando, "@Estado",
                    estado.HasValue ? (object)estado.Value : DBNull.Value,
                    SqlDbType.Bit);
                AgregarParametro(comando, "@FechaIngresoDesde",
                    fechaDesde.HasValue ? (object)fechaDesde.Value : DBNull.Value,
                    SqlDbType.Date);
                AgregarParametro(comando, "@FechaIngresoHasta",
                    fechaHasta.HasValue ? (object)fechaHasta.Value : DBNull.Value,
                    SqlDbType.Date);

                conexion.Open();
                using (var reader = comando.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        empleados.Add(MapearEmpleado(reader));
                    }
                }
            }

            return empleados;
        }

        public int Insertar(Empleado entidad)
        {
            var conexion = CrearConexion();
            var comando = CrearComando("sp_Empleados_Insertar", conexion);

            AgregarParametro(comando, "@Nombres", entidad.Nombres, SqlDbType.NVarChar);
            AgregarParametro(comando, "@DPI", entidad.DPI, SqlDbType.NVarChar);
            AgregarParametro(comando, "@FechaNacimiento", entidad.FechaNacimiento, SqlDbType.Date);
            AgregarParametro(comando, "@Sexo", entidad.Sexo, SqlDbType.Char);
            AgregarParametro(comando, "@FechaIngreso", entidad.FechaIngreso, SqlDbType.Date);
            AgregarParametro(comando, "@Direccion", entidad.Direccion ?? (object)DBNull.Value, SqlDbType.NVarChar);
            AgregarParametro(comando, "@NIT", entidad.NIT ?? (object)DBNull.Value, SqlDbType.NVarChar);
            AgregarParametro(comando, "@DepartamentoID", entidad.DepartamentoID, SqlDbType.Int);
            AgregarParametroOutput(comando, "@EmpleadoID", SqlDbType.Int);

            return EjecutarComandoConID(comando);
        }

        public void Actualizar(Empleado entidad)
        {
            var conexion = CrearConexion();
            var comando = CrearComando("sp_Empleados_Actualizar", conexion);

            AgregarParametro(comando, "@EmpleadoID", entidad.EmpleadoID, SqlDbType.Int);
            AgregarParametro(comando, "@Nombres", entidad.Nombres, SqlDbType.NVarChar);
            AgregarParametro(comando, "@DPI", entidad.DPI, SqlDbType.NVarChar);
            AgregarParametro(comando, "@FechaNacimiento", entidad.FechaNacimiento, SqlDbType.Date);
            AgregarParametro(comando, "@Sexo", entidad.Sexo, SqlDbType.Char);
            AgregarParametro(comando, "@FechaIngreso", entidad.FechaIngreso, SqlDbType.Date);
            AgregarParametro(comando, "@Direccion", entidad.Direccion ?? (object)DBNull.Value, SqlDbType.NVarChar);
            AgregarParametro(comando, "@NIT", entidad.NIT ?? (object)DBNull.Value, SqlDbType.NVarChar);
            AgregarParametro(comando, "@DepartamentoID", entidad.DepartamentoID, SqlDbType.Int);

            EjecutarComando(comando);
        }

        public void CambiarEstado(int id, bool estado)
        {
            var conexion = CrearConexion();
            var comando = CrearComando("sp_Empleados_CambiarEstado", conexion);

            AgregarParametro(comando, "@EmpleadoID", id, SqlDbType.Int);
            AgregarParametro(comando, "@Estado", estado, SqlDbType.Bit);

            EjecutarComando(comando);
        }

        public bool ExisteDPI(string dpi, int? empleadoIdExcluir = null)
        {
            using (var conexion = CrearConexion())
            {
                var query = "SELECT COUNT(*) FROM Empleados WHERE DPI = @DPI";
                if (empleadoIdExcluir.HasValue)
                    query += " AND EmpleadoID != @EmpleadoID";

                var comando = new SqlCommand(query, conexion);
                comando.Parameters.AddWithValue("@DPI", dpi);
                if (empleadoIdExcluir.HasValue)
                    comando.Parameters.AddWithValue("@EmpleadoID", empleadoIdExcluir.Value);

                conexion.Open();
                var count = (int)comando.ExecuteScalar();
                return count > 0;
            }
        }

        private Empleado MapearEmpleado(SqlDataReader reader)
        {
            return new Empleado
            {
                EmpleadoID = Convert.ToInt32(reader["EmpleadoID"]),
                Nombres = reader["Nombres"].ToString(),
                DPI = reader["DPI"].ToString(),
                FechaNacimiento = Convert.ToDateTime(reader["FechaNacimiento"]),
                Sexo = reader["Sexo"].ToString(),
                FechaIngreso = Convert.ToDateTime(reader["FechaIngreso"]),
                Direccion = ConvertirAString(reader["Direccion"]),
                NIT = ConvertirAString(reader["NIT"]),
                DepartamentoID = Convert.ToInt32(reader["DepartamentoID"]),
                DepartamentoNombre = reader["DepartamentoNombre"].ToString(),
                Estado = Convert.ToBoolean(reader["Estado"]),
                FechaCreacion = Convert.ToDateTime(reader["FechaCreacion"]),
                FechaModificacion = ConvertirANullable<DateTime>(reader["FechaModificacion"])
            };
        }
    }
}
