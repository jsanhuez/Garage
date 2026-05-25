using System;
using System.Collections.Generic;

namespace Garage_Data
{
    public static class EventoCollection
    {
        private static List<EventoEntity> _eventoCollection;

        public static List<EventoEntity> EventosCollection
        {
            get { return _eventoCollection; }
            set { _eventoCollection = value; }
        }
    }
}
