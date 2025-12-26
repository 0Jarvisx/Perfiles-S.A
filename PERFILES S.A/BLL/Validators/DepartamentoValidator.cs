using System.Collections.Generic;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.BLL.Validators
{
    /// Validador de Departamentos

    public class DepartamentoValidator
    {
        public ValidationResult Validar(DepartamentoDTO departamento)
        {
            var errores = new List<string>();

            if (string.IsNullOrWhiteSpace(departamento.Nombre))
            {
                errores.Add("El nombre es obligatorio");
            }
            else if (departamento.Nombre.Length > 100)
            {
                errores.Add("El nombre no puede exceder 100 caracteres");
            }

            if (!string.IsNullOrWhiteSpace(departamento.Descripcion) && departamento.Descripcion.Length > 500)
            {
                errores.Add("La descripción no puede exceder 500 caracteres");
            }

            return new ValidationResult
            {
                EsValido = errores.Count == 0,
                Errores = errores
            };
        }
    }
}
