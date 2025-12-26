using System;

namespace PERFILES_S.A.Models.DTOs
{
    /// Data Transfer Object lista de empleados
    public class EmpleadoListDTO
    {
        public int EmpleadoID { get; set; }
        public string Nombres { get; set; }
        public string DPI { get; set; }
        public DateTime FechaNacimiento { get; set; }
        public int Edad { get; set; }
        public string Sexo { get; set; }
        public string SexoTexto { get; set; }
        public DateTime FechaIngreso { get; set; }
        public int DiasLaborando { get; set; }
        public string TiempoLaborando { get; set; }
        public string Direccion { get; set; }
        public string NIT { get; set; }
        public int DepartamentoID { get; set; }
        public string DepartamentoNombre { get; set; }
        public bool Estado { get; set; }
        public string EstadoTexto { get; set; }
    }
}
