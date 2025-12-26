<%@ Page Title="Editar Empleado" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EditarEmpleado.aspx.cs" Inherits="PERFILES_S.A.Pages.Empleados.EditarEmpleado" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="page-header">
            <h1>
                <asp:Label ID="lblTitulo" runat="server" Text="Nuevo Empleado"></asp:Label>
            </h1>
            <asp:HyperLink ID="lnkVolver" runat="server" NavigateUrl="~/Pages/Empleados/ListaEmpleados.aspx" CssClass="btn btn-secondary">
                ⬅ Volver
            </asp:HyperLink>
        </div>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </asp:Panel>

        <div class="form-container">
            <div class="row">
                <div class="col-md-6">
                    <h4>Información Personal</h4>

                    <div class="form-group">
                        <label for="txtNombres">Nombres Completos <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtNombres" runat="server" CssClass="form-control" MaxLength="200" placeholder="Ingrese nombres completos"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNombres" runat="server"
                            ControlToValidate="txtNombres"
                            ErrorMessage="Los nombres son requeridos"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label for="txtDPI">DPI (13 dígitos) <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtDPI" runat="server" CssClass="form-control" MaxLength="13" placeholder="1234567890101"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDPI" runat="server"
                            ControlToValidate="txtDPI"
                            ErrorMessage="El DPI es requerido"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revDPI" runat="server"
                            ControlToValidate="txtDPI"
                            ValidationExpression="^\d{13}$"
                            ErrorMessage="El DPI debe contener exactamente 13 dígitos"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RegularExpressionValidator>
                        <asp:CustomValidator ID="cvDPI" runat="server"
                            ControlToValidate="txtDPI"
                            ErrorMessage="Formato de DPI inválido"
                            CssClass="text-danger"
                            Display="Dynamic"
                            ClientValidationFunction="ValidarDPICustom">
                        </asp:CustomValidator>
                    </div>

                    <div class="form-group">
                        <label for="txtFechaNacimiento">Fecha de Nacimiento <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtFechaNacimiento" runat="server" CssClass="form-control" TextMode="Date" onchange="actualizarEdad('#MainContent_txtFechaNacimiento', '#spanEdad')"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFechaNacimiento" runat="server"
                            ControlToValidate="txtFechaNacimiento"
                            ErrorMessage="La fecha de nacimiento es requerida"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="cvEdadMinima" runat="server"
                            ControlToValidate="txtFechaNacimiento"
                            ErrorMessage="El empleado debe tener al menos 18 años"
                            CssClass="text-danger"
                            Display="Dynamic"
                            ClientValidationFunction="ValidarEdadMinimaCustom">
                        </asp:CustomValidator>
                        <div class="campo-calculado">
                            <strong>Edad:</strong> <span id="spanEdad">-- años</span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ddlSexo">Sexo <span class="text-danger">*</span></label>
                        <asp:DropDownList ID="ddlSexo" runat="server" CssClass="form-control">
                            <asp:ListItem Value="" Text="-- Seleccione --"></asp:ListItem>
                            <asp:ListItem Value="M" Text="Masculino"></asp:ListItem>
                            <asp:ListItem Value="F" Text="Femenino"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvSexo" runat="server"
                            ControlToValidate="ddlSexo"
                            InitialValue=""
                            ErrorMessage="El sexo es requerido"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label for="txtNIT">NIT (opcional)</label>
                        <asp:TextBox ID="txtNIT" runat="server" CssClass="form-control" MaxLength="12" placeholder="12345678-9"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revNIT" runat="server"
                            ControlToValidate="txtNIT"
                            ValidationExpression="^\d{7,8}-?\d?$"
                            ErrorMessage="Formato de NIT inválido (ej: 12345678-9)"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RegularExpressionValidator>
                    </div>
                </div>

                <div class="col-md-6">
                    <h4>Información Laboral</h4>

                    <div class="form-group">
                        <label for="ddlDepartamento">Departamento <span class="text-danger">*</span></label>
                        <asp:DropDownList ID="ddlDepartamento" runat="server" CssClass="form-control">
                            <asp:ListItem Value="0" Text="-- Seleccione --"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvDepartamento" runat="server"
                            ControlToValidate="ddlDepartamento"
                            InitialValue="0"
                            ErrorMessage="El departamento es requerido"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label for="txtFechaIngreso">Fecha de Ingreso <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtFechaIngreso" runat="server" CssClass="form-control" TextMode="Date" onchange="actualizarTiempoLaborando('#MainContent_txtFechaIngreso', '#spanTiempoLaborando')"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFechaIngreso" runat="server"
                            ControlToValidate="txtFechaIngreso"
                            ErrorMessage="La fecha de ingreso es requerida"
                            CssClass="text-danger"
                            Display="Dynamic">
                        </asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="cvFechaIngreso" runat="server"
                            ControlToValidate="txtFechaIngreso"
                            ErrorMessage="La fecha de ingreso no puede ser futura"
                            CssClass="text-danger"
                            Display="Dynamic"
                            ClientValidationFunction="ValidarFechaNoFuturaCustom">
                        </asp:CustomValidator>
                        <div class="campo-calculado">
                            <strong>Tiempo laborando:</strong> <span id="spanTiempoLaborando">--</span>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="txtDireccion">Dirección</label>
                        <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" MaxLength="500" placeholder="Ingrese la dirección completa"></asp:TextBox>
                    </div>

                    <div class="form-group" id="divEstado" runat="server" visible="false">
                        <div class="form-check">
                            <asp:CheckBox ID="chkEstado" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label" for="chkEstado">
                                Activo
                            </label>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row mt-4">
                <div class="col-md-12">
                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="💾 Guardar" CssClass="btn btn-primary btn-lg" OnClick="btnGuardar_Click" />
                        <asp:Button ID="btnCancelar" runat="server" Text="❌ Cancelar" CssClass="btn btn-secondary btn-lg" OnClick="btnCancelar_Click" CausesValidation="False" />
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script type="text/javascript">
        $(document).ready(function () {
          
            var fechaNac = $('#MainContent_txtFechaNacimiento').val();
            if (fechaNac) {
                actualizarEdad('#MainContent_txtFechaNacimiento', '#spanEdad');
            }

            var fechaIng = $('#MainContent_txtFechaIngreso').val();
            if (fechaIng) {
                actualizarTiempoLaborando('#MainContent_txtFechaIngreso', '#spanTiempoLaborando');
            }

            $('#MainContent_txtDPI').on('input', function () {
                this.value = this.value.replace(/\D/g, '');
            });
        });
    </script>

</asp:Content>
