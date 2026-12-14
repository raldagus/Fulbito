# Bocetos

Qué datos y qué botones tiene cada pantalla. Sin diseño ni colores: eso se decide en las Etapas 9 y 10.
Mobile-first (REPASO §19). Los ejemplos usan los datos de `HISTORIAS.md` ("hoy" es el lunes 2 de noviembre de 2026, a las 10:00).

Pantallas: grilla de turnos (H1), **confirmar reserva (H2)**, mis reservas (H3) y agenda del dueño (H6).

---

## Grilla de turnos (H1)

El jugador elige un día y una cancha, y ve qué turnos puede reservar.

```
┌──────────────────────────────┐
│ Turnos                       │
├──────────────────────────────┤
│ Fecha   [ Mié 4 de nov  ▾ ]  │
│ Cancha  [ Cancha 1      ▾ ]  │
├──────────────────────────────┤
│  ...                         │
│ [ 17:30   libre   $20.000 ]  │
│ [ 18:00   libre   $30.000 ]  │
│ [ 18:30   libre   $30.000 ]  │
│ [ 19:00   libre   $30.000 ]  │
│   19:30   no disponible      │
│   20:00   no disponible      │
│   20:30   no disponible      │
│ [ 21:00   libre   $30.000 ]  │
│  ...                         │
└──────────────────────────────┘
```

Ejemplo: la Cancha 1 tiene una reserva de 20:00 a 21:00 (criterios de H1).

**Datos**

- Fecha y cancha elegidas.
- Cada turno muestra la hora y su estado escrito: *libre* (con el precio) o *no disponible* (R4, R5). El estado no se marca solo con un color (§19).

**Botones**

- **Selector de fecha y de cancha:** cambian los turnos que se muestran.
- **Cada turno libre es un botón:** lleva a *Confirmar reserva*. Los no disponibles no se pueden tocar.

---

## Confirmar reserva (H2)

El jugador eligió un turno libre en la grilla y está por reservarlo.

```
┌──────────────────────────────┐
│ ←  Confirmar reserva         │
├──────────────────────────────┤
│ Cancha 1 · fútbol 5          │
│ Miércoles 4 de noviembre     │
│ 20:00 a 21:00                │
│                              │
│ Precio            $30.000    │
│ Seña (30 %)        $9.000    │
│                              │
│ ⓘ La reserva queda pendiente │
│   de seña. Tenés 30 minutos  │
│   para pagarla.              │
│                              │
│ [   Confirmar reserva    ]   │
│ [        Volver          ]   │
└──────────────────────────────┘
```

**Datos**

- Cancha, día y horario de inicio a fin (sin que el jugador tenga que calcular la duración).
- Precio y seña (R5, R6).
- Aviso de qué pasa después: queda *pendiente de seña* y hay 30 minutos para pagarla (R6, R7).

**Botones**

- **Confirmar reserva:** crea la reserva.
- **Volver:** regresa a la grilla sin reservar.

---

## Mis reservas (H3)

El jugador ve sus reservas: las próximas arriba y el historial abajo. Ejemplo con las reservas A a E de los criterios de H3, consultando el lunes 2 a las 10:00.

```
┌──────────────────────────────┐
│ Mis reservas                 │
├──────────────────────────────┤
│ PRÓXIMAS                     │
│ ┌──────────────────────────┐ │
│ │ Mié 4 · 15:00 a 16:30    │ │
│ │ Cancha 3 · pádel         │ │
│ │ $24.000 · seña $7.200    │ │
│ │ Pendiente de seña        │ │
│ │ ⓘ Confirmá la seña antes │ │
│ │   de las 10:20.          │ │
│ │ [ Cancelar ]             │ │
│ └──────────────────────────┘ │
│ ┌──────────────────────────┐ │
│ │ Sáb 7 · 20:00 a 21:00    │ │
│ │ Cancha 1 · fútbol 5      │ │
│ │ $30.000 · seña $9.000    │ │
│ │ Confirmada               │ │
│ │ ⓘ Si cancelás ahora,     │ │
│ │   recuperás la seña.     │ │
│ │ [ Cancelar ]             │ │
│ └──────────────────────────┘ │
│                              │
│ HISTORIAL                    │
│ Sáb 7 · 18:00   Cancelada,   │
│   Cancha 1      seña devuelta│
│ Sáb 31/10 · 10:00            │
│   Cancha 3      No asistió   │
│ Jue 29/10 · 19:00            │
│   Cancha 1      Confirmada   │
└──────────────────────────────┘
```

**Datos**

- Cada reserva muestra día, horario, cancha, precio, seña y estado escrito. El precio y la seña son los que se pactaron al reservar.
- *Próximas* va de la más cercana a la más lejana; *Historial*, de la más reciente a la más vieja.
- Una *pendiente de seña* avisa hasta qué hora hay que confirmar la seña (R7).
- Una *confirmada* avisa si al cancelar ahora se recupera la seña o se pierde (R8).
- Sin reservas: "Todavía no reservaste" y un botón para ver los turnos libres.

**Botones**

- **Cancelar:** solo en *Próximas*. Antes de cancelar, se pide confirmación con el mismo aviso sobre la seña (H4).
- **Ver turnos libres:** solo cuando no hay reservas; lleva a la grilla.
