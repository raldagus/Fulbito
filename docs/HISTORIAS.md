# Historias de usuario

Cada historia va a ser un issue de GitHub (paso 1.6). Los criterios de aceptación se agregan en el paso 1.2.

## Alcance actual

| # | Historia | Reglas |
|---|---|---|
| H1 | Como jugador quiero ver los turnos libres de un día con su precio para elegir el que más me convenga. | R1, R2, R3, R4, R5 |
| H2 | Como jugador quiero reservar un turno libre para asegurarme la cancha. | R1, R2, R3, R4, R5, R6, R9 |
| H3 | Como jugador quiero ver mis reservas para saber cuándo juego y en qué estado está cada una. | R5, R6, R7, R8, R13 |
| H4 | Como jugador quiero cancelar mi reserva para liberar el turno si no puedo ir y saber si recupero la seña. | R8, R11 |
| H5 | Como dueño quiero confirmar la seña de una reserva para que el turno quede asegurado. | R7, R9, R10 |
| H6 | Como dueño quiero ver la agenda del día con los datos de quien reservó, y marcar quién no vino, para saber a quién espero, poder contactarlo y dejar registradas las ausencias. | R7, R10, R13 |
| H7 | Como dueño quiero bloquear un horario para hacer mantenimiento sin que nadie lo reserve. | R4, R10, R12 |
| H8 | Como admin quiero dar de alta un complejo con sus canchas y asignarle su dueño para sumar nuevos complejos a la plataforma. | R14, R15 |
| H9 | Como dueño quiero cancelar una reserva de mi complejo para liberar la cancha ante un imprevisto, como una rotura, sin que el jugador pierda su seña. | R8, R11 |

## Criterios de aceptación

### Datos de ejemplo

Todos los criterios usan este complejo:

- Abre de 08:00 a 24:00. Horario pico: desde las 18:00.
- **Cancha 1** (fútbol 5): turnos de 60 minutos. Valle $20.000, pico $30.000.
- **Cancha 3** (pádel): turnos de 90 minutos. Valle $24.000, pico $36.000.
- Hoy es el lunes 2 de noviembre de 2026, a las 10:00.

### H1 · Ver turnos libres

Para estos criterios consulto el miércoles 4, salvo que el criterio diga otro día. Cada turno aparece como *libre* (con su precio) o *no disponible*.

**Qué turnos aparecen**

- Con el día vacío, la Cancha 1 muestra turnos de 60 minutos cada 30 minutos: el primero a las 08:00 y el último a las 23:00.
- Con el día vacío, la Cancha 3 muestra turnos de 90 minutos: el primero a las 08:00 y el último a las 22:30, porque uno a las 23:00 terminaría después del cierre.

**Precio**

- En la Cancha 1, el turno de las 17:30 cuesta $20.000 (valle) y el de las 18:00, $30.000 (pico). El precio depende de la hora en que **empieza** el turno.
- El sábado 7, todos los turnos libres de la Cancha 1 cuestan $30.000, y los de la Cancha 3, $36.000.

**Qué deja de estar libre**

- Si la Cancha 3 tiene una reserva de 18:00 a 19:30, los turnos de 17:00, 17:30, 18:00, 18:30 y 19:00 aparecen no disponibles. Los de 16:30 y 19:30 siguen libres.
- Si la Cancha 1 tiene una reserva *pendiente de seña* de 20:00 a 21:00, los turnos de 19:30, 20:00 y 20:30 aparecen no disponibles. Los de 19:00 y 21:00 siguen libres.
- Si esa reserva de las 20:00 está cancelada, el turno de las 20:00 aparece libre a $30.000.
- Si esa reserva de las 20:00 se creó hoy a las 09:00 y nadie confirmó la seña, a las 10:00 ya venció y el turno de las 20:00 aparece libre a $30.000, aunque el sistema todavía no la haya liberado.
- Si la Cancha 1 tiene un bloqueo de 15:00 a 17:00, los turnos de 14:30 a 16:30 aparecen no disponibles. Los de 14:00 y 17:00 siguen libres.
- Si la Cancha 1 tiene una reserva de 18:00 a 19:00, el turno de las 18:00 de la Cancha 3 sigue libre a $36.000.

