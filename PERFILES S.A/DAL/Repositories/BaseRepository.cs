using System;
using System.Data;
using System.Data.SqlClient;
using PERFILES_S.A.DAL.DataAccess;

namespace PERFILES_S.A.DAL.Repositories
{
    public abstract class BaseRepository
    {
        protected SqlConnection CrearConexion()
        {
            return SqlConnectionFactory.CrearConexion();
        }

        protected SqlCommand CrearComando(string nombreSP, SqlConnection conexion, SqlTransaction transaccion = null)
        {
            var comando = new SqlCommand(nombreSP, conexion)
            {
                CommandType = CommandType.StoredProcedure,
                Transaction = transaccion
            };
            return comando;
        }

        protected void AgregarParametro(SqlCommand comando, string nombre, object valor, SqlDbType tipo)
        {
            var parametro = comando.CreateParameter();
            parametro.ParameterName = nombre;
            parametro.Value = valor ?? DBNull.Value;
            parametro.SqlDbType = tipo;
            comando.Parameters.Add(parametro);
        }

        protected void AgregarParametroOutput(SqlCommand comando, string nombre, SqlDbType tipo)
        {
            var parametro = comando.CreateParameter();
            parametro.ParameterName = nombre;
            parametro.Direction = ParameterDirection.Output;
            parametro.SqlDbType = tipo;
            comando.Parameters.Add(parametro);
        }

        protected int EjecutarComandoConID(SqlCommand comando)
        {
            using (comando.Connection)
            {
                comando.Connection.Open();
                using (var reader = comando.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        return Convert.ToInt32(reader[0]);
                    }
                }
            }
            return 0;
        }

        protected void EjecutarComando(SqlCommand comando)
        {
            using (comando.Connection)
            {
                comando.Connection.Open();
                comando.ExecuteNonQuery();
            }
        }

        protected T? ConvertirANullable<T>(object valor) where T : struct
        {
            if (valor == DBNull.Value || valor == null)
                return null;

            return (T)valor;
        }

        protected string ConvertirAString(object valor)
        {
            if (valor == DBNull.Value || valor == null)
                return null;

            return valor.ToString();
        }
    }
}
