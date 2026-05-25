using System;

namespace Garage_Data
{
    public class EventoEntity
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();
        public string Nombre { get; set; }
        public DateTime Fecha { get; set; }
        public string Direccion { get; set; }
        public int Precio { get; set; }
    }
}