**El tiempo**

- Si consulto hoy, lunes 2 a las 10:00, los turnos que empiezan antes de las 10:00 aparecen no disponibles. El de las 10:30 está libre.
- Si consulto el martes 17, ningún turno está libre, porque es más de 14 días hacia adelante.

### H2 · Reservar un turno

**Se puede reservar**

- Si reservo la Cancha 1 el miércoles 4 a las 15:00, y está libre, la reserva queda *pendiente de seña* de 15:00 a 16:00, con precio $20.000 y seña $6.000.
- Si reservo el miércoles 4 a las 20:00, el precio es $30.000 (pico) y la seña $9.000.
- Si reservo el sábado 7 a las 10:00, el precio es $30.000, porque el fin de semana es pico todo el día.
- Si había una reserva a las 15:00 pero estaba cancelada, puedo reservar ese turno.
- Si tengo 1 reserva activa y 1 cancelada, puedo hacer otra.
- La Cancha 3 a las 19:30, aunque haya una reserva de 18:00 a 19:30, porque una termina justo cuando empieza la otra.

**No se puede reservar**

- A las 07:00, porque el complejo todavía no abrió.
- La Cancha 3 a las 23:00, porque terminaría a las 00:30, después del cierre.
- A las 15:15, porque los turnos empiezan en punto o y media.
- Hoy a las 09:00, porque ya pasó.
- El martes 17, porque es más de 14 días hacia adelante. El lunes 16 a las 09:00 sí se puede.
- A las 15:00 si ya hay otra reserva pendiente de seña o confirmada en ese horario.
- La Cancha 3 a las 19:00 si ya hay una reserva de 18:00 a 19:30, porque se pisan.
- Entre las 15:00 y las 17:00 si el dueño bloqueó ese horario por mantenimiento.
- Si ya tengo 2 reservas activas a futuro.

### H3 · Ver mis reservas

Para estos criterios consulto hoy, lunes 2 a las 10:00, y tengo estas reservas:

| | Cancha | Turno | Precio | Seña | Estado |
|---|---|---|---|---|---|
| A | Cancha 1 | sábado 7, 20:00 a 21:00 | $30.000 | $9.000 | *confirmada* |
| B | Cancha 3 | miércoles 4, 15:00 a 16:30 | $24.000 | $7.200 | *pendiente de seña*, creada hoy a las 09:50 |
| C | Cancha 1 | jueves 29/10, 19:00 a 20:00 | $30.000 | $9.000 | *confirmada* |
| D | Cancha 1 | sábado 7, 18:00 a 19:00 | $30.000 | $9.000 | *cancelada* hoy a las 09:00, con la seña devuelta |
| E | Cancha 3 | sábado 31/10, 10:00 a 11:30 | $36.000 | $10.800 | *no asistió* |

**Qué reservas aparecen**

- Veo mis 5 reservas: A, B, C, D y E.
- Una reserva de otro jugador en la Cancha 1 el miércoles 4 a las 18:00 no aparece en mi lista.
- Si no tengo ninguna reserva, se me avisa que todavía no reservé y se me ofrece ver los turnos libres.

**Próximas e historial**

- En *Próximas* veo primero B (miércoles 4) y después A (sábado 7): la más cercana primero.
- En *Historial* veo D (sábado 7), después E (sábado 31/10) y por último C (jueves 29/10): la más reciente primero.
- D está en el historial aunque su turno todavía no llegó, porque está cancelada.
- A sigue en *Próximas* el sábado 7 a las 20:30, mientras se juega, y pasa al historial a las 21:00, cuando termina.
- C aparece *confirmada*: que ya se jugó se ve porque está en el historial, no porque cambie de estado.

