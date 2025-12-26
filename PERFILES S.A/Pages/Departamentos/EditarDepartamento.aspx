<%@ Page Title="Editar Departamento" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="EditarDepartamento.aspx.cs" Inherits="PERFILES_S.A.Pages.Departamentos.EditarDepartamento" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <div class="page-header">
            <h1>
                <asp:Label ID="lblTitulo" runat="server" Text="Nuevo Departamento"></asp:Label>
            </h1>
            <asp:HyperLink ID="lnkVolver" runat="server" NavigateUrl="~/Pages/Departamentos/ListaDepartamentos.aspx" CssClass="btn btn-secondary">
                ⬅ Volver
            </asp:HyperLink>
        </div>

        <asp:Panel ID="pnlMensaje" runat="server" Visible="false" CssClass="alert">
            <asp:Label ID="lblMensaje" runat="server"></asp:Label>
        </asp:Panel>

        <div class="form-container">
            <div class="row">
                <div class="col-md-8">
                    <div class="form-group">
                        <label for="txtNombre">Nombre <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" MaxLength="100" placeholder="Ingrese el nombre del departamento"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvNombre" runat="server"
                            ControlToValidate="txtNombre"
                            ErrorMessage="El nombre es requerido"
                            CssClass="text-danger"
                            Display="Dynamic"
                            SetFocusOnError="True">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label for="txtDescripcion">Descripción</label>
                        <asp:TextBox ID="txtDescripcion" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" MaxLength="500" placeholder="Ingrese una descripción opcional"></asp:TextBox>
                    </div>

                    <div class="form-group" id="divEstado" runat="server" visible="false">
                        <div class="form-check">
                            <asp:CheckBox ID="chkEstado" runat="server" CssClass="form-check-input" />
                            <label class="form-check-label" for="chkEstado">
                                Activo
                            </label>
                        </div>
                    </div>

                    <div class="form-actions">
                        <asp:Button ID="btnGuardar" runat="server" Text="💾 Guardar" CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
                        <asp:Button ID="btnCancelar" runat="server" Text="❌ Cancelar" CssClass="btn btn-secondary" OnClick="btnCancelar_Click" CausesValidation="False" />
                    </div>
                </div>

                <div class="col-md-4" id="divInfoEmpleados" runat="server" visible="false">
                    <div class="info-card">
                        <h5>Información</h5>
                        <div class="info-item">
                            <strong>Empleados asignados:</strong>
                            <span class="badge-activo">
                                <asp:Label ID="lblCantidadEmpleados" runat="server" Text="0"></asp:Label>
                            </span>
                        </div>
                        <div class="info-item mt-2">
                            <small class="text-muted">
                                <strong>Nota:</strong> Si desactiva este departamento, todos los empleados asociados también serán desactivados.
                            </small>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>

</asp:Content>
