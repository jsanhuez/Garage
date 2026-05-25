using System;
using Garage_Business;

namespace Garage_UI
{
    public partial class DetalleEvento : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string id = Request.QueryString["id"];

                if (string.IsNullOrEmpty(id))
                {
                    MostrarError("Debe proporcionar Id");
                    return;
                }

                Evento evento = EventoController.GetEvento(id);

                if (evento == null)
                {
                    MostrarError("Evento no encontrado");
                    return;
                }

                MostrarDetalleEvento(evento);
            }
        }

        private void MostrarError(string mensaje)
        {
            lblError.Text = mensaje;
            lblError.Visible = true;
            divDetalle.Visible = false;
        }

        private void MostrarDetalleEvento(Evento evento)
        {
            lblId.Text = evento.Id;
            lblNombre.Text = evento.Nombre;
            lblFecha.Text = evento.Fecha.ToString("dd/MM/yyyy");
            lblDireccion.Text = evento.Direccion;
            lblPrecio.Text = evento.Precio.ToString();

            if (evento is Concierto concierto)
            {
                lblTipo.Text = "Concierto";
                lblArtista.Text = concierto.Artista;
                lblEstilo.Text = concierto.Estilo;
                divConcierto.Visible = true;
                divExposicion.Visible = false;
            }
            else if (evento is Exposicion exposicion)
            {
                lblTipo.Text = "Exposición";
                lblExpositor.Text = exposicion.Expositor;
                lblCategoria.Text = exposicion.Categoria;
                divConcierto.Visible = false;
                divExposicion.Visible = true;
            }
        }
    }
}
