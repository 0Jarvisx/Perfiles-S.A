using System.Configuration;
using System.Data.SqlClient;

namespace PERFILES_S.A.DAL.DataAccess
{
    ///conexiones a SQL Server
    public static class SqlConnectionFactory
    {
        private static readonly string ConnectionString =
            ConfigurationManager.ConnectionStrings["PerfilesSADB"].ConnectionString;

        public static SqlConnection CrearConexion()
        {
            return new SqlConnection(ConnectionString);
        }

        public static string ObtenerConnectionString()
        {
            return ConnectionString;
        }
    }
}
