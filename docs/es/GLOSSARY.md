[English](../../GLOSSARY.md) | **Español**

# Glosario

| Término | Qué significa |
|---|---|
| **Criterio de aceptación** (acceptance criteria) | Condición comprobable que dice cuándo algo está bien hecho ("Dado... cuando... entonces...") |
| **Prototipo exploratorio** (exploratory prototype) | Experimento corto y descartable, también llamado spike, que responde una pregunta antes de escribir la especificación (etapa 3b) |
| **Prueba de aceptación** (acceptance test) | Prueba automática que verifica que el sistema cumple un criterio de aceptación. En la fábrica, las pruebas de aceptación se escriben antes del código y quedan protegidas por CODEOWNERS |
| **ADR** | Registro de decisión de arquitectura: documento corto que explica una decisión técnica, las opciones consideradas y por qué se eligió una |
| **AGENTS.md** | Archivo de instrucciones que los agentes de código leen al empezar a trabajar en un repositorio. `CLAUDE.md` cumple el mismo rol para Claude Code |
| **Arquitecto IA / Revisor** (AI Architect / Reviewer) | Rol que diseña especificaciones, planifica paquetes de trabajo, escribe o revisa pruebas de aceptación y revisa pull requests |
| **API** | Forma en que dos sistemas se comunican |
| **Backlog** | Lista ordenada de lo pendiente |
| **Rama** (branch) | Copia de trabajo del código donde se hace una tarea sin afectar `main` |
| **CI/CD** | Integración continua (pruebas automáticas en cada cambio) y despliegue continuo (publicación automática) |
| **CODEOWNERS** | Archivo que asigna dueños a rutas de un repositorio. Los cambios en rutas con dueño necesitan la revisión del dueño |
| **Agente de código** (Coding Agent) | Rol que implementa paquetes de trabajo acotados y abre pull requests |
| **Commit** | Cambio guardado en Git, con un mensaje que lo describe |
| **Definición de terminado** (Definition of Done) | Lista de condiciones que deben cumplirse para dar un trabajo por terminado (`checklists/definition-of-done.md`) |
| **Dependencia** | Biblioteca de terceros que usa el código |
| **Despliegue** (deploy) | Publicar una versión en un ambiente |
| **Diff** | Conjunto de líneas agregadas y eliminadas por un cambio |
| **Especificación funcional** | Documento que dice exactamente qué hace el sistema, sin decir cómo se programa |
| **Git / GitHub** | Git guarda la historia del código; GitHub aloja los repositorios y los pull requests |
| **Líder humano** (Human Lead) | Persona que decide, aprueba las etapas y aprueba cada merge |
| **Issue** | Ticket de GitHub. En la fábrica, cada paquete de trabajo se entrega al Agente de código como un issue |
| **Log** | Registro de lo que hizo un sistema o un agente, usado para investigar errores y eventos |
| **main** | Rama principal: siempre funciona y es lo que se lanza |
| **Mock / stub** | Reemplazo falso de una pieza de código usado en pruebas. Útil para aislar dependencias, peligroso cuando reemplaza el código que se está probando |
| **Pull request (PR)** | Solicitud para integrar una rama en `main`; ahí se prueban y revisan los cambios |
| **Puerta de calidad** (Quality Gate) | Combinación de CI real de punta a punta, pruebas de aceptación protegidas y aprobación humana del merge |
| **Refactor** | Reorganizar el código sin cambiar lo que hace |
| **Repositorio** | Carpeta del código con toda su historia |
| **Requisito no funcional** | Cómo debe comportarse el sistema (seguridad, velocidad, disponibilidad), a diferencia de qué hace |
| **SAST** | Análisis automático del código fuente en busca de fallas de seguridad |
| **SBOM** | Lista de materiales de software: todos los componentes de software incluidos en una versión |
| **SDLC** | Ciclo de vida del desarrollo de software: las etapas de un proyecto |
| **Secreto** | Clave, token o contraseña. Nunca va en el código |
| **SemVer** | Forma estándar de numerar versiones: MAYOR.MENOR.PARCHE |
| **Desarrollo guiado por especificación** (spec-driven development) | Escribir especificaciones y criterios de aceptación antes del código, y construir contra ellos |
| **Staging** | Ambiente idéntico a producción, usado para probar antes de lanzar |
| **Prueba** (test) | Código que verifica que otro código hace lo que debe |
| **Paquete de trabajo (PT / WP)** | Encargo acotado para quien construye, con alcance, criterios de aceptación y pruebas |
