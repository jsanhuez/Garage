using System;
using Garage_Business;

namespace Garage_UI
{
    public partial class AgregarEvento : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void ddlTipoEvento_SelectedIndexChanged(object sender, EventArgs e)
        {
            string tipoEvento = ddlTipoEvento.SelectedValue;

            if (tipoEvento == "Concierto")
            {
                divConcierto.Style["display"] = "block";
                divEstilo.Style["display"] = "block";
                divExpositor.Style["display"] = "none";
                divCategoria.Style["display"] = "none";

                rfvArtista.Enabled = true;
                rfvEstilo.Enabled = true;
                rfvExpositor.Enabled = false;
                rfvCategoria.Enabled = false;
            }
            else if (tipoEvento == "Exposicion")
            {
                divConcierto.Style["display"] = "none";
                divEstilo.Style["display"] = "none";
                divExpositor.Style["display"] = "block";
                divCategoria.Style["display"] = "block";

                rfvArtista.Enabled = false;
                rfvEstilo.Enabled = false;
                rfvExpositor.Enabled = true;
                rfvCategoria.Enabled = true;
            }
            else
            {
                divConcierto.Style["display"] = "none";
                divEstilo.Style["display"] = "none";
                divExpositor.Style["display"] = "none";
                divCategoria.Style["display"] = "none";

                rfvArtista.Enabled = false;
                rfvEstilo.Enabled = false;
                rfvExpositor.Enabled = false;
                rfvCategoria.Enabled = false;
            }
        }

        protected void cvPrecio_ServerValidate(object source, System.Web.UI.WebControls.ServerValidateEventArgs args)
        {
            string tipoEvento = ddlTipoEvento.SelectedValue;
            string precioText = txtPrecio.Text.Replace(".", "");

            if (string.IsNullOrEmpty(precioText))
            {
                args.IsValid = true;
                return;
            }

            if (!int.TryParse(precioText, out int precio))
            {
                args.IsValid = false;
                return;
            }

            if (tipoEvento == "Concierto")
            {
                args.IsValid = precio > 5000 && precio < 25000;
            }
            else if (tipoEvento == "Exposicion")
            {
                args.IsValid = precio > 1000 && precio < 10000;
            }
            else
            {
                args.IsValid = true;
            }
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                string tipoEvento = ddlTipoEvento.SelectedValue;

                string id = string.Empty;

                if (tipoEvento == "Concierto")
                {
                    Concierto concierto = new Concierto
                    {
                        Id = Guid.NewGuid().ToString(),
                        Nombre = txtNombre.Text,
                        Fecha = DateTime.Parse(txtFecha.Text),
                        Direccion = txtDireccion.Text,
                        Precio = int.Parse(txtPrecio.Text.Replace(".", "")),
                        Artista = txtArtista.Text,
                        Estilo = txtEstilo.Text
                    };

                    id = EventoController.AddEvento(concierto);
                }
                else if (tipoEvento == "Exposicion")
                {
                    Exposicion exposicion = new Exposicion
                    {
                        Id = Guid.NewGuid().ToString(),
                        Nombre = txtNombre.Text,
                        Fecha = DateTime.Parse(txtFecha.Text),
                        Direccion = txtDireccion.Text,
                        Precio = int.Parse(txtPrecio.Text.Replace(".", "")),
                        Expositor = txtExpositor.Text,
                        Categoria = txtCategoria.Text
                    };

                    id = EventoController.AddEvento(exposicion);
                }

                if (!string.IsNullOrEmpty(id))
                {
                    Response.Redirect($"ListarEventos.aspx?mensaje=Evento agregado exitosamente");
                }
            }
            catch (Exception ex)
            {
                // En caso de error no controlado, la ValidationSummary mostrará el mensaje
            }
        }
    }
}
