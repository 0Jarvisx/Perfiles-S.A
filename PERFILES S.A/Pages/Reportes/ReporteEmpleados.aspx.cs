using System;
using System.Linq;
using System.Web.UI;
using PERFILES_S.A.BLL.Services;

namespace PERFILES_S.A.Pages.Reportes
{
    public partial class ReporteEmpleados : Page
    {
        private readonly ReporteService _reporteService;
        private readonly EmpleadoService _empleadoService;
        private readonly DepartamentoService _departamentoService;

        public ReporteEmpleados()
        {
            _reporteService = new ReporteService();
            _empleadoService = new EmpleadoService();
            _departamentoService = new DepartamentoService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Establecer fecha por defecto (último mes)
                txtFechaHasta.Text = DateTime.Now.ToString("yyyy-MM-dd");
                txtFechaDesde.Text = DateTime.Now.AddMonths(-1).ToString("yyyy-MM-dd");
            }
        }

        protected void btnGenerarReporte_Click(object sender, EventArgs e)
        {
            try
            {
                DateTime? fechaDesde = null;
                DateTime? fechaHasta = null;

                // Validar y parsear fechas
                if (!string.IsNullOrEmpty(txtFechaDesde.Text))
                {
                    fechaDesde = DateTime.Parse(txtFechaDesde.Text);
                }

                if (!string.IsNullOrEmpty(txtFechaHasta.Text))
                {
                    fechaHasta = DateTime.Parse(txtFechaHasta.Text);
                }

                // Validar que la fecha desde no sea mayor que fecha hasta
                if (fechaDesde.HasValue && fechaHasta.HasValue && fechaDesde.Value > fechaHasta.Value)
                {
                    MostrarMensaje("La fecha inicial no puede ser mayor que la fecha final", "warning");
                    return;
                }

                // Obtener datos del reporte
                var empleados = _reporteService.ObtenerReportePorDepartamento(fechaDesde, fechaHasta).ToList();

                if (empleados.Any())
                {
                    // Ordenar por departamento y nombre
                    var empleadosOrdenados = empleados
                        .OrderBy(emp => emp.DepartamentoNombre)
                        .ThenBy(emp => emp.Nombres)
                        .ToList();

                    gvReporte.DataSource = empleadosOrdenados;
                    gvReporte.DataBind();

                    // Calcular estadísticas
                    lblTotalEmpleados.Text = empleados.Count.ToString();
                    lblEmpleadosActivos.Text = empleados.Count(emp => emp.Estado).ToString();
                    lblEmpleadosInactivos.Text = empleados.Count(emp => !emp.Estado).ToString();
                    lblTotalDepartamentos.Text = empleados.Select(emp => emp.DepartamentoNombre).Distinct().Count().ToString();

                    // Mostrar paneles
                    pnlEstadisticas.Visible = true;
                    pnlReporte.Visible = true;
                    pnlSinDatos.Visible = false;
                    pnlMensaje.Visible = false;
                }
                else
                {
                    // No hay datos
                    pnlEstadisticas.Visible = false;
                    pnlReporte.Visible = false;
                    pnlSinDatos.Visible = true;
                    pnlMensaje.Visible = false;
                }
            }
            catch (Exception ex)
            {
                MostrarMensaje($"Error al generar el reporte: {ex.Message}", "danger");
                pnlEstadisticas.Visible = false;
                pnlReporte.Visible = false;
                pnlSinDatos.Visible = false;
            }
        }

        private void MostrarMensaje(string mensaje, string tipo)
        {
            lblMensaje.Text = mensaje;
            pnlMensaje.Visible = true;
            pnlMensaje.CssClass = $"alert alert-{tipo}";
        }
    }
}
