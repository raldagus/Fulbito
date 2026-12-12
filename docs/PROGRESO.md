# Progreso

Claude Code actualiza este archivo al final de cada paso. Vos también podés editarlo.

**Etapa actual:** 1 · Descubrimiento
**Próximo paso:** 1.3 Features Gherkin de R1, R4, R5 y R8 en `docs/features/`

**GitHub Project:** https://github.com/users/raldagus/projects/1

## Etapas

- [x] 0 · Preparación
- [ ] 1 · Descubrimiento (historias, Gherkin, bocetos, DER)
- [ ] 2 · Dominio con TDD
- [ ] 3 · Persistencia (EF Core + SQL Server + índice anti-superposición)
- [ ] 4 · Casos de uso y API
- [ ] 5 · Tests de integración
- [ ] 6 · Docker (Dockerfile, compose de la app completa, registro)
- [ ] 7 · BDD con Reqnroll
- [ ] 8 · Autenticación y roles
- [ ] 9 · Base del frontend
- [ ] 10 · Funcionalidades del frontend
- [ ] 11 · Tests E2E
- [ ] 12 · CI con GitHub Actions (deploy en Azure, más adelante)
- [ ] 13 · Extras
- [ ] 14 · Portfolio y entrevista

## Pasos completados

<!-- Formato: - [x] 2.1 SeSuperponeCon con Theory de bordes · REPASO §5 §6 · commit abc123 -->
- [x] 0.1 Repo en GitHub: `.gitignore` (plantilla VisualStudio + Node/Vite/Playwright), README y `main` protegida con un ruleset · REPASO §1 · commit 8313763
- [x] 0.2 Kit en GitHub (CLAUDE.md, docs/, .claude/, compose, .env.example) por rama `etapa-0-preparacion` + PR · REPASO §1 · commit 16f21fd
- [x] 0.3 SQL Server 2022 en Docker; conexión desde SSMS a `localhost,1433` con `sa` (`@@VERSION` → Developer Edition on Linux) · REPASO §22 · commit 3ad6a76
- [x] 0.4 Solución `backend/Fulbito.slnx` + 4 proyectos de `src` (Application→Domain, Infrastructure→Application, Api→Application+Infrastructure, sin ejemplos de plantilla) y 4 de `tests` con xUnit v3 + VSTest en net10.0 (Domain.Tests→Domain, Application.Tests→Application, Api.IntegrationTests→Api, Specs→Application). `dotnet build` 0 warnings, `dotnet test` 0 tests con exit code 0 · REPASO §4 §6 · commits 76b7ca2, ccd9882
- [x] 0.5 GitHub Project `Fulbito` público y vinculado al repo, con `Status` e `Iteration` (sprints de 2 semanas desde 2026-11-02); reemplaza a Azure DevOps, el grant de Pipelines y la cuenta de Azure · REPASO §25
- [x] 0.6 (antes 0.8) Flujo rama → PR → merge practicado con los PRs #1 y #2 (docs) y el PR #3 (`etapa-0-preparacion`: 0.3–0.4, 6 commits) con *Create a merge commit* · REPASO §1 · merge d308f96
- [x] 1.1 Historias de usuario: 8 en `docs/HISTORIAS.md` (H1–H8, cada una con sus reglas) y 5 para más adelante; paso 3b (alta de complejos y dueños, H8) agregado a la Etapa 8 · REPASO §14 §25 · commit 63ba96c
- [x] 1.2 Criterios de aceptación de las 9 historias: datos de ejemplo fijos (complejo 08–24 h, pico desde 18:00, "hoy" = lunes 2/11/2026 10:00) y H2 con 6 criterios positivos y 9 negativos, incluidos superposición exacta, parcial y turnos pegados · REPASO §14 §6 §8 · commit 31834b9
  - H4 (tu turno, revisado): 7 criterios positivos y 3 negativos, con el borde de 24 h exactas. R8 ampliada ("antes de que empiece el turno") y regla nueva **R11** (solo quien reservó cancela), sumada a la Etapa 8 junto con R10 · commit 9b62805
  - H5: 3 criterios positivos, 5 negativos y 2 de "si nadie confirma" (el turno se libera y la reserva deja de contar para R9). El vencimiento se evalúa con el "ahora" al confirmar, no con lo que dejó el proceso automático · REPASO §8 §10 · commit 20b189f
  - H7 (tu turno, revisado): 6 criterios positivos y 6 negativos. Regla nueva **R12** (los bloqueos siguen la grilla, están dentro del horario de apertura, no pueden estar en el pasado ni superponerse, y no tienen límite de anticipación). **R11** con una excepción: el dueño puede cancelar reservas de su complejo y siempre se devuelve la seña, lo que da lugar a la historia nueva **H9** (sus criterios los escribe Agustina). Las ideas contra el abuso quedaron en "Para más adelante" · commit 8941e83
  - H1: 12 criterios de consulta (qué turnos aparecen, precio, qué deja de estar libre, tiempo). Precios de la Cancha 3 en los datos de ejemplo (valle $24.000, pico $36.000). Agustina revisó con el checklist y pidió separar un criterio que mezclaba tres situaciones y completar los inicios bloqueados por la reserva de 20:00 a 21:00 · REPASO §9 §10 §14 · commit 923a64f
  - Comando `/revisar-criterios <historia> [criterios pegados]` con el checklist (datos concretos, lado positivo, "para qué", una situación y un resultado, lenguaje del dominio): primero autoevaluación, después marca qué falla y dónde, sin reescribir · commit d832439
  - H3: 16 criterios sobre 5 reservas fijas (A–E): qué aparece, *Próximas* (la más cercana primero) e *Historial* (la más reciente primero), qué muestra cada una y el tiempo. Agustina recorrió las reglas una por una y encontró los huecos (pasadas, orden, vencer mientras se mira). Decisiones: una confirmada pasada **no** cambia de estado (se ve en el historial); una cancelada va al historial aunque su turno sea futuro; se pasa al historial cuando el turno **termina**; el precio y la seña se muestran como se pactaron (snapshot); "vencida" y la seña que se recuperaría se calculan con el "ahora" de la consulta. **No asistió** se muestra en H3 y se va a cubrir como criterio en **H6** (la historia tiene que decir que el dueño lo marca) · REPASO §8 §14 · commit d7295ae
  - Regla nueva **R13** ("no asistió": solo sobre una *confirmada*, desde que empieza el turno; la seña no se devuelve y la reserva deja de estar activa, así que el resto del turno se libera). H6 suma "marcar quién no vino" (Agustina la dejó junta: se marca desde la agenda y no es grande para un sprint) y la tabla de H3 pasa a R5, R6, R7, R8 y R13 · commits 8847968, 68ab294
  - H6: 18 criterios sobre 5 elementos fijos del miércoles 4 (bloqueo, confirmada, pendiente, cancelada y otra cancha). La agenda muestra todas las canchas con nombre y teléfono, sin canceladas ni vencidas; el filtro (otros complejos) va separado del permiso (R10); "no asistió" con el borde de las 18:00 y la pendiente cuyo turno ya empezó. Agustina pidió datos concretos en el criterio de otros complejos. "Deshacer no asistió" quedó en "Para más adelante" · commits fda35ed, b4be26c
  - Reglas nuevas **R14** (configuración válida del complejo: un dueño, al menos una cancha, grilla, pico dentro del horario, 60 o 90 min, precios > $0 con pico ≥ valle, seña entre 1 y 100 %) y **R15** (solo el admin da de alta). Agustina las separó porque los permisos van aparte, como R10 y R11 · commit a4a10b3
  - H8: el admin carga el complejo completo con sus canchas y asigna como dueño a un usuario ya registrado. 7 criterios positivos y 12 negativos sobre *Los Álamos* (un dato distinto por criterio). Agustina detectó que R14 no permite cerrar después de medianoche → "Para más adelante" (afecta R1, R5 y H6) · commits dce8b12, 82c9d3d
  - H9: la escribió Claude a pedido de Agustina (estaba prevista como "tu turno"). Usa la misma reserva que H4 para contrastar la excepción de R11: a 1 h del turno, en H4 se pierde la seña y en H9 se devuelve. El motivo obligatorio sigue en "Para más adelante". Agustina sumó el criterio de la pendiente vencida, que se agregó también a H4 · commits 4318060, 68cd570

