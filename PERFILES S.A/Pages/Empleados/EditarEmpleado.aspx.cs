using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using PERFILES_S.A.BLL.Services;
using PERFILES_S.A.Models.DTOs;
using PERFILES_S.A.Utilities;

namespace PERFILES_S.A.Pages.Empleados
{
    public partial class EditarEmpleado : Page
    {
        private readonly DepartamentoService _departamentoService;
        private readonly EmpleadoService _empleadoService;

        public EditarEmpleado()
        {
            _departamentoService = new DepartamentoService();
            _empleadoService = new EmpleadoService();
        }

        private int? EmpleadoId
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

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ConfigurarFormulario();
                CargarDepartamentos();
                if (EmpleadoId.HasValue)
                {
                    CargarEmpleado();
                }
            }
        }

        private void ConfigurarFormulario()
        {
            if (EmpleadoId.HasValue)
            {
                lblTitulo.Text = "Editar Empleado";
                divEstado.Visible = true;
            }
            else
            {
                lblTitulo.Text = "Nuevo Empleado";
                divEstado.Visible = false;
            }
        }

        private void CargarDepartamentos()
        {
            try
            {
                var departamentos = _departamentoService.ObtenerActivos().ToList();

                ddlDepartamento.DataSource = departamentos;
                ddlDepartamento.DataTextField = "Nombre";
                ddlDepartamento.DataValueField = "DepartamentoID";
                ddlDepartamento.DataBind();
                ddlDepartamento.Items.Insert(0, new ListItem("-- Seleccione --", "0"));
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al cargar departamentos: {ex.Message}", "danger");
            }
        }

        private void CargarEmpleado()
        {
            try
            {
                var empleado = _empleadoService.ObtenerPorId(EmpleadoId.Value);

                if (empleado != null)
                {
                    txtNombres.Text = empleado.Nombres;
                    txtDPI.Text = empleado.DPI;
                    txtFechaNacimiento.Text = empleado.FechaNacimiento.ToString("yyyy-MM-dd");
                    ddlSexo.SelectedValue = empleado.Sexo;
                    txtFechaIngreso.Text = empleado.FechaIngreso.ToString("yyyy-MM-dd");
                    txtDireccion.Text = empleado.Direccion;
                    txtNIT.Text = empleado.NIT;
                    ddlDepartamento.SelectedValue = empleado.DepartamentoID.ToString();
                    chkEstado.Checked = empleado.Estado;
                }
                else
                {
                    Session["MensajeError"] = Constants.MensajeErrorNoEncontrado;
                    Response.Redirect("~/Pages/Empleados/ListaEmpleados.aspx");
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al cargar empleado: {ex.Message}", "danger");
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
                var dto = new EmpleadoDTO
                {
                    Nombres = txtNombres.Text.Trim(),
                    DPI = txtDPI.Text.Trim(),
                    FechaNacimiento = DateTime.Parse(txtFechaNacimiento.Text),
                    Sexo = ddlSexo.SelectedValue,
                    FechaIngreso = DateTime.Parse(txtFechaIngreso.Text),
                    Direccion = txtDireccion.Text.Trim(),
                    NIT = txtNIT.Text.Trim(),
                    DepartamentoID = int.Parse(ddlDepartamento.SelectedValue),
                    Estado = EmpleadoId.HasValue ? chkEstado.Checked : true
                };

                if (EmpleadoId.HasValue)
                {
                    // Actualizar
                    dto.EmpleadoID = EmpleadoId.Value;
                    _empleadoService.Actualizar(EmpleadoId.Value, dto);
                    Session["MensajeExito"] = Constants.MensajeExitoActualizar;
                }
                else
                {
                    // Crear
                    _empleadoService.Crear(dto);
                    Session["MensajeExito"] = Constants.MensajeExitoCrear;
                }

                Response.Redirect("~/Pages/Empleados/ListaEmpleados.aspx");
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al guardar: {ex.Message}", "danger");
            }
        }

        protected void btnCancelar_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Empleados/ListaEmpleados.aspx");
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            lblMensaje.Text = mensaje;
            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
