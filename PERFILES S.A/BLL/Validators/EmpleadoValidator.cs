using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.BLL.Validators
{
    /// Validador de Empleados
    public class EmpleadoValidator
    {
        public ValidationResult Validar(EmpleadoDTO empleado)
        {
            var errores = new List<string>();

            if (string.IsNullOrWhiteSpace(empleado.Nombres))
            {
                errores.Add("El nombre es obligatorio");
            }
            else if (empleado.Nombres.Length > 200)
            {
                errores.Add("El nombre no puede exceder 200 caracteres");
            }

            if (string.IsNullOrWhiteSpace(empleado.DPI))
            {
                errores.Add("El DPI es obligatorio");
            }
            else if (!Regex.IsMatch(empleado.DPI, @"^\d{13}$"))
            {
                errores.Add("El DPI debe tener exactamente 13 dígitos");
            }

            if (empleado.FechaNacimiento >= DateTime.Today)
            {
                errores.Add("La fecha de nacimiento debe ser anterior a hoy");
            }
            else
            {
                var edad = DateTime.Today.Year - empleado.FechaNacimiento.Year;
                if (empleado.FechaNacimiento.Date > DateTime.Today.AddYears(-edad))
                {
                    edad--;
                }

                if (edad < 18)
                {
                    errores.Add("El empleado debe ser mayor de 18 años");
                }
                else if (edad > 100)
                {
                    errores.Add("La fecha de nacimiento es inválida");
                }
            }

            if (string.IsNullOrWhiteSpace(empleado.Sexo))
            {
                errores.Add("El sexo es obligatorio");
            }
            else if (empleado.Sexo != "M" && empleado.Sexo != "F")
            {
                errores.Add("El sexo debe ser M (Masculino) o F (Femenino)");
            }

            if (empleado.FechaIngreso < empleado.FechaNacimiento)
            {
                errores.Add("La fecha de ingreso no puede ser anterior a la fecha de nacimiento");
            }
            else if (empleado.FechaIngreso > DateTime.Today)
            {
                errores.Add("La fecha de ingreso no puede ser futura");
            }

            if (!string.IsNullOrWhiteSpace(empleado.NIT))
            {
                if (!Regex.IsMatch(empleado.NIT, @"^\d{8}-\d$"))
                {
                    errores.Add("El NIT debe tener el formato 12345678-9");
                }
            }

            if (!string.IsNullOrWhiteSpace(empleado.Direccion) && empleado.Direccion.Length > 500)
            {
                errores.Add("La dirección no puede exceder 500 caracteres");
            }

            if (empleado.DepartamentoID <= 0)
            {
                errores.Add("Debe seleccionar un departamento válido");
            }

            return new ValidationResult
            {
                EsValido = errores.Count == 0,
                Errores = errores
            };
        }
    }
}
