# language: es
Característica: Cancelar una reserva
  Como jugador
  Quiero cancelar mi reserva
  Para liberar el turno si no puedo ir y saber si recupero la seña

  Reglas: R8 (hasta cuándo se puede cancelar y qué pasa con la seña).

  Antecedentes:
    Dado que tengo una reserva confirmada de la "Cancha 1" el sábado 7 de noviembre de 2026 de 20:00 a 21:00
    Y pagué una seña de 9000

  Esquema del escenario: La seña depende de la anticipación
    Cuando cancelo la reserva el <día> a las <hora>
    Entonces la reserva queda cancelada
    Y la seña es <resultado>

    Ejemplos:
      | día       | hora  | resultado |
      | jueves 5  | 19:00 | devuelta  |
      | viernes 6 | 20:00 | devuelta  |
      | viernes 6 | 20:01 | perdida   |

  Escenario: Al cancelar, el turno queda libre
    Cuando cancelo la reserva el jueves 5 a las 19:00
    Entonces otro jugador puede reservar la "Cancha 1" el sábado 7 a las 20:00

  Escenario: No se puede cancelar un turno que ya empezó
    Cuando cancelo la reserva el sábado 7 a las 20:30
    Entonces la cancelación se rechaza porque "el turno ya empezó"
