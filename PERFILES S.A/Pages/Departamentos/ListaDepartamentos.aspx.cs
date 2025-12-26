using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using PERFILES_S.A.BLL.Services;
using PERFILES_S.A.Utilities;

namespace PERFILES_S.A.Pages.Departamentos
{
    public partial class ListaDepartamentos : Page
    {
        private readonly DepartamentoService _departamentoService;

        public ListaDepartamentos()
        {
            _departamentoService = new DepartamentoService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarDepartamentos();
                VerificarMensaje();
            }
        }

        private void CargarDepartamentos()
        {
            try
            {
                var departamentos = _departamentoService.ObtenerTodos().ToList();
                gvDepartamentos.DataSource = departamentos;
                gvDepartamentos.DataBind();
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al cargar departamentos: {ex.Message}", "danger");
            }
        }

        protected void gvDepartamentos_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvDepartamentos.PageIndex = e.NewPageIndex;
            CargarDepartamentos();
        }

        protected void gvDepartamentos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            try
            {
                if (e.CommandName == "Editar")
                {
                    int departamentoId = Convert.ToInt32(e.CommandArgument);
                    Response.Redirect($"~/Pages/Departamentos/EditarDepartamento.aspx?id={departamentoId}");
                }
                else if (e.CommandName == "CambiarEstado")
                {
                    string[] args = e.CommandArgument.ToString().Split(',');
                    int departamentoId = Convert.ToInt32(args[0]);
                    bool estadoActual = Convert.ToBoolean(args[1]);

                    _departamentoService.CambiarEstado(departamentoId, !estadoActual);

                    string mensaje = !estadoActual
                        ? Constants.MensajeExitoCambiarEstado
                        : "Departamento y sus empleados desactivados exitosamente";

                    Session["MensajeExito"] = mensaje;
                    Response.Redirect(Request.RawUrl);
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error: {ex.Message}", "danger");
            }
        }

        protected void btnNuevo_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Departamentos/EditarDepartamento.aspx");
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
