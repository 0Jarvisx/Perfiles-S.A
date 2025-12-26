<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PERFILES_S.A._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <h1>Dashboard - Sistema de Gestión de Empleados</h1>

        <div class="row">
            <!-- Tarjeta Total Empleados -->
            <div class="col-md-4">
                <div class="dashboard-card">
                    <div class="text-center">
                        <div class="dashboard-icon">&#128101;</div>
                        <h3 class="dashboard-title">Total Empleados</h3>
                        <div class="dashboard-value">
                            <asp:Label ID="lblTotalEmpleados" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tarjeta Empleados Activos -->
            <div class="col-md-4">
                <div class="dashboard-card">
                    <div class="text-center">
                        <div class="dashboard-icon">&#10004;</div>
                        <h3 class="dashboard-title">Empleados Activos</h3>
                        <div class="dashboard-value">
                            <asp:Label ID="lblEmpleadosActivos" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Tarjeta Total Departamentos -->
            <div class="col-md-4">
                <div class="dashboard-card">
                    <div class="text-center">
                        <div class="dashboard-icon">&#127970;</div>
                        <h3 class="dashboard-title">Departamentos</h3>
                        <div class="dashboard-value">
                            <asp:Label ID="lblTotalDepartamentos" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row mt-custom">
            <div class="col-md-12">
                <h3 class="text-primary-custom">Acceso Rápido</h3>
                <div class="btn-group">
                    <asp:HyperLink ID="lnkNuevoEmpleado" runat="server" NavigateUrl="~/Pages/Empleados/ListaEmpleados" CssClass="btn btn-primary">
                        + Empleados
                    </asp:HyperLink>
                    <asp:HyperLink ID="lnkNuevoDepartamento" runat="server" NavigateUrl="~/Pages/Departamentos/ListaDepartamentos" CssClass="btn btn-secondary">
                        Departamentos
                    </asp:HyperLink>
                    <asp:HyperLink ID="lnkReportes" runat="server" NavigateUrl="~/Pages/Reportes/ReporteEmpleados" CssClass="btn btn-info">
                        Reportes
                    </asp:HyperLink>
                </div>
            </div>
        </div>

        <div class="row mt-custom">
            <div class="col-md-12">
                <h3 class="text-primary-custom">Empleados Recientes</h3>
                <asp:GridView ID="gvEmpleadosRecientes" runat="server"
                    CssClass="table table-striped table-empleados"
                    AutoGenerateColumns="False"
                    EmptyDataText="No hay empleados registrados">
                    <Columns>
                        <asp:BoundField DataField="Nombres" HeaderText="Nombre" />
                        <asp:BoundField DataField="DepartamentoNombre" HeaderText="Departamento" />
                        <asp:BoundField DataField="FechaIngreso" HeaderText="Fecha Ingreso" DataFormatString="{0:dd/MM/yyyy}" />
                        <asp:TemplateField HeaderText="Estado">
                            <ItemTemplate>
                                <span class='<%# Convert.ToBoolean(Eval("Estado")) ? "badge-activo" : "badge-inactivo" %>'>
                                    <%# Convert.ToBoolean(Eval("Estado")) ? "Activo" : "Inactivo" %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

    </main>

</asp:Content>
