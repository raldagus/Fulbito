# Fulbito · Reservas de canchas

App web para reservar canchas de pádel y fútbol 5. El jugador busca un turno libre, reserva y paga una seña; el dueño del complejo confirma señas, bloquea horarios y ve su agenda.

> 🚧 **En desarrollo.** Estoy cerrando la etapa de análisis; después sigue el dominio con TDD. El avance está en [docs/PROGRESO.md](docs/PROGRESO.md) y en el [tablero del proyecto](https://github.com/users/raldagus/projects/1).

---

## Qué ya está hecho

**Análisis y diseño**
- **15 reglas de negocio** numeradas (horarios, superposición de turnos, precios pico y valle, seña, cancelación, permisos), que son la fuente de verdad de todo el proyecto → [docs/ROADMAP.md](docs/ROADMAP.md)
- **9 historias de usuario** con criterios de aceptación concretos, casos positivos y negativos, y bordes (turnos pegados, cancelación a 24 h exactas) → [docs/HISTORIAS.md](docs/HISTORIAS.md)
- **Escenarios en Gherkin** para reservar, cancelar y calcular precios → [docs/features/](docs/features/)
- **Bocetos mobile-first** de cuatro pantallas: grilla de turnos, confirmar reserva, mis reservas y agenda del dueño → [docs/BOCETOS.md](docs/BOCETOS.md)

**Base técnica**
- Solución .NET 10 en capas (`Domain`, `Application`, `Infrastructure` y `Api`) y proyectos de tests con xUnit para dominio, aplicación, integración de la API y escenarios BDD.
- SQL Server 2022 en Docker con `docker-compose`.
- Trabajo en sprints de 2 semanas con GitHub Projects, rama `main` protegida y cada cambio por pull request.

---

## Roles

| Rol | Qué puede hacer |
|---|---|
| **Jugador** | Ver turnos libres, reservar, pagar la seña, ver sus reservas y cancelar. |
| **Dueño** | Confirmar señas, bloquear horarios, ver la agenda y marcar quién no asistió. |
| **Admin** | Dar de alta complejos, sus canchas y su dueño. |

---

## Stack

**Ya configurado:** .NET 10, ASP.NET Core Web API, SQL Server 2022 en Docker, xUnit, GitHub Projects

**Planificado:** Entity Framework Core, Reqnroll (BDD), React, tests E2E, GitHub Actions

---

## Próximos pasos

1. Diagrama entidad-relación.
2. Dominio con TDD (superposición de turnos, precios, seña).
3. Persistencia con EF Core y SQL Server.
4. Casos de uso, API y tests de integración.
5. BDD: ejecutar los escenarios Gherkin con Reqnroll.
6. Autenticación y roles.
7. Frontend en React y tests de punta a punta.
8. CI con GitHub Actions y despliegue.

El detalle de cada etapa y cuándo se considera terminada está en [docs/ROADMAP.md](docs/ROADMAP.md).

---

## Ejecución local

Requisitos: [.NET 10 SDK](https://dotnet.microsoft.com/download) y Docker.

```bash
cp .env.example .env
docker compose up -d        # levanta SQL Server
cd backend
dotnet build
dotnet test
```

---

## Cómo lo desarrollo

Es un proyecto de aprendizaje: lo construyo con Claude Code como tutor, paso a paso y con el objetivo de entender y poder explicar cada decisión. La configuración de ese flujo está en `CLAUDE.md` y `.claude/`.

---

## Autora

**Agustina Leiva Daza** ([@raldagus](https://github.com/raldagus))
**Portfolio:** https://portafolio-gamma-two-53.vercel.app/
Catamarca, Argentina