**Qué muestra cada reserva**

- B muestra el complejo, la Cancha 3, el miércoles 4 de 15:00 a 16:30, el precio $24.000, la seña $7.200 y el estado *pendiente de seña*.
- A muestra $30.000, el precio con el que se reservó, aunque el complejo cambie sus precios después.
- E aparece como *no asistió*.
- D aparece *cancelada* y con la seña devuelta.
- Si el dueño hubiera cancelado D, se vería igual: *cancelada* y con la seña devuelta.

**El tiempo**

- A las 10:00, B avisa que la seña se tiene que confirmar antes de las 10:20.
- Si consulto a las 10:20 y nadie confirmó la seña, B aparece *vencida* en el historial, aunque el sistema todavía no la haya liberado.
- A las 10:00, A indica que si la cancelo ahora recupero la seña. Si consulto el viernes 6 a las 20:01, indica que la perdería.

### H4 · Cancelar una reserva

Para estos criterios tengo una reserva **confirmada** de la Cancha 1 el sábado 7 a las 20:00, con seña de $9.000. Cada criterio dice en qué momento cancelo.

**Se puede cancelar**

- Si cancelo el jueves 5 a las 19:00 (faltan 25 h), la reserva queda cancelada y recupero los $9.000 de seña.
- Si cancelo el viernes 6 a las 20:00 (faltan exactamente 24 h), recupero la seña.
- Si cancelo el viernes 6 a las 20:01 (faltan 23 h 59 min), la reserva queda cancelada pero pierdo la seña.
- Si cancelo el sábado 7 a las 19:00 (falta 1 h), la reserva queda cancelada y pierdo la seña.
- Si la reserva todavía está *pendiente de seña*, se cancela y no hay seña que devolver ni que perder.
- Antes de confirmar la cancelación, se me avisa si voy a recuperar la seña o no.
- Después de cancelar, otro jugador puede reservar la Cancha 1 el sábado 7 a las 20:00.

**No se puede cancelar**

- Una reserva de otro jugador.
- Una reserva que ya estaba cancelada: se me avisa y no cambia nada.
- Un turno que ya empezó, por ejemplo el sábado 7 a las 20:30.
- Una reserva *pendiente de seña* que ya venció: si se creó el lunes 2 a las 10:00 y la cancelo a las 10:30, se me avisa que ya venció y no cambia nada.

### H5 · Confirmar la seña

Para estos criterios, un jugador reservó la Cancha 1 para el sábado 7 a las 20:00. La reserva se creó el lunes 2 a las 10:00 y está *pendiente de seña* ($9.000). Vence a las 10:30: hasta las 10:29 se puede confirmar, y desde las 10:30 ya no.

**Se puede confirmar**

- Si el dueño del complejo confirma la seña a las 10:20, la reserva queda *confirmada*.
- Si la confirma a las 10:29, también queda confirmada.
- Una reserva confirmada ya no vence: a las 10:45 sigue confirmada.

**No se puede confirmar**

- A las 10:30, porque la reserva ya venció.
- A las 10:31, aunque el sistema todavía no haya liberado el turno: lo que cuenta es la hora en que se intenta confirmar.
- Si quien confirma no es el dueño de este complejo (un jugador o el dueño de otro complejo).
- Una reserva cancelada.
- Una reserva ya confirmada: se avisa y no cambia nada.

**Si nadie confirma**

- Desde las 10:30, otro jugador puede reservar la Cancha 1 el sábado 7 a las 20:00.
- La reserva vencida deja de contar para el máximo de 2 reservas activas.

### H6 · Ver la agenda y marcar "no asistió"

Para estos criterios, el dueño del complejo mira la agenda del miércoles 4. Ese día hay:

