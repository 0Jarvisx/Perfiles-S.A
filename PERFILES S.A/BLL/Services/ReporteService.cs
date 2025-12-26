using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using PERFILES_S.A.DAL.DataAccess;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.BLL.Services
{
    public class ReporteService
    {
        /// Genera reporte de empleados por departamento
        public List<EmpleadoListDTO> ObtenerReportePorDepartamento(DateTime? fechaDesde = null, DateTime? fechaHasta = null)
        {
            var empleados = new List<EmpleadoListDTO>();

            using (var conexion = SqlConnectionFactory.CrearConexion())
            {
                var comando = new SqlCommand("sp_Reportes_EmpleadosPorDepartamento", conexion)
                {
                    CommandType = CommandType.StoredProcedure
                };

                comando.Parameters.AddWithValue("@FechaIngresoDesde",
                    fechaDesde.HasValue ? (object)fechaDesde.Value : DBNull.Value);
                comando.Parameters.AddWithValue("@FechaIngresoHasta",
                    fechaHasta.HasValue ? (object)fechaHasta.Value : DBNull.Value);

                conexion.Open();
                using (var reader = comando.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        if (reader["EmpleadoID"] != DBNull.Value)
                        {
                            var fechaIngreso = Convert.ToDateTime(reader["FechaIngreso"]);
                            var diasLaborando = Convert.ToInt32(reader["DiasLaborando"]);

                            var tiempoLaborando = CalcularTiempoLaborando(fechaIngreso);

                            empleados.Add(new EmpleadoListDTO
                            {
                                EmpleadoID = Convert.ToInt32(reader["EmpleadoID"]),
                                Nombres = reader["Nombres"].ToString(),
                                DPI = reader["DPI"].ToString(),
                                FechaNacimiento = Convert.ToDateTime(reader["FechaNacimiento"]),
                                Edad = Convert.ToInt32(reader["Edad"]),
                                Sexo = reader["Sexo"].ToString(),
                                SexoTexto = reader["Sexo"].ToString() == "M" ? "Masculino" : "Femenino",
                                FechaIngreso = fechaIngreso,
                                DiasLaborando = diasLaborando,
                                TiempoLaborando = tiempoLaborando,
                                DepartamentoID = Convert.ToInt32(reader["DepartamentoID"]),
                                DepartamentoNombre = reader["Departamento"].ToString(),
                                Estado = Convert.ToBoolean(reader["Estado"]),
                                EstadoTexto = reader["EstadoTexto"].ToString()
                            });
                        }
                    }
                }
            }

            return empleados;
        }

        /// Calcula el tiempo laborando desde la fecha de ingreso hasta hoy
        /// Retorna el tiempo en formato: "X años, Y meses, Z días"
        private string CalcularTiempoLaborando(DateTime fechaIngreso)
        {
            var hoy = DateTime.Today;
            var years = hoy.Year - fechaIngreso.Year;
            var months = hoy.Month - fechaIngreso.Month;
            var days = hoy.Day - fechaIngreso.Day;

            if (days < 0)
            {
                months--;
                var ultimoDiaMesAnterior = DateTime.DaysInMonth(hoy.Year, hoy.Month == 1 ? 12 : hoy.Month - 1);
                days += ultimoDiaMesAnterior;
            }

            if (months < 0)
            {
                years--;
                months += 12;
            }

            return $"{years} años, {months} meses, {days} días";
        }
    }
}
