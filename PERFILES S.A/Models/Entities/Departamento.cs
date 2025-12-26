using System;
using System.ComponentModel.DataAnnotations;

namespace PERFILES_S.A.Models.Entities
{
    public class Departamento : BaseEntity
    {
        private string _nombre;
        private string _descripcion;
        private int _cantidadEmpleados;

        public int DepartamentoID
        {
            get { return Id; }
            set { Id = value; }
        }

        [Required(ErrorMessage = "El nombre es obligatorio")]
        [StringLength(100, ErrorMessage = "El nombre no puede exceder 100 caracteres")]
        public string Nombre
        {
            get { return _nombre; }
            set { _nombre = value?.Trim(); }
        }

        [StringLength(500, ErrorMessage = "La descripción no puede exceder 500 caracteres")]
        public string Descripcion
        {
            get { return _descripcion; }
            set { _descripcion = value?.Trim(); }
        }

        public int CantidadEmpleados
        {
            get { return _cantidadEmpleados; }
            set { _cantidadEmpleados = value; }
        }

        public Departamento() : base()
        {
            _nombre = string.Empty;
            _descripcion = string.Empty;
            _cantidadEmpleados = 0;
        }

        public Departamento(string nombre, string descripcion) : base()
        {
            _nombre = nombre?.Trim() ?? string.Empty;
            _descripcion = descripcion?.Trim() ?? string.Empty;
            _cantidadEmpleados = 0;
        }

        public override bool EsValido()
        {
            return base.EsValido() && !string.IsNullOrWhiteSpace(_nombre);
        }

        public override string ToString()
        {
            return _nombre;
        }
    }
}