| | Cancha | Horario | Qué es | Jugador |
|---|---|---|---|---|
| A | Cancha 1 | 15:00 a 17:00 | bloqueo por mantenimiento | — |
| B | Cancha 1 | 18:00 a 19:00 | reserva *confirmada*, $30.000, seña $9.000 | Lucía Gómez, 11 5555-0101 |
| C | Cancha 1 | 20:00 a 21:00 | reserva *pendiente de seña*, creada hoy a las 09:50 | Martín Ruiz, 11 5555-0102 |
| D | Cancha 1 | 21:00 a 22:00 | reserva *cancelada* | Sofía Díaz, 11 5555-0103 |
| E | Cancha 3 | 19:30 a 21:00 | reserva *confirmada* | Pablo Torres, 11 5555-0104 |

**Ver la agenda**

- Si la consulto hoy a las 10:00, veo la Cancha 1 con A, B y C, en orden de horario, y la Cancha 3 con E.
- B muestra el nombre y el teléfono de Lucía Gómez, para poder contactarla.
- C aparece *pendiente de seña* y avisa que la seña se puede confirmar hasta las 10:20.
- D no aparece, porque está cancelada.
- Si la consulto a las 10:20 y nadie confirmó la seña de C, C ya no aparece, porque venció, aunque el sistema todavía no la haya liberado.
- Una reserva de otro complejo el miércoles 4 a las 18:00 no aparece en mi agenda.
- Si consulto un día sin reservas ni bloqueos, se me avisa que la agenda está vacía.

**Quién ve la agenda**

- Un jugador no puede ver la agenda del complejo.
- El dueño de otro complejo no puede ver mi agenda.

**Marcar "no asistió"**

Para estos criterios, es el miércoles 4 y Lucía Gómez no vino a su turno de las 18:00 (B).

*Se puede marcar*

- Si marco B a las 18:00, cuando empieza el turno, queda *no asistió*. A las 17:59 todavía no se puede.
- Si marco B a las 18:10, queda *no asistió* y Lucía pierde los $9.000 de seña.
- Después de marcar B a las 18:10, otro jugador puede reservar la Cancha 1 a las 18:30.
- Lucía ve B como *no asistió* en sus reservas.

*No se puede marcar*

- Una reserva *pendiente de seña*, aunque su turno ya haya empezado: si un jugador reservó a las 21:40 la Cancha 1 de 22:00 a 23:00, a las 22:00 la seña sigue pendiente (vence a las 22:10) y no hay seña pagada que perder.
- D, porque está cancelada.
- B si ya la marqué: se me avisa y no cambia nada.
- B, una vez marcada, no puede volver a quedar *confirmada*.
- Si quien marca no es el dueño de este complejo (un jugador o el dueño de otro complejo).

### H7 · Bloquear un horario

Para estos criterios, el dueño del complejo bloquea la Cancha 1. Hoy es el lunes 2 a las 10:00.

**Se puede bloquear**

- Si bloqueo el miércoles 4 de 15:00 a 17:00, y está libre, ese horario queda bloqueado.
- Con ese bloqueo, ningún jugador puede reservar a las 15:00 ni a las 16:00.
- Con ese bloqueo, un jugador sí puede reservar a las 14:00 y a las 17:00, porque los turnos quedan pegados al bloqueo sin pisarlo.
- Puedo bloquear un día entero, por ejemplo el jueves 5 de 08:00 a 24:00.
- Puedo bloquear con más de 14 días de anticipación, por ejemplo el lunes 30, porque el límite de 14 días es para las reservas de los jugadores.
- Puedo bloquear de 15:00 a 17:00 aunque haya una reserva cancelada a las 15:00.

**No se puede bloquear**

- De 15:00 a 17:00 si hay una reserva pendiente de seña o confirmada a las 16:00: se rechaza y se me avisa qué reserva lo impide.
- De 16:00 a 18:00 si ya hay un bloqueo de 15:00 a 17:00.
- De 15:10 a 17:00, porque los bloqueos siguen la grilla de 30 minutos.
- De 07:00 a 09:00, porque el complejo abre a las 08:00.
- Hoy de 08:00 a 09:00, porque ya pasó.
- Si quien bloquea no es el dueño de este complejo (un jugador o el dueño de otro complejo).

