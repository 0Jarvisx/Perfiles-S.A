using System;

namespace PERFILES_S.A.Models.DTOs
{
    /// Data Transfer Object Departamento
    public class DepartamentoDTO
    {
        public int DepartamentoID { get; set; }
        public string Nombre { get; set; }
        public string Descripcion { get; set; }
        public bool Estado { get; set; }
        public int CantidadEmpleados { get; set; }
        public DateTime FechaCreacion { get; set; }
        public DateTime? FechaModificacion { get; set; }
    }
}
