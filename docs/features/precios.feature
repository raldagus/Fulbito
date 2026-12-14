# language: es
Característica: Precio de un turno
  Como jugador
  Quiero ver la diferencia de costos en los horarios de las canchas
  Para saber cuál me conviene económicamente

  Reglas: R5 (precio valle y pico).

  Antecedentes:
    Dado un complejo que abre de 08:00 a 24:00 con horario pico desde las 18:00
    Y la "Cancha 1" de fútbol 5 con turnos de 60 minutos, precio valle 20000 y pico 30000
    Y hoy es el lunes 2 de noviembre de 2026 a las 10:00
    Y soy un jugador sin reservas activas

  Escenario: Un turno en horario valle
    Cuando reservo la "Cancha 1" el martes 3 a las 14:00
    Entonces el precio es 20000

  Escenario: Un turno en horario pico
    Cuando reservo la "Cancha 1" el martes 3 a las 20:00
    Entonces el precio es 30000

  Escenario: Un turno de fin de semana
    Cuando reservo la "Cancha 1" el sábado 7 a las 14:00
    Entonces el precio es 30000

  Escenario: Un turno que empieza justo cuando arranca el pico
    Cuando reservo la "Cancha 1" el martes 3 a las 18:00
    Entonces el precio es 30000