### H8 · Dar de alta un complejo

Para estos criterios, el admin da de alta el complejo *Los Álamos*: abre de 09:00 a 23:00, horario pico desde las 19:00, sin indicar la seña, y con la **Cancha A** (fútbol 5, turnos de 60 minutos, valle $22.000, pico $32.000). Como dueño asigna a Diego Ferreyra, que ya está registrado como jugador con `diego@example.com`. Cada criterio dice qué dato cambia.

**Se puede dar de alta**

- Con esos datos, Los Álamos queda dado de alta, con Diego como dueño y la seña en 30 %.
- Después del alta, Diego tiene el rol de dueño: puede ver la agenda de Los Álamos y bloquear horarios.
- Después del alta, un jugador ve los turnos libres de la Cancha A: el primero a las 09:00 y el último a las 22:00. El de las 18:30 cuesta $22.000 y el de las 19:00, $32.000.
- Si Diego ya es dueño de otro complejo, igual puede ser dueño de Los Álamos: queda como dueño de los dos.
- Puedo cargar canchas de distinta duración, por ejemplo la Cancha A de 60 minutos y una Cancha B de pádel de 90 minutos.
- Si indico una seña del 25 %, un turno de valle de la Cancha A tiene una seña de $5.500.
- Si la Cancha A cuesta $22.000 en valle y en pico, se acepta: el complejo cobra lo mismo todo el día.

**No se puede dar de alta**

- Sin ninguna cancha.
- Sin dueño.
- Con dos dueños, por ejemplo Diego y otra persona.
- Con un email que no es de ningún usuario registrado: se me avisa que esa persona primero se tiene que registrar.
- Si cierra a la misma hora en que abre (de 09:00 a 09:00) o antes (de 09:00 a 08:00).
- Si abre a las 09:15, porque los horarios siguen la grilla de 30 minutos.
- Con el pico desde las 08:00, porque el complejo todavía no abrió. Desde las 23:00 tampoco, porque ya cerró. Desde las 22:30 sí se acepta.
- Con una cancha de 45 minutos, porque los turnos duran 60 o 90.
- Con un precio de $0.
- Con el pico a $20.000 y el valle a $22.000, porque el pico no puede ser más barato.
- Con una seña del 0 % o del 101 %. Con 1 % y con 100 % sí se acepta.
- Si quien da de alta no es el admin (un dueño o un jugador).

### H9 · El dueño cancela una reserva

Para estos criterios, un jugador tiene una reserva **confirmada** de la Cancha 1 el sábado 7 a las 20:00, con seña de $9.000, y quien cancela es el dueño del complejo. Cada criterio dice en qué momento. Por ahora no se pide un motivo (ver "Para más adelante").

**Se puede cancelar**

- Si cancelo el jueves 5 a las 19:00 (faltan 25 h), la reserva queda cancelada y el jugador recupera los $9.000 de seña.
- Si cancelo el sábado 7 a las 19:00 (falta 1 h), el jugador igual recupera la seña, porque la cancela el dueño.
- Puedo cancelarla hasta el sábado 7 a las 19:59. A las 20:00 ya no, porque el turno empezó.
- Si la reserva todavía está *pendiente de seña*, se cancela y no hay seña que devolver.
- Antes de confirmar la cancelación, se me avisa que al jugador se le va a devolver la seña.
- Después de cancelar, otro jugador puede reservar la Cancha 1 el sábado 7 a las 20:00.
- El jugador ve la reserva *cancelada* y con la seña devuelta en sus reservas.
- Si el jugador tenía 2 reservas activas a futuro, después de la cancelación puede hacer otra.

**No se puede cancelar**

