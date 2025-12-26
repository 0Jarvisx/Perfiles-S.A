using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using PERFILES_S.A.BLL.Services;

namespace PERFILES_S.A
{
    public partial class _Default : Page
    {
        private readonly EmpleadoService _empleadoService;
        private readonly DepartamentoService _departamentoService;
         
        public _Default()
        {
            _empleadoService = new EmpleadoService();
            _departamentoService = new DepartamentoService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarEstadisticas();
                CargarEmpleadosRecientes();
            }
        }

        private void CargarEstadisticas()
        {
            try
            {
                // Total de empleados
                var empleados = _empleadoService.ObtenerTodos().ToList();
                lblTotalEmpleados.Text = empleados.Count.ToString();

                // Empleados activos
                lblEmpleadosActivos.Text = empleados.Count(e => e.Estado).ToString();

                // Total departamentos
                var departamentos = _departamentoService.ObtenerTodos().ToList();
                lblTotalDepartamentos.Text = departamentos.Count.ToString();
            }
            catch (Exception ex)
            {
                lblTotalEmpleados.Text = "ERROR";
                lblEmpleadosActivos.Text = "ERROR";
                lblTotalDepartamentos.Text = "ERROR";
                System.Diagnostics.Debug.WriteLine($"Error al cargar estadísticas: {ex.Message}");
            }
        }

        private void CargarEmpleadosRecientes()
        {
            try
            {
                var empleados = _empleadoService.ObtenerTodos()
                    .OrderByDescending(e => e.EmpleadoID)
                    .Take(5)
                    .ToList();

                gvEmpleadosRecientes.DataSource = empleados;
                gvEmpleadosRecientes.DataBind();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error al cargar empleados recientes: {ex.Message}");
                Response.Write($"<div class='alert alert-danger'>Error al cargar empleados recientes: {ex.Message}<br/>Detalle: {ex.StackTrace}</div>");
            }
        }
    }
}