# language: es
Característica: Reservar un turno
  Como jugador
  Quiero reservar un turno libre
  Para asegurarme la cancha

  Reglas: R1 (horario de apertura) y R4 (sin superposiciones ni bloqueos).
  Precios y seña (R5, R6) están en precios.feature.

  Antecedentes:
    Dado un complejo que abre de 08:00 a 24:00
    Y la "Cancha 1" de fútbol 5 con turnos de 60 minutos
    Y la "Cancha 3" de pádel con turnos de 90 minutos
    Y hoy es el lunes 2 de noviembre de 2026 a las 10:00
    Y soy un jugador sin reservas activas

  # R1 · Horario de apertura

  Escenario: No se puede reservar antes de que abra el complejo
    Cuando reservo la "Cancha 1" el miércoles 4 a las 07:00
    Entonces la reserva se rechaza porque "el turno está fuera del horario del complejo"

  Escenario: No se puede reservar un turno que termina después del cierre
    Cuando reservo la "Cancha 3" el miércoles 4 a las 23:00
    Entonces la reserva se rechaza porque "el turno está fuera del horario del complejo"

  Escenario: Se puede reservar un turno que termina justo al cierre
    Cuando reservo la "Cancha 3" el miércoles 4 a las 22:30
    Entonces la reserva queda pendiente de seña de 22:30 a 24:00

  # R4 · Sin superposiciones

  Esquema del escenario: No se puede reservar un turno que ya tiene una reserva activa
    Dado que la "Cancha 1" tiene una reserva <estado> el miércoles 4 de 15:00 a 16:00
    Cuando reservo la "Cancha 1" el miércoles 4 a las 15:00
    Entonces la reserva se rechaza porque "el turno ya está reservado"

    Ejemplos:
      | estado            |
      | pendiente de seña |
      | confirmada        |

  Escenario: No se puede reservar un turno que se pisa con otra reserva
    Dado que la "Cancha 3" tiene una reserva confirmada el miércoles 4 de 18:00 a 19:30
    Cuando reservo la "Cancha 3" el miércoles 4 a las 19:00
    Entonces la reserva se rechaza porque "el turno ya está reservado"

  Escenario: Se puede reservar un turno que empieza justo cuando termina otra reserva
    Dado que la "Cancha 3" tiene una reserva confirmada el miércoles 4 de 18:00 a 19:30
    Cuando reservo la "Cancha 3" el miércoles 4 a las 19:30
    Entonces la reserva queda pendiente de seña de 19:30 a 21:00

  Escenario: Una reserva cancelada libera el turno
    Dado que la "Cancha 1" tiene una reserva cancelada el miércoles 4 de 15:00 a 16:00
    Cuando reservo la "Cancha 1" el miércoles 4 a las 15:00
    Entonces la reserva queda pendiente de seña de 15:00 a 16:00

  # R4 · Bloqueos

  Escenario: No se puede reservar sobre un bloqueo por mantenimiento
    Dado que el dueño bloqueó la "Cancha 1" el miércoles 4 de 15:00 a 17:00
    Cuando reservo la "Cancha 1" el miércoles 4 a las 16:00
    Entonces la reserva se rechaza porque "la cancha está bloqueada en ese horario"
