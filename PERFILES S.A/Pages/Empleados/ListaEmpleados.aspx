<%@ Page Title="Empleados" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListaEmpleados.aspx.cs" Inherits="PERFILES_S.A.Pages.Empleados.ListaEmpleados" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="page-header">
            <h1>Gestión de Empleados</h1>
            <asp:Button ID="btnNuevo" runat="server" Text="➕ Nuevo Empleado" CssClass="btn btn-primary" OnClick="btnNuevo_Click" />
        </div>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Filtros -->
        <div class="filtros-panel">
            <h5>Filtros</h5>
            <div class="row">
                <div class="col-md-3">
                    <div class="form-group">
                        <label for="ddlDepartamento">Departamento</label>
                        <asp:DropDownList ID="ddlDepartamento" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0" Text="-- Todos --"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="col-md-2">
                    <div class="form-group">
                        <label for="ddlEstado">Estado</label>
                        <asp:DropDownList ID="ddlEstado" runat="server" CssClass="form-control">
                            <asp:ListItem Value="-1" Text="-- Todos --" Selected="True"></asp:ListItem>
                            <asp:ListItem Value="1" Text="Activos"></asp:ListItem>
                            <asp:ListItem Value="0" Text="Inactivos"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="form-group">
                        <label for="txtFechaDesde">Fecha Ingreso Desde</label>
                        <asp:TextBox ID="txtFechaDesde" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>

                <div class="col-md-3">
                    <div class="form-group">
                        <label for="txtFechaHasta">Fecha Ingreso Hasta</label>
                        <asp:TextBox ID="txtFechaHasta" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>

                <div class="col-md-1">
                    <div class="form-group">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnFiltrar" runat="server" Text="🔍 Filtrar" CssClass="btn btn-secondary btn-block" OnClick="btnFiltrar_Click" />
                    </div>
                </div>
            </div>
        </div>

        <div class="grid-container">
            <asp:GridView ID="gvEmpleados" runat="server"
                CssClass="table table-striped table-hover"
                AutoGenerateColumns="False"
                AllowPaging="True"
                PageSize="10"
                EmptyDataText="No hay empleados registrados"
                OnPageIndexChanging="gvEmpleados_PageIndexChanging"
                OnRowCommand="gvEmpleados_RowCommand"
                DataKeyNames="EmpleadoID">
                <Columns>
                    <asp:BoundField DataField="EmpleadoID" HeaderText="ID" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="60px" />
                    <asp:BoundField DataField="Nombres" HeaderText="Nombre Completo" />
                    <asp:BoundField DataField="DPI" HeaderText="DPI" ItemStyle-Width="120px" />

                    <asp:TemplateField HeaderText="Edad" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="80px">
                        <ItemTemplate>
                            <%# Eval("Edad") %> años
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="DepartamentoNombre" HeaderText="Departamento" />

                    <asp:BoundField DataField="FechaIngreso" HeaderText="Fecha Ingreso" DataFormatString="{0:dd/MM/yyyy}" ItemStyle-Width="110px" />

                    <asp:TemplateField HeaderText="Estado" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="90px">
                        <ItemTemplate>
                            <span class='<%# Convert.ToBoolean(Eval("Estado")) ? "badge-activo" : "badge-inactivo" %>'>
                                <%# Convert.ToBoolean(Eval("Estado")) ? "Activo" : "Inactivo" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Acciones" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="200px">
                        <ItemTemplate>
                            <asp:Button ID="btnEditar" runat="server"
                                Text="✏️ Editar"
                                CssClass="btn btn-sm btn-editar"
                                CommandName="Editar"
                                CommandArgument='<%# Eval("EmpleadoID") %>' />

                            <asp:Button ID="btnCambiarEstado" runat="server"
                                Text='<%# Convert.ToBoolean(Eval("Estado")) ? "❌ Desactivar" : "✓ Activar" %>'
                                CssClass='<%# Convert.ToBoolean(Eval("Estado")) ? "btn btn-sm btn-eliminar" : "btn btn-sm btn-activar" %>'
                                CommandName="CambiarEstado"
                                CommandArgument='<%# Eval("EmpleadoID") + "," + Eval("Estado") %>'
                                OnClientClick='<%# Convert.ToBoolean(Eval("Estado")) ? "return confirm(\"¿Está seguro de desactivar este empleado?\");" : "return confirm(\"¿Está seguro de activar este empleado?\");" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <PagerStyle CssClass="pagination-ys" />
            </asp:GridView>
        </div>
    </main>

</asp:Content>
