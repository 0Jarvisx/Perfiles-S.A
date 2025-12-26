using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using PERFILES_S.A.BLL.Services;

namespace PERFILES_S.A.Pages.Empleados
{
    public partial class ListaEmpleados : Page
    {
        private readonly DepartamentoService _departamentoService;
        private readonly EmpleadoService _empleadoService;

        public ListaEmpleados()
        {
            _departamentoService = new DepartamentoService();
            _empleadoService = new EmpleadoService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarDepartamentos();

                // Si viene el parámetro departamentoId, seleccionarlo automáticamente
                if (!string.IsNullOrEmpty(Request.QueryString["departamentoId"]))
                {
                    string deptId = Request.QueryString["departamentoId"];
                    if (ddlDepartamento.Items.FindByValue(deptId) != null)
                    {
                        ddlDepartamento.SelectedValue = deptId;
                    }
                }

                CargarEmpleados();
                VerificarMensaje();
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
                ddlDepartamento.Items.Insert(0, new ListItem("-- Todos --", "0"));
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al cargar departamentos: {ex.Message}", "danger");
            }
        }

        private void CargarEmpleados()
        {
            try
            {
                // Obtener valores de filtros
                int? departamentoId = null;
                if (ddlDepartamento.SelectedValue != "0")
                {
                    departamentoId = Convert.ToInt32(ddlDepartamento.SelectedValue);
                }

                bool? estado = null;
                if (ddlEstado.SelectedValue != "-1")
                {
                    estado = ddlEstado.SelectedValue == "1";
                }

                DateTime? fechaDesde = null;
                if (!string.IsNullOrEmpty(txtFechaDesde.Text))
                {
                    fechaDesde = DateTime.Parse(txtFechaDesde.Text);
                }

                DateTime? fechaHasta = null;
                if (!string.IsNullOrEmpty(txtFechaHasta.Text))
                {
                    fechaHasta = DateTime.Parse(txtFechaHasta.Text);
                }

                // Obtener empleados con filtros
                var empleados = _empleadoService.ObtenerPorFiltros(departamentoId, estado, fechaDesde, fechaHasta).ToList();

                gvEmpleados.DataSource = empleados;
                gvEmpleados.DataBind();
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al cargar empleados: {ex.Message}", "danger");
            }
        }

        protected void gvEmpleados_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvEmpleados.PageIndex = e.NewPageIndex;
            CargarEmpleados();
        }

        protected void gvEmpleados_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Editar")
                {
                    int empleadoId = Convert.ToInt32(e.CommandArgument);
                    Response.Redirect($"~/Pages/Empleados/EditarEmpleado.aspx?id={empleadoId}");
                }
                else if (e.CommandName == "CambiarEstado")
                {
                    string[] args = e.CommandArgument.ToString().Split(',');
                    int empleadoId = Convert.ToInt32(args[0]);
                    bool estadoActual = Convert.ToBoolean(args[1]);

                    bool nuevoEstado = !estadoActual;
                    _empleadoService.CambiarEstado(empleadoId, nuevoEstado);

                    if (nuevoEstado)
                    {
                        Session["MensajeExito"] = "Empleado activado exitosamente";
                    }
                    else
                    {
                        Session["MensajeExito"] = "Empleado desactivado exitosamente";
                    }

                    Response.Redirect(Request.RawUrl);
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error: {ex.Message}", "danger");
            }
        }

        protected void btnFiltrar_Click(object sender, EventArgs e)
        {
            gvEmpleados.PageIndex = 0;
            CargarEmpleados();
        }

        protected void btnNuevo_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Empleados/EditarEmpleado.aspx");
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            lblMensaje.Text = mensaje;
            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }

        private void VerificarMensaje()
        {
            if (Session["MensajeExito"] != null)
            {
                MostrarMensaje(Session["MensajeExito"].ToString(), "success");
                Session.Remove("MensajeExito");
            }
            else if (Session["MensajeError"] != null)
            {
                MostrarMensaje(Session["MensajeError"].ToString(), "danger");
                Session.Remove("MensajeError");
            }
        }
    }
}
