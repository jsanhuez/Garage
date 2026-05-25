using System;
using System.Collections.Generic;
using Garage_Business;

namespace Garage_UI
{
    public partial class ListarEventos : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Verificar si existe mensaje en la URL
                string mensaje = Request.QueryString["mensaje"];
                if (!string.IsNullOrEmpty(mensaje))
                {
                    lblMensaje.Text = mensaje;
                    lblMensaje.Visible = true;
                }

                CargarEventos();
            }
        }

        private void CargarEventos()
        {
            try
            {
                List<Evento> eventos = EventoController.GetEventos();

                if (eventos == null || eventos.Count == 0)
                {
                    gvEventos.Visible = false;
                    lblSinEventos.Visible = true;
                }
                else
                {
                    gvEventos.DataSource = eventos;
                    gvEventos.DataBind();
                    lblSinEventos.Visible = false;
                }
            }
            catch (Exception ex)
            {
                lblMensaje.Text = $"Error al cargar eventos: {ex.Message}";
                lblMensaje.Visible = true;
            }
        }

        protected void gvEventos_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Select")
            {
                int rowIndex = Convert.ToInt32(e.CommandArgument);
                string id = gvEventos.DataKeys[rowIndex].Value.ToString();
                Response.Redirect($"DetalleEvento.aspx?id={id}");
            }
        }
    }
}
