<%@ Page Title="Detalle Evento" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DetalleEvento.aspx.cs" Inherits="Garage_UI.DetalleEvento" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .detalle-container {
            background-color: white;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            margin: 0 auto;
        }

        .error {
            color: #d32f2f;
            padding: 15px;
            background-color: #ffebee;
            border: 1px solid #ef5350;
            border-radius: 4px;
            margin-bottom: 20px;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .detalle-grupo {
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid #eee;
        }

        .detalle-label {
            font-weight: bold;
            color: #666;
            margin-bottom: 5px;
        }

        .detalle-valor {
            color: #333;
            font-size: 16px;
        }

        .tipo-evento {
            background-color: #e3f2fd;
            color: #1976d2;
            padding: 8px 12px;
            border-radius: 4px;
            display: inline-block;
            font-weight: bold;
            margin-top: 10px;
        }

        .volver-btn {
            margin-top: 30px;
        }

        .volver-btn a {
            display: inline-block;
            background-color: #0066cc;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 4px;
            transition: background-color 0.3s;
        }

        .volver-btn a:hover {
            background-color: #0052a3;
        }

        .hidden {
            display: none;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="detalle-container">
        <h2>Detalle del Evento</h2>

        <asp:Label ID="lblError" runat="server" CssClass="error" Visible="false"></asp:Label>

        <div id="divDetalle" runat="server">
            <div class="detalle-grupo">
                <div class="detalle-label">ID:</div>
                <div class="detalle-valor">
                    <asp:Label ID="lblId" runat="server"></asp:Label>
                </div>
            </div>

            <div class="detalle-grupo">
                <div class="detalle-label">Tipo de Evento:</div>
                <div class="detalle-valor">
                    <asp:Label ID="lblTipo" runat="server" CssClass="tipo-evento"></asp:Label>
                </div>
            </div>

            <div class="detalle-grupo">
                <div class="detalle-label">Nombre:</div>
                <div class="detalle-valor">
                    <asp:Label ID="lblNombre" runat="server"></asp:Label>
                </div>
            </div>

            <div class="detalle-grupo">
                <div class="detalle-label">Fecha:</div>
                <div class="detalle-valor">
                    <asp:Label ID="lblFecha" runat="server"></asp:Label>
                </div>
            </div>

            <div class="detalle-grupo">
                <div class="detalle-label">Dirección:</div>
                <div class="detalle-valor">
                    <asp:Label ID="lblDireccion" runat="server"></asp:Label>
                </div>
            </div>

            <div class="detalle-grupo">
                <div class="detalle-label">Precio:</div>
                <div class="detalle-valor">
                    <asp:Label ID="lblPrecio" runat="server"></asp:Label>
                </div>
            </div>

            <div id="divConcierto" runat="server" style="display: none;">
                <div class="detalle-grupo">
                    <div class="detalle-label">Artista:</div>
                    <div class="detalle-valor">
                        <asp:Label ID="lblArtista" runat="server"></asp:Label>
                    </div>
                </div>

                <div class="detalle-grupo">
                    <div class="detalle-label">Estilo Musical:</div>
                    <div class="detalle-valor">
                        <asp:Label ID="lblEstilo" runat="server"></asp:Label>
                    </div>
                </div>
            </div>

            <div id="divExposicion" runat="server" style="display: none;">
                <div class="detalle-grupo">
                    <div class="detalle-label">Expositor:</div>
                    <div class="detalle-valor">
                        <asp:Label ID="lblExpositor" runat="server"></asp:Label>
                    </div>
                </div>

                <div class="detalle-grupo">
                    <div class="detalle-label">Categoría:</div>
                    <div class="detalle-valor">
                        <asp:Label ID="lblCategoria" runat="server"></asp:Label>
                    </div>
                </div>
            </div>

            <div class="volver-btn">
                <a href="ListarEventos.aspx">Volver al Listado</a>
            </div>
        </div>
    </div>
</asp:Content>
