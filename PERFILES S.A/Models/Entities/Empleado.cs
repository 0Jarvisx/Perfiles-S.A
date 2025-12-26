using System;
using System.ComponentModel.DataAnnotations;

namespace PERFILES_S.A.Models.Entities
{
    public class Empleado : BaseEntity
    {
        private string _nombres;
        private string _dpi;
        private DateTime _fechaNacimiento;
        private string _sexo;
        private DateTime _fechaIngreso;
        private string _direccion;
        private string _nit;
        private int _departamentoID;
        private string _departamentoNombre;

        public int EmpleadoID
        {
            get { return Id; }
            set { Id = value; }
        }

        [Required(ErrorMessage = "El nombre es obligatorio")]
        [StringLength(200, ErrorMessage = "El nombre no puede exceder 200 caracteres")]
        public string Nombres
        {
            get { return _nombres; }
            set { _nombres = value?.Trim(); }
        }

        [Required(ErrorMessage = "El DPI es obligatorio")]
        [RegularExpression(@"^\d{13}$", ErrorMessage = "El DPI debe tener exactamente 13 dígitos")]
        public string DPI
        {
            get { return _dpi; }
            set { _dpi = value?.Trim(); }
        }

        [Required(ErrorMessage = "La fecha de nacimiento es obligatoria")]
        public DateTime FechaNacimiento
        {
            get { return _fechaNacimiento; }
            set { _fechaNacimiento = value; }
        }

        [Required(ErrorMessage = "El sexo es obligatorio")]
        [RegularExpression(@"^[MF]$", ErrorMessage = "El sexo debe ser M (Masculino) o F (Femenino)")]
        public string Sexo
        {
            get { return _sexo; }
            set { _sexo = value?.Trim().ToUpper(); }
        }

        [Required(ErrorMessage = "La fecha de ingreso es obligatoria")]
        public DateTime FechaIngreso
        {
            get { return _fechaIngreso; }
            set { _fechaIngreso = value; }
        }

        [StringLength(500, ErrorMessage = "La dirección no puede exceder 500 caracteres")]
        public string Direccion
        {
            get { return _direccion; }
            set { _direccion = value?.Trim(); }
        }

        [RegularExpression(@"^\d{8}-\d$", ErrorMessage = "El NIT debe tener el formato 12345678-9")]
        public string NIT
        {
            get { return _nit; }
            set { _nit = value?.Trim(); }
        }

        [Required(ErrorMessage = "El departamento es obligatorio")]
        public int DepartamentoID
        {
            get { return _departamentoID; }
            set { _departamentoID = value; }
        }

        public string DepartamentoNombre
        {
            get { return _departamentoNombre; }
            set { _departamentoNombre = value; }
        }

        public int Edad
        {
            get
            {
                var hoy = DateTime.Today;
                var edad = hoy.Year - _fechaNacimiento.Year;

                if (_fechaNacimiento.Date > hoy.AddYears(-edad))
                {
                    edad--;
                }

                return edad;
            }
        }

        public int DiasLaborando
        {
            get
            {
                return (DateTime.Today - _fechaIngreso).Days;
            }
        }

        public string TiempoLaborandoFormateado
        {
            get
            {
                var dias = DiasLaborando;
                var years = dias / 365;
                var remainingDays = dias % 365;
                var months = remainingDays / 30;
                var days = remainingDays % 30;

                return $"{years} años, {months} meses, {days} días";
            }
        }

        public string SexoTexto
        {
            get
            {
                if (string.IsNullOrEmpty(_sexo))
                    return string.Empty;

                return _sexo == "M" ? "Masculino" : "Femenino";
            }
        }

        public Empleado() : base()
        {
            _nombres = string.Empty;
            _dpi = string.Empty;
            _fechaNacimiento = DateTime.Now.AddYears(-18);
            _sexo = string.Empty;
            _fechaIngreso = DateTime.Now;
            _direccion = string.Empty;
            _nit = string.Empty;
            _departamentoID = 0;
            _departamentoNombre = string.Empty;
        }

        public Empleado(string nombres, string dpi, DateTime fechaNacimiento, string sexo, DateTime fechaIngreso, int departamentoID) : base()
        {
            _nombres = nombres?.Trim() ?? string.Empty;
            _dpi = dpi?.Trim() ?? string.Empty;
            _fechaNacimiento = fechaNacimiento;
            _sexo = sexo?.Trim().ToUpper() ?? string.Empty;
            _fechaIngreso = fechaIngreso;
            _direccion = string.Empty;
            _nit = string.Empty;
            _departamentoID = departamentoID;
            _departamentoNombre = string.Empty;
        }

        public override bool EsValido()
        {
            return base.EsValido()
                && !string.IsNullOrWhiteSpace(_nombres)
                && !string.IsNullOrWhiteSpace(_dpi)
                && _dpi.Length == 13
                && _fechaNacimiento < DateTime.Today
                && _fechaIngreso >= _fechaNacimiento
                && _fechaIngreso <= DateTime.Today
                && !string.IsNullOrWhiteSpace(_sexo)
                && (_sexo == "M" || _sexo == "F")
                && _departamentoID > 0;
        }

        public override string ToString()
        {
            return $"{_nombres} (DPI: {_dpi})";
        }
    }
}