- Una reserva de otro complejo: se rechaza aunque quien cancela sea dueño.
- Una reserva que ya estaba cancelada: se me avisa y no cambia nada.
- Una reserva *pendiente de seña* que ya venció: si se creó el lunes 2 a las 10:00 y la cancelo a las 10:30, se me avisa que ya venció y no cambia nada.

## Para más adelante

Quedan fuera del alcance actual. Si alguna entra, primero se agregan sus reglas al `ROADMAP.md`.

- **Administrar el complejo.** Como dueño quiero configurar mis canchas, horarios y precios para mantener mi oferta actualizada. Por ahora, estos datos salen del seed de la Etapa 3.
- **Reportes.** Como dueño quiero ver la ocupación semanal y mensual de mis canchas para saber cómo va el negocio. Los ingresos comparados pueden ser otra historia.
- **Recordatorios.** Como jugador quiero recibir un recordatorio antes de mi turno para no olvidarme. La Etapa 13 lo plantea por email, el día anterior; acá se pidió 3 horas antes.
- **Turnos fijos.** Como jugador quiero reservar el mismo día y horario todas las semanas para asegurarle la cancha a mi grupo. Choca con R3 (14 días de anticipación) y R9 (2 reservas activas).
- **Más tiempo para confirmar la seña.** Como dueño quiero más de 30 minutos para confirmar la seña, para no perder reservas ya pagadas si me demoro. Puede ser un margen fijo mayor (por ejemplo, 45 minutos) o configurable por complejo con 30 por defecto, como el porcentaje de seña de R6. Costo: el turno queda bloqueado más tiempo para los demás jugadores. Si entra, primero se cambia R7.
- **Evitar abusos en las cancelaciones del dueño (R11).** Ideas para que un dueño no use H9 para cancelar reservas de jugadores que no le caen bien:
  - **Cierre de emergencia:** cerrar la cancha sin fricción cancelando *todas* las reservas del horario. No puede discriminar a nadie. Es una regla nueva que convive con R12, porque R12 rechaza los bloqueos comunes sobre reservas activas.
  - **Motivo obligatorio:** cada cancelación individual del dueño exige un motivo, que se le muestra al jugador.
  - **Turno sin reservar:** el horario cancelado no se puede reservar para otro jugador durante un tiempo. Costo: si la emergencia se resuelve rápido, el dueño pierde ingresos sin haber abusado.
  - **Registro:** la reserva cancelada guarda quién la canceló, cuándo y por qué. No hace falta otra tabla, porque la reserva no se borra.
  - **Alertas:** cuando un dueño cancela muy por encima del promedio de la plataforma, cuando cancela y el turno se ocupa enseguida con otro jugador, o cuando cancela una y otra vez al mismo jugador. Además, un botón de reclamo para el jugador.
  - **Trade-off:** las alertas disparan una revisión, no una sanción automática, para no castigar a un complejo con mala suerte.
- **Deshacer "no asistió" (R13).** Como dueño quiero corregir una reserva que marqué como *no asistió* por error, para que el jugador no pierda la seña injustamente. Problema: al marcarla, el resto del turno se liberó y otro jugador pudo reservarlo, así que volver a dejarla *confirmada* puede chocar con R4. Si entra, primero se cambia R13.
- **Complejos que cierran después de medianoche (R14).** Muchos complejos de fútbol 5 abren hasta la 01:00 o las 02:00, y hoy R14 exige que el cierre sea posterior a la apertura dentro del mismo día, así que no se pueden cargar. Afecta también a R1 (¿un turno de 00:30 a 01:30 es del día en que abrió el complejo o del siguiente?), a R5 (¿la madrugada del sábado es pico de fin de semana o sigue siendo viernes?) y a la agenda del día de H6. Si entra, primero se cambian R14 y R1.
- **Cambiar la fecha.** Como jugador quiero mover mi reserva a otro turno para no tener que cancelarla. Falta definir qué pasa con la seña.
