<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AltaPedido.aspx.cs" Inherits="TiendaWeb.AltaPedido" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Alta de Pedido</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server" class="container mt-5">
        <div class="card shadow p-4">
            <h2 class="mb-4">Alta de Pedido</h2>
            <div class="mb-3">
                <label for="txtNombre" class="form-label">Nombre del Cliente</label>
                <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNombre" runat="server"
                    ControlToValidate="txtNombre" ErrorMessage="* Ingrese el nombre"
                    CssClass="text-danger"></asp:RequiredFieldValidator>
            </div>
            <div class="mb-3">
                <label for="txtDireccion" class="form-label">Dirección</label>
                <asp:TextBox ID="txtDireccion" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDireccion" runat="server"
                    ControlToValidate="txtDireccion" ErrorMessage="* Ingrese la dirección"
                    CssClass="text-danger"></asp:RequiredFieldValidator>
            </div>
            <div class="mb-3">
                <label for="ddlProducto" class="form-label">Producto</label>
                <asp:DropDownList ID="ddlProducto" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="mb-3">
                <label for="txtCantidad" class="form-label">Cantidad</label>
                <asp:TextBox ID="txtCantidad" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCantidad" runat="server"
                    ControlToValidate="txtCantidad" ErrorMessage="* Ingrese la cantidad"
                    CssClass="text-danger"></asp:RequiredFieldValidator>
            </div>
            <asp:Button ID="btnGuardar" runat="server" Text="Registrar Pedido"
                CssClass="btn btn-primary" OnClick="btnGuardar_Click" />
            <asp:Label ID="lblMensaje" runat="server" CssClass="mt-3 d-block fw-bold"></asp:Label>
        </div>
    </form>
</body>
</html>
