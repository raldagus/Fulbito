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