## Preguntas para repasar

Preguntas de entrevista que costaron. `/siguiente` y `/entrevista` las vuelven a hacer más adelante.

<!-- - (§10) ¿Qué pasa si dos usuarios reservan a la vez? → faltó mencionar el error 2627/2601 de clave duplicada -->
- (§1) Se commiteó un `.env` con contraseña en un repo público y después se agregó al `.gitignore`: ¿está resuelto? → creyó que `.gitignore` oculta el commit. `.gitignore` no oculta nada ni saca archivos ya trackeados; el secreto queda en la historia. Respuesta: **rotar la credencial primero**, `git rm --cached`, limpiar la historia si hace falta (filter-repo/BFG) y prevenir con push protection.
  - **Repaso 2026-11-26 (mejoró mucho):** orden correcto (rotar primero) y prevención completa. Faltó el porqué de rotar primero (forks, clones y bots ya pudieron copiar el secreto) y revisar los logs de acceso de la base. Sintaxis: `git rm --cached .env`.
- (§1) ¿Qué pasa con `git push origin main` si `main` está protegida? → respondió que "cambia la rama troncal". En realidad GitHub **rechaza** el push (la regla exige PR); pushear una feature branch sí se acepta y `main` solo cambia al mergear el PR.
- (§22) ¿Por qué desde SSMS no funciona `Server=sql,1433`? → dijo que "igual usaría localhost". En realidad **no resuelve**: `sql` y `fulbito-sql-1` son nombres del DNS interno de la red de Compose, solo visibles para otros contenedores. Desde el host se entra por el puerto publicado (`localhost,1433`); contenedor a contenedor, por `sql,1433`.
- (§4) ¿A qué referencian los proyectos de tests? → mezcló referencias con "los tests tienen que ser independientes". La independencia es de **estado en ejecución** (un test no depende de otro); las referencias son de **compilación**: cada proyecto de tests referencia la capa que prueba (Domain.Tests→Domain, Application.Tests→Application, Api.IntegrationTests→Api, Specs→Application). Ningún proyecto de `src` referencia a `tests`.
- (§4) Domain referenciando a Infrastructure → acertó el ciclo, pero le faltó el porqué arquitectónico: se pierde el aislamiento del dominio (tests unitarios sin base) y se acoplan las reglas a EF Core. La consulta va en el handler vía interfaz de Application; el dominio recibe los datos (DIP).
- (§6) Primer test y `dotnet test` dice "No hay ninguna prueba disponible": nombró bien método no público, falta de runner y build viejo. Faltó la causa más común (**falta `[Fact]`/`[Theory]`**) y la herramienta de diagnóstico **`dotnet test --list-tests`** (separa descubrimiento de ejecución).
- (§1) ¿Aparecen en el PR #3 los commits de los PRs anteriores? → dijo que sí, por usar merge commit. En realidad **no**: un PR muestra solo los commits que están en la rama y no en la base (`git log main..rama`); esos ya estaban en `main`. La estrategia de merge decide **cómo** entran los commits, no **cuáles**.
- (§1) Merge commit, squash o rebase: eligió bien merge commit, pero argumentó "deja `main` intacto para desplegar" (falso: `main` cambia con cualquier estrategia; lo que lo mantiene desplegable son los PRs revisados y el CI). Argumento correcto: conserva cada commit (la historia `test:` → `feat:` → `refactor:` de TDD).
- (§1) Rebase and merge: acertó que cambian los hashes (cambian el padre y el committer), pero faltó el problema: quien ya tenía la rama queda con commits "duplicados" y conflictos al integrar. Regla: no reescribir historia de ramas compartidas.
- (§25) **Repaso 2026-11-04 (mejoró):** acertó Iteration en la planificación, arrastre al sprint siguiente y que `Closes` no reemplaza la revisión. Siguió diciendo "el merge con Closes lo lleva a Done": falta separar los dos mecanismos (`Closes` cierra el issue y el workflow *Item closed* mueve la tarjeta) y nombrar el pase manual a `In Progress`.
- (§19 §25) Historias de usuario (1.1): se enfocó en funcionalidades periféricas (reportes, recordatorios, turnos fijos) y **olvidó la historia central, "reservar un turno"**, más confirmar seña y bloquear. Mezcló roles (admin viendo datos de reservas → es el dueño) y un beneficio falso ("para no perder mi seña", cuando R8 dice que con menos de 24 h se pierde). Para chequear: cruzar las historias con las reglas y ver que ninguna quede sin cubrir.
- (§14) Criterios de H2: cubrió R1 (incluido el turno que termina después del cierre), R3 (14 días) y R9. **Le faltó R4, la regla central** (turno ocupado, bloqueo, cancelada que libera), más el pasado (R3), la grilla (R2), el precio (R5) y el estado *pendiente de seña* (R6). Usó datos vagos ("esa misma semana") y "horario laboral" en vez de "horario de apertura". Método: recorrer las reglas una por una, con un criterio positivo y uno negativo por regla y datos fijos.
- (§14) Criterios de H4 (tu turno): puso "menos de 24 h" en "No se puede cancelar" aunque igual se cancela (mezcló **¿puedo cancelar?** con **¿recupero la seña?**). Dijo que una reserva pendiente de seña no se puede cancelar, lo que contradice R6 (ya es una reserva: ocupa el turno y cuenta para R9). Usó un borde impreciso ("menos de 23:59 h") e incluyó un proceso fuera del sistema ("la cancha se comunica"). Bien: el permiso de quien reservó y el turno que se libera.
- (§14) Criterios de H7 (tu turno): **muy buenas decisiones con sus porqués** (rechazar el bloqueo sobre una reserva, no superponer bloqueos, la grilla), pero escribió **reglas y no criterios**: sin datos concretos, sin lado positivo y sin el "para qué" (comprobar que nadie reserva sobre el bloqueo). Faltó el pasado y precisar "dueño **de este** complejo". Volvió a escribir "cliente" en vez de jugador (2.ª vez). No vio el choque con R11 ("el dueño cancela", cuando solo podía el jugador).
- (§25) Pedido en mitad del sprint: bien (preguntar el porqué, al backlog, no tocar el sprint). Faltó: la regla nueva se escribe primero en la tabla del ROADMAP y se explica su impacto en R3/R9.
- (§25) Recorrido de un issue hasta Done: buen orden general y buena mención de TDD y de la revisión del diff. Faltó decir qué mueve la tarjeta (`In Progress` a mano; a `Done` la lleva el workflow *Item closed* del Project, porque `Closes #7` solo cierra el issue) y el sprint (`Iteration`). Ojo: contó como actual el CI obligatorio, que todavía no existe (workflow en la Etapa 5, required checks en la 12).
- (§14) Predicción de H6 ("no asistió" solo sobre confirmadas): conclusión correcta, pero con un porqué falso ("una pendiente ya estaría vencida antes del turno"). Contraejemplo: reservar a las 19:45 un turno de las 20:00 → a las 20:00 sigue pendiente (vence a las 20:15). El porqué correcto: "no asistió" castiga perdiendo una seña pagada, y una pendiente no la tiene. Hábito: buscar el contraejemplo del propio argumento. Bien: R13 al ROADMAP primero, sin pista, y el argumento "no venir no puede ser mejor que cancelar tarde".

