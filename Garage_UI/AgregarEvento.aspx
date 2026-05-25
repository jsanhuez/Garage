<%@ Page Title="Agregar Evento" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AgregarEvento.aspx.cs" Inherits="Garage_UI.AgregarEvento" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container {
            background-color: white;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            margin: 0 auto;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }

        input[type="text"],
        input[type="datetime-local"],
        input[type="number"],
        select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 14px;
        }

        input[type="text"]:focus,
        input[type="datetime-local"]:focus,
        input[type="number"]:focus,
        select:focus {
            outline: none;
            border-color: #0066cc;
            box-shadow: 0 0 5px rgba(0, 102, 204, 0.3);
        }

        .button-group {
            margin-top: 30px;
            text-align: center;
        }

        button {
            background-color: #0066cc;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #0052a3;
        }

        .hidden {
            display: none;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        .validation-summary {
            background-color: #ffebee;
            border: 1px solid #ef5350;
            border-radius: 4px;
            padding: 15px;
            margin-bottom: 20px;
            color: #d32f2f;
        }

        .validation-error {
            color: #d32f2f;
            font-size: 12px;
            margin-top: 5px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <h2>Agregar Nuevo Evento</h2>

        <asp:ValidationSummary ID="ValidationSummary1" runat="server" ValidationGroup="AddEventoVG" 
            CssClass="validation-summary" HeaderText="Por favor corrija los siguientes errores:" />

        <div class="form-group">
            <label for="ddlTipoEvento">Tipo de Evento:</label>
            <asp:DropDownList ID="ddlTipoEvento" runat="server" AutoPostBack="True" 
                OnSelectedIndexChanged="ddlTipoEvento_SelectedIndexChanged" ValidationGroup="AddEventoVG">
                <asp:ListItem Value="">-- Seleccionar --</asp:ListItem>
                <asp:ListItem Value="Concierto">Concierto</asp:ListItem>
                <asp:ListItem Value="Exposicion">Exposición</asp:ListItem>
            </asp:DropDownList>
            <asp:CompareValidator ID="cvTipoEvento" runat="server" 
                ControlToValidate="ddlTipoEvento"
                ValueToCompare=""
                Operator="NotEqual"
                Type="String"
                ErrorMessage="Debe seleccionar un tipo de evento"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group">
            <label for="txtNombre">Nombre:</label>
            <asp:TextBox ID="txtNombre" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvNombre" runat="server" 
                ControlToValidate="txtNombre"
                ErrorMessage="El nombre del evento es requerido"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group">
            <label for="txtFecha">Fecha:</label>
            <asp:TextBox ID="txtFecha" runat="server" TextMode="DateTimeLocal"></asp:TextBox>
        </div>

        <div class="form-group">
            <label for="txtDireccion">Dirección:</label>
            <asp:TextBox ID="txtDireccion" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvDireccion" runat="server" 
                ControlToValidate="txtDireccion"
                ErrorMessage="La dirección del evento es requerida"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group">
            <label for="txtPrecio">Precio (CLP):</label>
            <asp:TextBox ID="txtPrecio" runat="server"></asp:TextBox>
            <asp:RegularExpressionValidator ID="revPrecio" runat="server"
                ControlToValidate="txtPrecio"
                ValidationExpression="^\d{1,}(\.\d{3})?$"
                ErrorMessage="El formato debe ser válido (ej: 5.000 o 5000)"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
            <asp:CustomValidator ID="cvPrecio" runat="server"
                ControlToValidate="txtPrecio"
                ErrorMessage="Precio inválido para el tipo de evento"
                OnServerValidate="cvPrecio_ServerValidate"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group" id="divConcierto" runat="server" style="display: none;">
            <label for="txtArtista">Artista:</label>
            <asp:TextBox ID="txtArtista" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvArtista" runat="server" 
                ControlToValidate="txtArtista"
                ErrorMessage="El artista es requerido"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group" id="divEstilo" runat="server" style="display: none;">
            <label for="txtEstilo">Estilo Musical:</label>
            <asp:TextBox ID="txtEstilo" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEstilo" runat="server" 
                ControlToValidate="txtEstilo"
                ErrorMessage="El estilo musical es requerido"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group" id="divExpositor" runat="server" style="display: none;">
            <label for="txtExpositor">Expositor:</label>
            <asp:TextBox ID="txtExpositor" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvExpositor" runat="server" 
                ControlToValidate="txtExpositor"
                ErrorMessage="El expositor es requerido"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="form-group" id="divCategoria" runat="server" style="display: none;">
            <label for="txtCategoria">Categoría:</label>
            <asp:TextBox ID="txtCategoria" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvCategoria" runat="server" 
                ControlToValidate="txtCategoria"
                ErrorMessage="La categoría es requerida"
                ValidationGroup="AddEventoVG"
                CssClass="validation-error" />
        </div>

        <div class="button-group">
            <asp:Button ID="btnAgregar" runat="server" Text="Agregar Evento" 
                OnClick="btnAgregar_Click" ValidationGroup="AddEventoVG" />
        </div>
    </div>
</asp:Content>
