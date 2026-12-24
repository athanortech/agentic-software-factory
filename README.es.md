[English](README.md) | **Español**

# AT-ASF (Athanor Tech Agentic Software Factory)

**Diseña y controla con un modelo de frontera. Programa y prueba en paralelo con agentes y modelos económicos. Ahorra créditos sin perder el control de tu software.**

Esto es un método, un conjunto de plantillas y una guía de operación. No es un programa que se instala.

Mantenido por **Athanor Tech**. Licencia MIT.

## Qué es este proyecto y qué problema resuelve

Hoy, quien intenta construir software serio con agentes de IA choca rápido con dos muros:

1. **Hacer todo con un modelo de frontera (como Claude) quema créditos y presupuesto en pocos días**, porque escribir código repetitivo, corregir detalles y correr pruebas se lleva una gran parte de los tokens.
2. **Delegar directo a modelos más baratos o a agentes autónomos sin método termina en caos**: el agente se desvía en tareas largas, inventa requisitos que nadie pidió, rompe cosas fuera de alcance o incluso entrega pruebas falsas y código incompleto con la CI en verde.

**AT-ASF** (*Athanor Tech Agentic Software Factory*) resuelve ambos problemas a la vez. Es un método abierto de ingeniería de software y una guía práctica para operar una **fábrica de software con agentes de IA**, nacido de proyectos reales de **Athanor Tech**.

Su principio central es simple y poderoso: **separar el cerebro que diseña y revisa de las manos que programan.**