## Dudas y notas

<!-- Lo que quedó pendiente de entender o investigar -->
- **Cambio de nivel (2026-12-12):** trabajamos a nivel junior, lo básico de cada tema y paso a paso (reglas en `CLAUDE.md`, sección "Nivel"). Una sola pregunta por paso, 3 a 5 escenarios por feature y lo avanzado marcado con "(extra)". En "Preguntas para repasar" se anota solo el tema. Los criterios que quedaron fuera de las features siguen en `HISTORIAS.md`.
- **Cambio de plan (2026-10-29):** Microsoft bloqueó la creación de la cuenta ("Account creation has been blocked", 2026-10-26) y además Azure DevOps exige una suscripción de Azure con tarjeta para crear la organización. Se reemplaza Azure Boards por **GitHub Projects + Issues** (commits con `#<issue>` en vez de `AB#<id>`) y Azure Pipelines por **GitHub Actions** (gratis en repos públicos, sin grant). Los pasos 0.5–0.7 se reemplazan por el 0.5 (GitHub Project) y el viejo 0.8 pasa a ser 0.6. Azure DevOps y el deploy en Azure pueden sumarse más adelante; si se suma Azure, lo primero es la alerta de presupuesto.
- Identidad de Git: autor = `user.name`/`user.email` de la config global (`raldagus <raldagus98@gmail.com>`); push = cuenta `raldagus` del Git Credential Manager. Verificar que ese mail esté agregado en GitHub (Settings → Emails) para que los commits se vinculen al perfil.
- Contraseña de SQL cambiada en `.env` antes de crear el volumen `sqldata` → la clave nueva es la vigente.
- En la PC hay **otro SQL Server en Windows** (`MSSQLSERVER`, 16.0.1000.6) con TCP deshabilitado (solo DAC en 127.0.0.1:1434), así que no choca con el 1433 de Docker. En SSMS usar siempre `localhost,1433` (o `tcp:localhost,1433`): con `localhost` o `.` a secas puede entrar por Shared Memory a la instancia de Windows. Chequeo: `@@VERSION` dice "on Linux" (Docker) u "on Windows" (local).
- SSMS no pidió *Trust server certificate*: probablemente su versión usa Encrypt=Optional por defecto (conexión sin cifrar). Verificar en Options → Connection Properties.
- El contenedor queda apagado si se cierra Docker Desktop o se reinicia la PC (`Restart=no`). Volver a levantar con `docker compose up -d`. Evaluar `restart: unless-stopped` en la Etapa 6.
- Solución en formato `.slnx` (default del SDK 10). VS 2022 17.14 no soporta .NET 10 → se usa VS Code + C# Dev Kit.
- La plantilla `webapi` agrega el paquete `Microsoft.AspNetCore.OpenApi` (documento OpenAPI). En la Etapa 4 se suma Scalar como UI.
- Tests: xUnit v3 con **VSTest** (`xunit.v3.mtp-off`, `xunit.runner.visualstudio`, `Microsoft.NET.Test.Sdk`), plantillas instaladas con `dotnet new install xunit.v3.templates`. Con VSTest, 0 tests = aviso y exit code 0; con Microsoft.Testing.Platform sería exit code 8. Migrar a MTP más adelante si conviene (cambia paquete + `global.json`).
- **`coverlet.collector` no está instalado** (la plantilla v3 no lo trae): agregarlo en la Etapa 2 a `Domain.Tests` para medir la cobertura >90 %.
- Warning LF→CRLF al commitear: evaluar un `.gitattributes` más adelante.
- Lenguaje del dominio: se usa **jugador** (no "cliente") en historias y features. Ojo: el REPASO usa `ClienteId` en el código; decidir el nombre al llegar a la Etapa 2.
- **Decisión R3 (2026-11-07):** se puede reservar hasta 14 días exactos hacia adelante (con "hoy" lunes 2/11 10:00, el lunes 16 a las 09:00 entra y el martes 17 no). Ese borde va a ser un test en la Etapa 2.
- **Decisión R7 (2026-11-10):** se mantienen 30 minutos. La reserva vence en `ahora >= creada + 30 min`: intervalo `[creada, creada + 30 min)`, coherente con `[inicio, fin)` de R4. Creada a las 10:00, se confirma hasta las 10:29 y a las 10:30 ya venció. La idea de un margen mayor o configurable por complejo quedó en "Para más adelante" de `HISTORIAS.md`.
- **Grilla de disponibilidad (H1):** se muestran todos los turnos como *libre* (con precio) o *no disponible*, como piden las Etapas 4 y 10. El estado exacto que ve el front (ocupado, pendiente, bloqueado) se decide en la Etapa 10. Regla útil: una reserva bloquea los inicios entre `inicio − duración del turno` y `fin`, sin incluir ninguno de los dos extremos → (duración reserva + duración turno) / 30 − 1 inicios.
- **Pendiente para la Etapa 2:** si un turno que empieza justo "ahora" cuenta como pasado (borde de R3).
- **Pendiente para la Etapa 3 (trampa de `TurnosOcupados`):** una reserva *pendiente de seña* vencida (R7) se deduce del "ahora" (`EstaVencida(ahora)`), pero sus slots siguen en `TurnosOcupados` hasta que corre la limpieza. Resultado: el dominio dice "libre" y la base rechaza el INSERT de la reserva nueva por clave duplicada en `(CanchaId, SlotInicio)`. Resolverlo en el handler de crear reserva: liberar los slots de las reservas vencidas de esa cancha (y pasar la reserva a su estado de vencida) **dentro de la misma transacción**, antes de insertar. Testearlo en la Etapa 5 contra SQL Server real.
- **Decisión para la Etapa 8 (roles múltiples):** un usuario que el admin asigna como dueño (H8, R15) **sigue pudiendo reservar como jugador**. Con Identity, un usuario puede tener varios roles: al asignarlo se le **suma** el rol *Dueño*, no se le reemplaza *Jugador*. Testear que Diego, después del alta de Los Álamos, puede reservar y también ver la agenda de su complejo.
- **Pendiente para la Etapa 8 (ver mis reservas):** el criterio de H3 "una reserva de otro jugador no aparece" no sale de ninguna regla de negocio (R11 habla de cancelar, no de ver). Es autorización por recurso: cubrirlo en el paso 4 de la Etapa 8.
- **Pendiente para la Etapa 2 (reglas nuevas):** la lista de la Etapa 2 llega hasta R9 (más 7b, 8 y 9). Faltan ciclos de TDD para **R13** (`Reserva.MarcarNoAsistio(ahora)`) y **R14** (validación de la configuración de `Complejo` y `Cancha`), y el "Listo cuando" dice R1–R9. Agregarlos al ROADMAP antes de empezar la Etapa 2.
- **Pendiente para la Etapa 2:** en qué estado queda una reserva vencida. El enum del REPASO §2 no tiene `Vencida`; decidir si es un estado propio o se usa `Cancelada`.
- Turnos fijos semanales: candidata para la Etapa 13 (ya figura en Extras); choca con R3 y R9, así que si entra necesita una regla nueva en el ROADMAP.
