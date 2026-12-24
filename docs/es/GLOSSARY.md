[English](../../GLOSSARY.md) | **Español**

# Glosario

| Término | Qué significa |
|---|---|
| **ADR** | Registro de decisión de arquitectura: documento corto que explica una decisión técnica, las opciones consideradas y por qué se eligió una |
| **Agente de código** (Coding Agent) | Rol que implementa paquetes de trabajo acotados y abre pull requests |
| **AGENTS.md** | Archivo de instrucciones que los agentes de código leen al empezar a trabajar en un repositorio. `CLAUDE.md` cumple el mismo rol para Claude Code |
| **API** | Forma en que dos sistemas se comunican |
| **Arquitecto IA / Revisor** (AI Architect / Reviewer) | Rol que diseña especificaciones, planifica paquetes de trabajo, escribe o revisa pruebas de aceptación y revisa pull requests |
| **Backlog** | Lista ordenada de lo pendiente |
| **CI/CD** | Integración continua (pruebas automáticas en cada cambio) y despliegue continuo (publicación automática) |
| **CLI** | Programa que se usa escribiendo comandos en una terminal, como `gh` |
| **CODEOWNERS** | Archivo que asigna dueños a rutas de un repositorio. Los cambios en rutas con dueño necesitan la revisión del dueño |
| **Commit** | Cambio guardado en Git, con un mensaje que lo describe |
| **Criterio de aceptación** (acceptance criteria) | Condición comprobable que dice cuándo algo está bien hecho ("Dado... cuando... entonces...") |
| **Cuenta de máquina (bot)** | Cuenta de GitHub que usa solo un agente, con el mínimo permiso que necesita |
| **Datos sintéticos** | Datos inventados que parecen reales, pero no son de nadie |
| **Definición de terminado** (Definition of Done) | Lista de condiciones que deben cumplirse para dar un trabajo por terminado (`checklists/definition-of-done.md`) |
| **Dependencia** | Biblioteca de terceros que usa el código |
| **Desarrollo guiado por especificación** (spec-driven development) | Escribir especificaciones y criterios de aceptación antes del código, y construir contra ellos |
| **Despliegue** (deploy) | Publicar una versión en un ambiente |
| **Diff** | Conjunto de líneas agregadas y eliminadas por un cambio |
| **Especificación funcional** | Documento que dice exactamente qué hace el sistema, sin decir cómo se programa |
| **Etiqueta** (label) | Marca en un issue de GitHub. En la fábrica, le dice a la automatización que el issue está listo |
| **Gateway de modelos** | Punto único de acceso a los modelos de IA, con límites y costo por ejecución |
| **Git / GitHub** | Git guarda la historia del código; GitHub aloja los repositorios y los pull requests |
| **Issue** | Ticket de GitHub. En la fábrica, cada paquete de trabajo se entrega al Agente de código como un issue |
| **Líder humano** (Human Lead) | Persona que decide, aprueba las etapas y aprueba cada merge |
| **Log** | Registro de lo que hizo un sistema o un agente, usado para investigar errores y eventos |
| **main** | Rama principal: siempre funciona y es lo que se lanza |
| **Merge (fusionar)** | Aceptar un pull request en `main` |
| **Mock / stub** | Reemplazo falso de una pieza de código usado en pruebas. Útil para aislar dependencias, peligroso cuando reemplaza el código que se está probando |
| **Modelo C4** | Forma de dibujar un sistema en cuatro niveles de detalle: contexto, contenedores, componentes y código |
| **Paquete de trabajo (PT / WP)** | Encargo acotado para quien construye, con alcance, criterios de aceptación y pruebas |
| **Prompt** | Texto que le das a un modelo de IA |
| **Protección de rama** (branch protection) | Reglas de GitHub que dicen qué debe cumplirse antes de que algo entre en una rama |
| **Prototipo exploratorio** (exploratory prototype) | Experimento corto y descartable, también llamado spike, que responde una pregunta antes de escribir la especificación (etapa 3b) |
| **Prueba** (test) | Código que verifica que otro código hace lo que debe |
| **Prueba de aceptación** (acceptance test) | Prueba automática que verifica que el sistema cumple un criterio de aceptación. En la fábrica, las pruebas de aceptación se escriben antes del código y quedan protegidas por CODEOWNERS |
| **Prueba de caracterización** | Prueba que registra lo que hace hoy un código existente, antes de cambiarlo |
| **Puerta** (gate) | Condición que se debe cumplir para pasar a la etapa siguiente |
| **Puerta de calidad** (Quality Gate) | Combinación de CI real de punta a punta, pruebas de aceptación protegidas y aprobación humana del merge |
| **Pull request (PR)** | Solicitud para integrar una rama en `main`; ahí se prueban y revisan los cambios |
| **Rama** (branch) | Copia de trabajo del código donde se hace una tarea sin afectar `main` |
| **Refactor** | Reorganizar el código sin cambiar lo que hace |
| **Repositorio** | Carpeta del código con toda su historia |
| **Requisito no funcional** | Cómo debe comportarse el sistema (seguridad, velocidad, disponibilidad), a diferencia de qué hace |
| **Runner** | Programa o máquina que lanza al agente o los trabajos de la CI |
| **SAST** | Análisis automático del código fuente en busca de fallas de seguridad |
| **SBOM** | Lista de materiales de software: todos los componentes de software incluidos en una versión |
| **SDLC** | Ciclo de vida del desarrollo de software: las etapas de un proyecto |
| **Secreto** | Clave, token o contraseña. Nunca va en el código |
| **SemVer** | Forma estándar de numerar versiones: MAYOR.MENOR.PARCHE |
| **Staging** | Ambiente idéntico a producción, usado para probar antes de lanzar |
| **Token** | Unidad de texto con que los modelos miden y cobran el uso. También es una clave de acceso: ver Secreto |
