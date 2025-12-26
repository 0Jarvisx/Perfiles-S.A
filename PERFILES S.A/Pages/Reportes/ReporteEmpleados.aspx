<%@ Page Title="Reporte de Empleados" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ReporteEmpleados.aspx.cs" Inherits="PERFILES_S.A.Pages.Reportes.ReporteEmpleados" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="page-header">
            <h1>Reporte de Empleados por Departamento</h1>
        </div>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Filtros del Reporte -->
        <div class="filtros-panel">
            <h5>Filtros del Reporte</h5>
            <div class="row">
                <div class="col-md-4">
                    <div class="form-group">
                        <label for="txtFechaDesde">Fecha Ingreso Desde</label>
                        <asp:TextBox ID="txtFechaDesde" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        <small class="form-text text-muted">Opcional: dejar vacío para incluir todos</small>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="form-group">
                        <label for="txtFechaHasta">Fecha Ingreso Hasta</label>
                        <asp:TextBox ID="txtFechaHasta" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        <small class="form-text text-muted">Opcional: dejar vacío para incluir todos</small>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnGenerarReporte" runat="server" Text="Generar Reporte" CssClass="btn btn-primary btn-block" OnClick="btnGenerarReporte_Click" />
                    </div>
                </div>
            </div>
        </div>

        <!-- Panel de Estadísticas -->
        <asp:Panel ID="pnlEstadisticas" runat="server" Visible="false">
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="dashboard-card">
                        <div class="text-center">
                            <div class="dashboard-icon">👥</div>
                            <h5 class="dashboard-title">Total Empleados</h5>
                            <div class="dashboard-value">
                                <asp:Label ID="lblTotalEmpleados" runat="server" Text="0"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <div class="text-center">
                            <div class="dashboard-icon">✓</div>
                            <h5 class="dashboard-title">Activos</h5>
                            <div class="dashboard-value">
                                <asp:Label ID="lblEmpleadosActivos" runat="server" Text="0"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <div class="text-center">
                            <div class="dashboard-icon">❌</div>
                            <h5 class="dashboard-title">Inactivos</h5>
                            <div class="dashboard-value">
                                <asp:Label ID="lblEmpleadosInactivos" runat="server" Text="0"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="dashboard-card">
                        <div class="text-center">
                            <div class="dashboard-icon">🏢</div>
                            <h5 class="dashboard-title">Departamentos</h5>
                            <div class="dashboard-value">
                                <asp:Label ID="lblTotalDepartamentos" runat="server" Text="0"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </asp:Panel>

        <!-- GridView del Reporte -->
        <asp:Panel ID="pnlReporte" runat="server" Visible="false">
            <div class="grid-container">
                <div class="mb-3">
                    <asp:Button ID="btnExportar" runat="server" Text="📥 Exportar a Excel" CssClass="btn btn-success" Visible="false" />
                    <asp:Button ID="btnImprimir" runat="server" Text="🖨️ Imprimir" CssClass="btn btn-secondary" OnClientClick="imprimirReporte(); return false;" />
                </div>

                <asp:GridView ID="gvReporte" runat="server"
                    CssClass="table table-striped table-bordered"
                    AutoGenerateColumns="False"
                    EmptyDataText="No hay empleados que cumplan con los criterios de búsqueda"
                    ShowHeaderWhenEmpty="True">
                    <Columns>
                        <asp:BoundField DataField="DepartamentoNombre" HeaderText="Departamento" ItemStyle-Font-Bold="true" ItemStyle-BackColor="#f0f8ff" />
                        <asp:BoundField DataField="Nombres" HeaderText="Nombre Completo" />
                        <asp:BoundField DataField="DPI" HeaderText="DPI" ItemStyle-Width="120px" />

                        <asp:TemplateField HeaderText="Sexo" ItemStyle-CssClass="text-center" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <%# Eval("Sexo").ToString() == "M" ? "Masculino" : "Femenino" %>
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:TemplateField HeaderText="Edad" ItemStyle-CssClass="text-center" ItemStyle-Width="80px">
                            <ItemTemplate>
                                <%# Eval("Edad") %> años
                            </ItemTemplate>
                        </asp:TemplateField>

                        <asp:BoundField DataField="FechaIngreso" HeaderText="Fecha Ingreso" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-Width="110px" />

                        <asp:BoundField DataField="TiempoLaborando" HeaderText="Tiempo Laborando" ItemStyle-Width="180px" />

                        <asp:TemplateField HeaderText="Estado" ItemStyle-CssClass="text-center" ItemStyle-Width="90px">
                            <ItemTemplate>
                                <span class='<%# Convert.ToBoolean(Eval("Estado")) ? "badge-activo" : "badge-inactivo" %>'>
                                    <%# Convert.ToBoolean(Eval("Estado")) ? "Activo" : "Inactivo" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlSinDatos" runat="server" Visible="false" CssClass="alert alert-info mt-4">
            <h5>ℹ️ Sin resultados</h5>
            <p>No hay empleados registrados que cumplan con los criterios seleccionados. Intente ajustar los filtros o generar el reporte sin filtros de fecha.</p>
        </asp:Panel>
    </main>

    <script type="text/javascript">
        function imprimirReporte() {
     
            var fecha = new Date();
            var fechaFormateada = fecha.getDate() + '/' + (fecha.getMonth() + 1) + '/' + fecha.getFullYear();

            var totalEmpleados = document.getElementById('MainContent_lblTotalEmpleados') ?
                document.getElementById('MainContent_lblTotalEmpleados').innerText : '0';
            var empleadosActivos = document.getElementById('MainContent_lblEmpleadosActivos') ?
                document.getElementById('MainContent_lblEmpleadosActivos').innerText : '0';
            var totalDepartamentos = document.getElementById('MainContent_lblTotalDepartamentos') ?
                document.getElementById('MainContent_lblTotalDepartamentos').innerText : '0';

            var tabla = document.getElementById('MainContent_gvReporte').cloneNode(true);

            var ventanaImpresion = window.open('', '_blank', 'width=900,height=650');

            ventanaImpresion.document.write('<html><head><title>Reporte de Empleados</title>');
            ventanaImpresion.document.write('<style>');
            ventanaImpresion.document.write('@page { size: landscape; margin: 1cm; }');
            ventanaImpresion.document.write('body { font-family: Arial, sans-serif; font-size: 11pt; }');
            ventanaImpresion.document.write('.header { text-align: center; margin-bottom: 20px; }');
            ventanaImpresion.document.write('.header h1 { margin: 0; font-size: 18pt; color: #0066cc; }');
            ventanaImpresion.document.write('.header p { margin: 5px 0; font-size: 10pt; color: #666; }');
            ventanaImpresion.document.write('.stats { display: flex; justify-content: space-around; margin-bottom: 20px; }');
            ventanaImpresion.document.write('.stat-box { text-align: center; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }');
            ventanaImpresion.document.write('.stat-box .value { font-size: 16pt; font-weight: bold; color: #0066cc; }');
            ventanaImpresion.document.write('.stat-box .label { font-size: 9pt; color: #666; }');
            ventanaImpresion.document.write('table { width: 100%; border-collapse: collapse; margin-top: 10px; }');
            ventanaImpresion.document.write('th { background-color: #0066cc !important; color: white !important; padding: 8px; text-align: left; font-size: 10pt; border: 1px solid #ddd; }');
            ventanaImpresion.document.write('td { padding: 6px 8px; border: 1px solid #ddd; font-size: 9pt; }');
            ventanaImpresion.document.write('tr:nth-child(even) { background-color: #f9f9f9; }');
            ventanaImpresion.document.write('.badge-activo { background-color: #28a745; color: white; padding: 3px 8px; border-radius: 3px; font-size: 8pt; }');
            ventanaImpresion.document.write('.badge-inactivo { background-color: #dc3545; color: white; padding: 3px 8px; border-radius: 3px; font-size: 8pt; }');
            ventanaImpresion.document.write('@media print { .no-print { display: none; } }');
            ventanaImpresion.document.write('</style>');
            ventanaImpresion.document.write('</head><body>');

            ventanaImpresion.document.write('<div class="header">');
            ventanaImpresion.document.write('<h1>PERFILES S.A.</h1>');
            ventanaImpresion.document.write('<h2>Reporte de Empleados por Departamento</h2>');
            ventanaImpresion.document.write('<p>Fecha de generación: ' + fechaFormateada + '</p>');
            ventanaImpresion.document.write('</div>');

            ventanaImpresion.document.write('<div class="stats">');
            ventanaImpresion.document.write('<div class="stat-box"><div class="value">' + totalEmpleados + '</div><div class="label">Total Empleados</div></div>');
            ventanaImpresion.document.write('<div class="stat-box"><div class="value">' + empleadosActivos + '</div><div class="label">Empleados Activos</div></div>');
            ventanaImpresion.document.write('<div class="stat-box"><div class="value">' + totalDepartamentos + '</div><div class="label">Departamentos</div></div>');
            ventanaImpresion.document.write('</div>');

            ventanaImpresion.document.write(tabla.outerHTML);

            ventanaImpresion.document.write('</body></html>');
            ventanaImpresion.document.close();

            setTimeout(function() {
                ventanaImpresion.focus();
                ventanaImpresion.print();
                ventanaImpresion.close();
            }, 250);
        }
    </script>

</asp:Content>
