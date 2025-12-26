<%@ Page Title="Departamentos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListaDepartamentos.aspx.cs" Inherits="PERFILES_S.A.Pages.Departamentos.ListaDepartamentos" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="page-header">
            <h1>Gestión de Departamentos</h1>
            <asp:Button ID="btnNuevo" runat="server" Text="➕ Nuevo Departamento" CssClass="btn btn-primary" OnClick="btnNuevo_Click" />
        </div>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </asp:Panel>

        <div class="grid-container">
            <asp:GridView ID="gvDepartamentos" runat="server"
                CssClass="table table-striped table-hover"
                AutoGenerateColumns="False"
                AllowPaging="True"
                PageSize="10"
                EmptyDataText="No hay departamentos registrados"
                OnPageIndexChanging="gvDepartamentos_PageIndexChanging"
                OnRowCommand="gvDepartamentos_RowCommand"
                DataKeyNames="DepartamentoID">
                <Columns>
                    <asp:BoundField DataField="DepartamentoID" HeaderText="ID" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="80px" />
                    <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                    <asp:BoundField DataField="Descripcion" HeaderText="Descripción" />

                    <asp:TemplateField HeaderText="Cant. Empleados" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="120px">
                        <ItemTemplate>
                            <asp:HyperLink ID="lnkEmpleados" runat="server"
                                NavigateUrl='<%# "~/Pages/Empleados/ListaEmpleados.aspx?departamentoId=" + Eval("DepartamentoID") %>'
                                Text='<%# Eval("CantidadEmpleados") %>'
                                CssClass='<%# Convert.ToInt32(Eval("CantidadEmpleados")) > 0 ? "btn btn-sm btn-info" : "text-muted" %>'
                                ToolTip='<%# Convert.ToInt32(Eval("CantidadEmpleados")) > 0 ? "Ver empleados del departamento" : "Sin empleados" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Estado" ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" ItemStyle-Width="100px">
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
                                CommandArgument='<%# Eval("DepartamentoID") %>' />

                            <asp:Button ID="btnCambiarEstado" runat="server"
                                Text='<%# Convert.ToBoolean(Eval("Estado")) ? "❌ Desactivar" : "✓ Activar" %>'
                                CssClass='<%# Convert.ToBoolean(Eval("Estado")) ? "btn btn-sm btn-eliminar" : "btn btn-sm btn-activar" %>'
                                CommandName="CambiarEstado"
                                CommandArgument='<%# Eval("DepartamentoID") + "," + Eval("Estado") + "," + Eval("CantidadEmpleados") %>'
                                OnClientClick='<%# Convert.ToBoolean(Eval("Estado")) && Convert.ToInt32(Eval("CantidadEmpleados")) > 0 ? "return confirmarDesactivacion(" + Eval("CantidadEmpleados") + ");" : "return confirmarActivacion();" %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <PagerStyle CssClass="pagination-ys" />
            </asp:GridView>
        </div>
    </main>

    <script type="text/javascript">
        function confirmarDesactivacion(cantidadEmpleados) {
            if (cantidadEmpleados > 0) {
                return confirm('Este departamento tiene ' + cantidadEmpleados + ' empleado(s) asignado(s).\n\n' +
                    'Al desactivar el departamento, TODOS los empleados asociados también serán desactivados.\n\n' +
                    '¿Está seguro de continuar?');
            }
            return confirm('¿Está seguro de desactivar este departamento?');
        }

        function confirmarActivacion() {
            return confirm('¿Está seguro de activar este departamento?');
        }
    </script>

</asp:Content>
