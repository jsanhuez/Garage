<%@ Page Title="Listar Eventos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ListarEventos.aspx.cs" Inherits="Garage_UI.ListarEventos" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .eventos-container {
            background-color: white;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .mensaje {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .grid th {
            background-color: #0066cc;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: bold;
        }

        .grid td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        .grid tr:hover {
            background-color: #f5f5f5;
        }

        .grid a {
            color: #0066cc;
            text-decoration: none;
            cursor: pointer;
        }

        .grid a:hover {
            text-decoration: underline;
        }

        .sin-eventos {
            text-align: center;
            padding: 40px;
            color: #999;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="eventos-container">
        <h2>Listado de Eventos</h2>

        <asp:Label ID="lblMensaje" runat="server" CssClass="mensaje" Visible="false"></asp:Label>

        <asp:GridView ID="gvEventos" runat="server" CssClass="grid" AutoGenerateColumns="False" DataKeyNames="Id" OnRowCommand="gvEventos_RowCommand">
            <Columns>
                <asp:BoundField DataField="Id" HeaderText="ID" />
                <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                <asp:BoundField DataField="Fecha" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy}" />
                <asp:BoundField DataField="Direccion" HeaderText="Dirección" />
                <asp:BoundField DataField="Precio" HeaderText="Precio" />
                <asp:ButtonField CommandName="Select" Text="Ver Detalles" />
            </Columns>
        </asp:GridView>

        <asp:Label ID="lblSinEventos" runat="server" CssClass="sin-eventos" Text="No hay eventos registrados" Visible="false"></asp:Label>
    </div>
</asp:Content>
