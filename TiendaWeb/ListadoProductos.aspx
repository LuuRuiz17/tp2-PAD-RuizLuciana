<%@ Page Title="Listado de Productos" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="ListadoProductos.aspx.cs" Inherits="TiendaWeb.ListadoProductos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="input-group mb-3 justify-content-between">
        <h2 class="my-3">Listado de Productos</h2>
        <div class="input-group-append d-flex py-3">
        <asp:TextBox ID="txtBuscar" runat="server" CssClass="form-control" Placeholder="Buscar por nombre"></asp:TextBox>
            <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btn btn-primary ms-3" OnClick="btnBuscar_Click" />
        </div>
    </div>

    <asp:GridView ID="GridViewProductos" runat="server"
        DataSourceID="SqlDataSourceProductos"
        AutoGenerateColumns="False"
        AllowSorting="True"
        CssClass="table table-bordered mt-3 GridViewHeader text-light text-center"
        HeaderStyle-CssClass="thead-dark">

        <Columns>
            <asp:BoundField DataField="IdProducto" HeaderText="ID" SortExpression="IdProducto">
                <HeaderStyle BackColor="#76ABAE"/>
            </asp:BoundField>
            <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre">
                <HeaderStyle BackColor="#76ABAE"/>
            </asp:BoundField>
            <asp:BoundField DataField="Precio" HeaderText="Precio" SortExpression="Precio" DataFormatString="{0:C}">
                <HeaderStyle BackColor="#76ABAE"/>
            </asp:BoundField>
            <asp:BoundField DataField="Stock" HeaderText="Stock" SortExpression="Stock">
                <HeaderStyle BackColor="#76ABAE"/>
            </asp:BoundField>
        </Columns>

    </asp:GridView>

    <asp:SqlDataSource ID="SqlDataSourceProductos" runat="server"
        ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\TiendaDB.mdf;Integrated Security=True"
        SelectCommand="SELECT IdProducto, Nombre, Precio, Stock FROM Productos"></asp:SqlDataSource>
</asp:Content>
