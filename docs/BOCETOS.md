# Bocetos

Qué datos y qué botones tiene cada pantalla. Sin diseño ni colores: eso se decide en las Etapas 9 y 10.
Mobile-first (REPASO §19). Los ejemplos usan los datos de `HISTORIAS.md` ("hoy" es el lunes 2 de noviembre de 2026, a las 10:00).

Pantallas: grilla de turnos (H1), **confirmar reserva (H2)**, mis reservas (H3) y agenda del dueño (H6).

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
