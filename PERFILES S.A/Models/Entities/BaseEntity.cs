using System;

namespace PERFILES_S.A.Models.Entities
{
    public abstract class BaseEntity
    {
        private int _id;
        private bool _estado;
        private DateTime _fechaCreacion;
        private DateTime? _fechaModificacion;

        public int Id
        {
            get { return _id; }
            set { _id = value; }
        }

        public bool Estado
        {
            get { return _estado; }
            set { _estado = value; }
        }

        public DateTime FechaCreacion
        {
            get { return _fechaCreacion; }
            set { _fechaCreacion = value; }
        }

        public DateTime? FechaModificacion
        {
            get { return _fechaModificacion; }
            set { _fechaModificacion = value; }
        }

        protected BaseEntity()
        {
            _estado = true;
            _fechaCreacion = DateTime.Now;
            _fechaModificacion = null;
        }

        public virtual bool EsValido()
        {
            return _id >= 0;
        }

        public string ObtenerEstadoTexto()
        {
            return _estado ? "Activo" : "Inactivo";
        }
    }
}