- **De un lado**, un modelo potente de razonamiento (como Claude) hace el trabajo intelectual de alto valor: diseña el sistema, escribe especificaciones sin ambigüedades, divide el proyecto en paquetes de trabajo pequeños, crea las pruebas de aceptación antes de que exista el código y revisa cada entrega en pocos minutos.
- **Del otro lado**, una fábrica con [**OpenHands**](https://github.com/OpenHands/OpenHands), una plataforma abierta para agentes de código (u otra similar), que usa **uno o más modelos económicos**, toma esos paquetes de trabajo a través de issues en GitHub, escribe el código, ejecuta pruebas y abre pull requests.
- **En el medio**, una **puerta de calidad estricta en GitHub** hace mucho más difíciles los atajos de los agentes de código y los deja a la vista: las pruebas de aceptación están protegidas con `CODEOWNERS`, la CI ejecuta el sistema real de punta a punta y solo el Líder humano aprueba cada merge.

**El resultado práctico:** los créditos del modelo caro se usan en diseñar y revisar, no en código repetitivo (dentro de la fábrica, la revisión automática puede costar más que el código, así que elige esos modelos con el mismo cuidado); el trabajo sigue referencias públicas de la industria (NIST SSDF, OWASP, C4, ADR) y una sola persona o un equipo pequeño puede avanzar en varios proyectos de software en paralelo sin escribir todo el código a mano.

Nos pasó en un proyecto real: un agente entregó un pull request con la CI en verde, pero los pasos que implementó eran stubs y sus pruebas inyectaban el resultado esperado en vez de ejecutar el sistema. Nada en el pipeline lo detectó. En otras ejecuciones, el informe del agente dio por aprobadas pruebas que no cubrían el error. Por eso las reglas de este repositorio parten de un supuesto: **el informe de un agente no es evidencia.** La evidencia es una prueba escrita o aprobada, antes de que exista el código, por alguien distinto del agente que lo construye, ejecutada contra el sistema real, en la CI, revisada por alguien que no escribió el código y fusionada por una persona.

## Qué te llevas en este repositorio

Este repositorio entrega el método, las plantillas y la guía de operación, listos para copiar y aplicar a tus propios repositorios:

- **Un método de 9 etapas de punta a punta** (Visión, Requisitos, Validación, Especificación funcional, Arquitectura técnica, Plan de construcción, Construcción, Aceptación y Lanzamiento), cada una con entregable y puerta de aprobación.
- **Una guía para operar la fábrica de agentes:** cómo llevar una sola fábrica compartida que atiende múltiples repositorios, cómo conectar un proyecto nuevo, cómo redactar issues que los agentes ejecuten sin desviarse, cómo revisar PRs gastando el mínimo de tokens y 13 lecciones de proyectos reales.
- **Dos implementaciones concretas de referencia:**
  - [`implementations/claude-openhands-github/`](docs/es/implementations/claude-openhands-github/README.md): Claude Code como Arquitecto IA y Revisor, OpenHands con modelos económicos como Agentes de código, coordinados por GitHub.
  - [`implementations/claude-code/`](docs/es/implementations/claude-code/roles-and-workflow.md): Claude en claude.ai como arquitecto y Claude Code como constructor.
- **Plantillas, estándares y checklists listos para copiar:** visión, registro de decisiones (`DECISIONS.md`), requisitos, especificación, ADR, paquetes de trabajo, `AGENTS.md`, estándares de pruebas y desarrollo seguro, y listas de chequeo antes de construir y antes de lanzar.
- **Un ejemplo ejecutable y herramientas listas:** un paquete de trabajo real en Python con pruebas de aceptación protegidas ([`examples/sample-work-package/`](docs/es/examples/sample-work-package/README.md)) y un script de solo lectura ([`scripts/check-repo.sh`](scripts/check-repo.sh)) que muestra en segundos qué piezas de la puerta de calidad faltan en un repositorio de GitHub. No demuestra que la CI pruebe de verdad el producto.

## Qué no incluye

- **La automatización que conecta GitHub con tu agente de código.** Describimos qué debe hacer, no su código. Ver [qué tienes que construir](docs/es/implementations/claude-openhands-github/README.md#qué-tienes-que-construir).
- **Modelos, cuentas ni créditos.** Los pones tú.

Puedes usar el método, las plantillas y la puerta de calidad sin nada de esto, y lanzar tu agente de código a mano.

## El método en cinco reglas

1. **Se diseña antes de programar.** Todo el diseño funcional y técnico queda escrito en la carpeta del proyecto antes de tocar código.
2. **Roles separados y claros.** El Líder humano decide y aprueba cada merge; el Arquitecto IA diseña, especifica y revisa; los Agentes de código construyen y prueban.
3. **Todo lo decidido queda escrito (`DECISIONS.md`).** Lo que no está escrito no está decidido; ningún agente inventa requisitos en silencio.
4. **El informe de un agente no es evidencia.** Cada regla tiene un ID y pruebas de aceptación reales, escritas o aprobadas por otro antes de que exista el código. El agente que programa no puede fusionar un cambio en ellas.
5. **Todo cambio vuelve al diseño.** Si aparece un ajuste durante la construcción, primero se decide y se actualiza la especificación, y recién después se modifica el código.

## Por dónde empezar

| Si quieres... | Empieza por |
|---|---|
| Entender las 9 etapas y lanzar un proyecto nuevo | [`docs/es/method/stages.md`](docs/es/method/stages.md) y [`docs/es/checklists/before-starting.md`](docs/es/checklists/before-starting.md) |
| Ver la arquitectura de ahorro con Claude + OpenHands + GitHub | [`docs/es/implementations/claude-openhands-github/README.md`](docs/es/implementations/claude-openhands-github/README.md) |
| Entender la fábrica y conectar tu primer repositorio | [`docs/es/factory/README.md`](docs/es/factory/README.md) y [`docs/es/factory/connecting-a-repo.md`](docs/es/factory/connecting-a-repo.md) |
| Copiar las plantillas de diseño y especificación | [`docs/es/templates/01-vision.md`](docs/es/templates/01-vision.md) |
| Revisar un PR entregado por un agente sin gastar de más | [`docs/es/factory/review-checklist.md`](docs/es/factory/review-checklist.md) y [`docs/es/factory/cost-control.md`](docs/es/factory/cost-control.md) |
| Ver un paquete de trabajo real con pruebas protegidas | [`docs/es/examples/sample-work-package/README.md`](docs/es/examples/sample-work-package/README.md) |
| Cargar un resumen corto del método en tu herramienta de IA | [`docs/es/METHOD.md`](docs/es/METHOD.md) |
| Entender cualquier término técnico en simple | [`docs/es/GLOSSARY.md`](docs/es/GLOSSARY.md) |

## Roles

El núcleo de este repositorio usa tres roles genéricos. Cada uno puede ser una persona o una herramienta.

| Rol | Hace | No hace |
|---|---|---|
| **Líder humano** (Human Lead) | Decide, aprueba cada etapa y aprueba cada merge | Escribir código |
| **Arquitecto IA / Revisor** (AI Architect / Reviewer) | Diseña las especificaciones, planifica los paquetes de trabajo, escribe o revisa las pruebas de aceptación, revisa los PR con poco esfuerzo y recomienda el merge o pide cambios | Fusionar, o decidir algo que no esté escrito en `DECISIONS.md` |
| **Agente de código** (Coding Agent) | Implementa un paquete de trabajo acotado por issue, escribe pruebas unitarias, abre un PR y corrige lo que pide la revisión | Cambiar pruebas de aceptación protegidas, trabajar fuera del alcance o decidir preguntas abiertas |

## La puerta de calidad en una imagen

```mermaid
flowchart LR
    A[Paquete de trabajo<br/>del plan aprobado] --> B[Prueba de aceptación primero<br/>por el Arquitecto IA]
    B --> C[Issue con alcance,<br/>archivos permitidos y reglas]
    C --> D[El Agente de código<br/>abre el PR]
    D --> E{CI: pruebas reales<br/>de punta a punta}
    E -- rojo --> F[Devolver el PR<br/>con una lista concreta]
    E -- verde --> G{Checklist de revisión:<br/>pruebas sin cambios, alcance,<br/>sin stubs ni pruebas saltadas}
    G -- falla --> F
    F --> D
    G -- pasa --> H[El Líder humano<br/>aprueba y fusiona]
```

Las tres partes de la puerta:

1. **Una CI que prueba de verdad.** Las pruebas de punta a punta corren en cada PR, contra una base de datos real cuando el producto usa una, y bloquean el merge si fallan. Una prueba saltada no cuenta como verde.
2. **Pruebas de aceptación protegidas.** Viven en una ruta con dueño en `CODEOWNERS` (por ejemplo `/tests/acceptance/`). Si un PR cambia una, necesita la aprobación del Líder humano. La configuración de las pruebas también se protege, porque puede anularlas sin tocarlas.
3. **Rama principal protegida.** Sin merge automático. Cada merge lo aprueba el Líder humano, que figura como dueño de todo el repositorio en `CODEOWNERS`.

## Estructura del repositorio

| Ruta | Contenido |
|---|---|
| [`docs/es/method/`](docs/es/method/stages.md) | Las 9 etapas y sus puertas; cómo ordenar la carpeta de diseño y el repositorio de código de un proyecto |
| [`docs/es/templates/`](docs/es/templates/01-vision.md) | Documentos para copiar: visión, decisiones, requisitos, especificación, ADR, paquete de trabajo, instrucciones para agentes, prueba funcional, backlog, README y changelog, prototipo |
| [`docs/es/standards/`](docs/es/standards/00-index.md) | Repositorio y ramas, commits y versiones, pruebas, seguridad, ambientes y despliegue, documentación, controles automáticos |
| [`docs/es/checklists/`](docs/es/checklists/before-starting.md) | Antes de empezar, listo para construir, definición de terminado, antes de lanzar |
| [`docs/es/factory/`](docs/es/factory/README.md) | El patrón genérico de fábrica: flujo del líder, plantilla de issue, checklist de revisión, control de costos, métricas, conexión de un repositorio, lecciones aprendidas |
| [`docs/es/implementations/`](docs/es/implementations/claude-code/roles-and-workflow.md) | Perfiles de referencia para herramientas concretas |
| [`docs/es/examples/sample-work-package/`](docs/es/examples/sample-work-package/README.md) | Un paquete de trabajo de ejemplo completo: especificación, prueba de aceptación protegida, CODEOWNERS e issue |
| [`scripts/check-repo.sh`](scripts/check-repo.sh) | Revisión de solo lectura que comprueba si un repositorio de GitHub tiene instaladas las piezas de la puerta de calidad |
| [`docs/es/METHOD.md`](docs/es/METHOD.md) | El método en una página, para cargar en tu herramienta de IA |
| [`docs/es/GLOSSARY.md`](docs/es/GLOSSARY.md) | Términos usados en el método, en palabras simples |

La versión en inglés de cada documento está en la raíz del repositorio, con la misma estructura de carpetas.

## Inicio rápido

1. Lee [`docs/es/method/stages.md`](docs/es/method/stages.md).
2. Crea una carpeta de diseño para tu proyecto siguiendo [`docs/es/method/project-layout.md`](docs/es/method/project-layout.md) y empieza `DECISIONS.md` desde [`docs/es/templates/02-decisions.md`](docs/es/templates/02-decisions.md).
3. Recorre las etapas 1 a 6 con tu Arquitecto IA, usando las plantillas. No empieces a construir hasta completar [`docs/es/checklists/ready-to-build.md`](docs/es/checklists/ready-to-build.md); solo el piloto y el paquete que instala la puerta de calidad van antes de sus dos últimos puntos.
4. Prepara el repositorio e instala la puerta de calidad como primer paquete de trabajo ([`docs/es/factory/connecting-a-repo.md`](docs/es/factory/connecting-a-repo.md)). Compruébalo con:

   ```bash
   bash scripts/check-repo.sh --repo owner/name --bot-user my-agent-bot
   ```

5. Lleva cada paquete de trabajo por el flujo del líder ([`docs/es/factory/lead-workflow.md`](docs/es/factory/lead-workflow.md)). Mira el [paquete de trabajo de ejemplo](docs/es/examples/sample-work-package/README.md) para ver lado a lado una especificación, su prueba de aceptación y su issue.
6. Acepta cada paquete con [`docs/es/checklists/definition-of-done.md`](docs/es/checklists/definition-of-done.md) y lanza con [`docs/es/checklists/before-release.md`](docs/es/checklists/before-release.md).

Puedes adoptar solo el método, solo la puerta de calidad o ambos.

## Contribuir

Queremos que esto mejore con personas que operan agentes de código en otras configuraciones: otros agentes, GitLab, otros sistemas de CI, otros lenguajes. [`docs/es/CONTRIBUTING.md`](docs/es/CONTRIBUTING.md) explica cómo hacerlo, y los issues abiertos enumeran puntos concretos para empezar. Las nuevas implementaciones de referencia, las plantillas de CI y las lecciones de ejecuciones reales de agentes son especialmente bienvenidas.

## Licencia

[MIT](LICENSE). Copyright 2026 Athanor Tech SpA.
