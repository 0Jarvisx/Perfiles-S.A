using System.Collections.Generic;

namespace PERFILES_S.A.BLL.Validators
{
    public class ValidationResult
    {
        public bool EsValido { get; set; }
        public List<string> Errores { get; set; }

        public ValidationResult()
        {
            Errores = new List<string>();
            EsValido = true;
        }

        public ValidationResult(bool esValido, List<string> errores)
        {
            EsValido = esValido;
            Errores = errores ?? new List<string>();
        }
    }
}
