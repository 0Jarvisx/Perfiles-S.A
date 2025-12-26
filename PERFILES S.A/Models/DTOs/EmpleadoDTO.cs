using System;

namespace PERFILES_S.A.Models.DTOs
{
    /// Data Transfer Object Empleado
    public class EmpleadoDTO
    {
        public int EmpleadoID { get; set; }
        public string Nombres { get; set; }
        public string DPI { get; set; }
        public DateTime FechaNacimiento { get; set; }
        public string Sexo { get; set; }
        public DateTime FechaIngreso { get; set; }
        public string Direccion { get; set; }
        public string NIT { get; set; }
        public int DepartamentoID { get; set; }
        public string DepartamentoNombre { get; set; }
        public bool Estado { get; set; }
        public DateTime FechaCreacion { get; set; }
        public DateTime? FechaModificacion { get; set; }
    }
}
