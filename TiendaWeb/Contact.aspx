<%@ Page Title="Contacto" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="TiendaWeb.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %></h2>
        <address>
            San Miguel de Tucumán, Tucumán <br />
            <strong>Teléfono:</strong> +543816339854
        </address>
        <address>
            <strong>Soporte:</strong>   <a href="mailto:Support@example.com">LucianaSupp@gmail.com</a><br />
            <strong>Marketing:</strong> <a href="mailto:Marketing@example.com">LucianaMarketing@gmail.com</a>
        </address>
    </main>
</asp:Content>
