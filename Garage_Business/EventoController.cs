using System;
using System.Collections.Generic;
using Garage_Data;

namespace Garage_Business
{
    public static class EventoController
    {
        public static string AddEvento(Evento e)
        {
            if (e is Concierto concierto)
            {
                ConciertoEntity conciertoEntity = new ConciertoEntity
                {
                    Id = concierto.Id ?? Guid.NewGuid().ToString(),
                    Nombre = concierto.Nombre,
                    Fecha = concierto.Fecha,
                    Direccion = concierto.Direccion,
                    Precio = concierto.Precio,
                    Artista = concierto.Artista,
                    Estilo = concierto.Estilo
                };

                if (EventoCollection.EventosCollection == null)
                {
                    EventoCollection.EventosCollection = new List<EventoEntity>();
                }

                EventoCollection.EventosCollection.Add(conciertoEntity);
                return conciertoEntity.Id;
            }
            else if (e is Exposicion exposicion)
            {
                ExposicionEntity exposicionEntity = new ExposicionEntity
                {
                    Id = exposicion.Id ?? Guid.NewGuid().ToString(),
                    Nombre = exposicion.Nombre,
                    Fecha = exposicion.Fecha,
                    Direccion = exposicion.Direccion,
                    Precio = exposicion.Precio,
                    Expositor = exposicion.Expositor,
                    Categoría = exposicion.Categoria
                };

                if (EventoCollection.EventosCollection == null)
                {
                    EventoCollection.EventosCollection = new List<EventoEntity>();
                }

                EventoCollection.EventosCollection.Add(exposicionEntity);
                return exposicionEntity.Id;
            }

            return string.Empty;
        }

        public static Evento GetEvento(string id)
        {
            if (EventoCollection.EventosCollection == null)
            {
                return null;
            }

            EventoEntity eventoEntity = EventoCollection.EventosCollection.Find(e => e.Id == id);

            if (eventoEntity == null)
            {
                return null;
            }

            if (eventoEntity is ConciertoEntity conciertoEntity)
            {
                return new Concierto
                {
                    Id = conciertoEntity.Id,
                    Nombre = conciertoEntity.Nombre,
                    Fecha = conciertoEntity.Fecha,
                    Direccion = conciertoEntity.Direccion,
                    Precio = conciertoEntity.Precio,
                    Artista = conciertoEntity.Artista,
                    Estilo = conciertoEntity.Estilo
                };
            }
            else if (eventoEntity is ExposicionEntity exposicionEntity)
            {
                return new Exposicion
                {
                    Id = exposicionEntity.Id,
                    Nombre = exposicionEntity.Nombre,
                    Fecha = exposicionEntity.Fecha,
                    Direccion = exposicionEntity.Direccion,
                    Precio = exposicionEntity.Precio,
                    Expositor = exposicionEntity.Expositor,
                    Categoria = exposicionEntity.Categoría
                };
            }

            return null;
        }

        public static List<Evento> GetEventos()
        {
            List<Evento> eventos = new List<Evento>();

            if (EventoCollection.EventosCollection == null)
            {
                return eventos;
            }

            foreach (EventoEntity eventoEntity in EventoCollection.EventosCollection)
            {
                if (eventoEntity is ConciertoEntity conciertoEntity)
                {
                    eventos.Add(new Concierto
                    {
                        Id = conciertoEntity.Id,
                        Nombre = conciertoEntity.Nombre,
                        Fecha = conciertoEntity.Fecha,
                        Direccion = conciertoEntity.Direccion,
                        Precio = conciertoEntity.Precio,
                        Artista = conciertoEntity.Artista,
                        Estilo = conciertoEntity.Estilo
                    });
                }
                else if (eventoEntity is ExposicionEntity exposicionEntity)
                {
                    eventos.Add(new Exposicion
                    {
                        Id = exposicionEntity.Id,
                        Nombre = exposicionEntity.Nombre,
                        Fecha = exposicionEntity.Fecha,
                        Direccion = exposicionEntity.Direccion,
                        Precio = exposicionEntity.Precio,
                        Expositor = exposicionEntity.Expositor,
                        Categoria = exposicionEntity.Categoría
                    });
                }
            }

            return eventos;
        }
    }
}
