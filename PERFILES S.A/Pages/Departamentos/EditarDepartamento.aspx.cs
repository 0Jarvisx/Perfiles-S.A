using System;
using System.Linq;
using System.Web.UI;
using PERFILES_S.A.BLL.Services;
using PERFILES_S.A.Models.DTOs;
using PERFILES_S.A.Utilities;

namespace PERFILES_S.A.Pages.Departamentos
{
    public partial class EditarDepartamento : Page
    {
        private readonly DepartamentoService _departamentoService;
        private readonly EmpleadoService _empleadoService;
        private int? DepartamentoId
        {
            get
            {
                if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int id))
                {
                    return id;
                }
                return null;
            }
        }

        public EditarDepartamento()
        {
            _departamentoService = new DepartamentoService();
            _empleadoService = new EmpleadoService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ConfigurarFormulario();
                if (DepartamentoId.HasValue)
                {
                    CargarDepartamento();
                }
            }
        }

        private void ConfigurarFormulario()
        {
            if (DepartamentoId.HasValue)
            {
                lblTitulo.Text = "Editar Departamento";
                divEstado.Visible = true;
                divInfoEmpleados.Visible = true;
            }
            else
            {
                lblTitulo.Text = "Nuevo Departamento";
                divEstado.Visible = false;
                divInfoEmpleados.Visible = false;
            }
        }

        private void CargarDepartamento()
        {
            try
            {
                var departamento = _departamentoService.ObtenerPorId(DepartamentoId.Value);
                if (departamento == null)
                {
                    Session["MensajeError"] = Constants.MensajeErrorNoEncontrado;
                    Response.Redirect("~/Pages/Departamentos/ListaDepartamentos.aspx");
                    return;
                }

                txtNombre.Text = departamento.Nombre;
                txtDescripcion.Text = departamento.Descripcion;
                chkEstado.Checked = departamento.Estado;

                // Cargar cantidad de empleados
                var empleados = _empleadoService.ObtenerPorDepartamento(DepartamentoId.Value);
                lblCantidadEmpleados.Text = empleados.Count().ToString();
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al cargar el departamento: {ex.Message}", "danger");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                var dto = new DepartamentoDTO
                {
                    Nombre = txtNombre.Text.Trim(),
                    Descripcion = txtDescripcion.Text.Trim(),
                    Estado = DepartamentoId.HasValue ? chkEstado.Checked : true
                };

                if (DepartamentoId.HasValue)
                {
                    dto.DepartamentoID = DepartamentoId.Value;
                    _departamentoService.Actualizar(DepartamentoId.Value, dto);
                    Session["MensajeExito"] = Constants.MensajeExitoActualizar;
                }
                else
                {
                    _departamentoService.Crear(dto);
                    Session["MensajeExito"] = Constants.MensajeExitoCrear;
                }

                Response.Redirect("~/Pages/Departamentos/ListaDepartamentos.aspx");
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al guardar: {ex.Message}", "danger");
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Departamentos/ListaDepartamentos.aspx");
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            lblMensaje.Text = mensaje;
            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
