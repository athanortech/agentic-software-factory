[English](README.md) | **Español**

# AT-ASF (Athanor Tech Agentic Software Factory)

**Un modelo potente diseña. Agentes más baratos programan. Tú apruebas cada merge.**

Una vez, un agente de código nos entregó una CI en verde con pasos vacíos y pruebas falsas. AT-ASF es el método que construimos para que no vuelva a pasar.

Es un método, un conjunto de plantillas y una guía de operación, no un programa que se instala. Creado por [Mingyar Silva Cornejo](https://www.linkedin.com/in/mingyar-silva-cornejo/) y mantenido por [Athanor Tech](https://www.athanortech.net). Licencia MIT.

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

## Tres formas de empezar

| Quieres | Haz esto | Necesitas |
|---|---|---|
| **Revisar un repositorio que ya tienes** | `bash scripts/check-repo.sh --repo owner/name` muestra qué piezas de la puerta de calidad faltan. No cambia nada | La CLI de GitHub |
| **Verlo en un caso pequeño** | Abre el [paquete de trabajo de ejemplo](docs/es/examples/sample-work-package/README.md): una especificación, su prueba de aceptación protegida y el issue que recibe el agente | Nada |
| **Construir tu primer proyecto** | Sigue [la guía paso a paso](docs/es/guides/first-project.md): de una idea a un cambio aprobado y fusionado, con cada comando y cada texto listos para pegar | Un asistente de IA, un agente de código y dos cuentas de GitHub |

¿No sabes por dónde empezar? [Encuentra tu punto de partida](docs/es/guides/README.md): para quien empieza, para quien programa, para equipos con un producto en uso y para quien opera varios agentes.

## Qué problema resuelve

Construir software serio con agentes de código choca con dos muros:

1. **Hacer todo con un modelo de frontera quema el presupuesto**, porque el código repetitivo, las correcciones menores y las pruebas se llevan una gran parte de los tokens.
2. **Entregar el trabajo a agentes más baratos sin un método termina en caos**: se desvían, inventan requisitos, tocan archivos fuera del alcance o entregan stubs con la CI en verde.

AT-ASF separa **el cerebro que diseña y revisa** de **las manos que programan**:

- **El cerebro:** un modelo potente, como Claude, diseña el sistema, escribe la especificación y las pruebas de aceptación, y revisa cada pull request.
- **Las manos:** una fábrica con [OpenHands](https://github.com/OpenHands/OpenHands), una plataforma abierta para agentes de código, u otra similar, con **uno o más modelos económicos**. Toma cada paquete de trabajo de un issue de GitHub, escribe el código y abre un pull request.
- **La puerta entre ambos:** pruebas de aceptación protegidas, una CI que ejecuta el sistema real y una persona que aprueba cada merge.

Los créditos del modelo de frontera se usan en diseñar y revisar, y una sola persona técnica puede avanzar en varios proyectos en paralelo. Dentro de la fábrica, la revisión automática puede costar más que el código, así que elige esos modelos con el mismo cuidado.

## Qué nos pasó

En un proyecto real, un agente entregó un pull request con la CI en verde. Los pasos que implementó eran stubs, y sus pruebas inyectaban el resultado esperado en vez de ejecutar el sistema. Nada en el pipeline lo detectó. En otras ejecuciones, el informe del agente dio por aprobadas pruebas que no cubrían el error.

Por eso todas las reglas parten de un supuesto: **el informe de un agente no es evidencia.** La evidencia es una prueba escrita o aprobada antes del código, por alguien distinto del agente que lo construye, que corre contra el sistema real en la CI, que revisa alguien que no escribió el código y que fusiona una persona. Las demás lecciones están en [`lessons-learned.md`](docs/es/factory/lessons-learned.md).

## Qué te llevas

- **Guías paso a paso** para todos los niveles, con [textos para pegar en tu asistente de IA](docs/es/guides/design-prompts.md) en cada etapa de diseño, [preguntas frecuentes](docs/es/guides/faq.md) y [solución de problemas](docs/es/guides/troubleshooting.md).
- **Un método de 9 etapas**, de la visión al lanzamiento, cada una con un entregable y una puerta de aprobación. Sigue referencias públicas: NIST SSDF, OWASP, C4 y ADR.
- **Una guía para operar una fábrica de agentes:** conectar un repositorio, escribir issues que mantengan a los agentes en su tarea, revisar sin gastar créditos de más y 14 lecciones de proyectos reales.
- **Dos configuraciones de referencia:** [Claude Code con OpenHands y GitHub](docs/es/implementations/claude-openhands-github/README.md), y [solo Claude](docs/es/implementations/claude-code/roles-and-workflow.md).
- **Plantillas, estándares y checklists** listos para copiar, y una [puerta de calidad para Python](docs/es/guides/quality-gate-setup.md): la CI, los dueños y la protección de `main`.
- **Un ejemplo ejecutable y un script de solo lectura** que revisa un repositorio. El script no demuestra que la CI pruebe de verdad el producto.

## Qué no incluye

- **La automatización que conecta GitHub con tu agente de código.** Describimos [cómo debe comportarse y cómo demostrarlo](docs/es/factory/automation-design.md), no su código.
- **Modelos, cuentas ni créditos.** Los pones tú.

Puedes usar el método, las plantillas y la puerta de calidad sin nada de esto, y lanzar tu agente de código a mano.

## El método en cinco reglas

1. **Se diseña antes de programar.** Todo el diseño funcional y técnico queda escrito en la carpeta del proyecto antes de tocar código.
2. **Roles separados y claros.** El Líder humano decide y aprueba cada merge; el Arquitecto IA diseña, especifica y revisa; los Agentes de código construyen y prueban.
3. **Todo lo decidido queda escrito (`DECISIONS.md`).** Lo que no está escrito no está decidido; ningún agente inventa requisitos en silencio.
4. **El informe de un agente no es evidencia.** Cada regla tiene un ID y pruebas de aceptación reales, escritas o aprobadas por otro antes de que exista el código. El agente que programa no puede fusionar un cambio en ellas.
5. **Todo cambio vuelve al diseño.** Si aparece un ajuste durante la construcción, primero se decide y se actualiza la especificación, y recién después se modifica el código.

## Roles

El núcleo de este repositorio usa tres roles genéricos. Cada uno puede ser una persona o una herramienta.

| Rol | Hace | No hace |
|---|---|---|
| **Líder humano** (Human Lead) | Decide, aprueba cada etapa y aprueba cada merge | Escribir código |
| **Arquitecto IA / Revisor** (AI Architect / Reviewer) | Diseña las especificaciones, planifica los paquetes de trabajo, escribe o revisa las pruebas de aceptación, revisa los PR con poco esfuerzo y recomienda el merge o pide cambios | Fusionar, o decidir algo que no esté escrito en `DECISIONS.md` |
| **Agente de código** (Coding Agent) | Implementa un paquete de trabajo acotado por issue, escribe pruebas unitarias, abre un PR y corrige lo que pide la revisión | Cambiar pruebas de aceptación protegidas, trabajar fuera del alcance o decidir preguntas abiertas |

## Las tres partes de la puerta de calidad

1. **Una CI que prueba de verdad.** Las pruebas de punta a punta corren en cada PR, contra una base de datos real cuando el producto usa una, y bloquean el merge si fallan. Una prueba saltada no cuenta como verde.
2. **Pruebas de aceptación protegidas.** Viven en una ruta con dueño en `CODEOWNERS` (por ejemplo `/tests/acceptance/`). Si un PR cambia una, necesita la aprobación del Líder humano. La configuración de las pruebas también se protege, porque puede anularlas sin tocarlas.
3. **Rama principal protegida.** Sin merge automático. Cada merge lo aprueba el Líder humano, que figura como dueño de todo el repositorio en `CODEOWNERS`.

## Pasos del primer proyecto

Este es el resumen. La [guía paso a paso](docs/es/guides/first-project.md) trae los comandos, los textos y una comprobación al final de cada paso.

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

## Estructura del repositorio

| Ruta | Contenido |
|---|---|
| [`docs/es/guides/`](docs/es/guides/README.md) | Empieza aquí: primer proyecto, textos para diseñar, instalación de la puerta de calidad, repositorios existentes, preguntas y problemas |
| [`docs/es/method/`](docs/es/method/stages.md) | Las 9 etapas y sus puertas; cómo ordenar la carpeta de diseño y el repositorio de código de un proyecto |
| [`docs/es/templates/`](docs/es/templates/01-vision.md) | Documentos para copiar: visión, decisiones, requisitos, especificación, ADR, paquete de trabajo, instrucciones para agentes, prueba funcional, backlog, README y changelog, prototipo |
| [`docs/es/standards/`](docs/es/standards/00-index.md) | Repositorio y ramas, commits y versiones, pruebas, seguridad, ambientes y despliegue, documentación, controles automáticos |
| [`docs/es/checklists/`](docs/es/checklists/before-starting.md) | Antes de empezar, listo para construir, definición de terminado, antes de lanzar |
| [`docs/es/factory/`](docs/es/factory/README.md) | El patrón genérico de fábrica: flujo del líder, plantilla de issue, checklist de revisión, control de costos, métricas, conexión de un repositorio, lecciones aprendidas |
| [`docs/es/implementations/`](docs/es/implementations/claude-code/roles-and-workflow.md) | Perfiles de referencia para herramientas concretas |
| [`docs/es/examples/sample-work-package/`](docs/es/examples/sample-work-package/README.md) | Un paquete de trabajo pequeño y ejecutable: especificación, prueba de aceptación protegida, CODEOWNERS e issue |
| [`examples/quality-gate/`](examples/quality-gate/) | CI para Python y protección de rama, listas para copiar |
| [`scripts/check-repo.sh`](scripts/check-repo.sh) | Revisión de solo lectura que comprueba si un repositorio de GitHub tiene instaladas las piezas de la puerta de calidad |
| [`docs/es/METHOD.md`](docs/es/METHOD.md) | El método en una página, para cargar en tu herramienta de IA |
| [`docs/es/GLOSSARY.md`](docs/es/GLOSSARY.md) | Términos usados en el método, en palabras simples |

La versión en inglés de cada documento está en la raíz del repositorio, con la misma estructura de carpetas.

## Contribuir

Queremos que esto mejore con personas que operan agentes de código en otras configuraciones: otros agentes, GitLab, otros sistemas de CI, otros lenguajes. [`docs/es/CONTRIBUTING.md`](docs/es/CONTRIBUTING.md) explica cómo hacerlo, con una lista de lo que buscamos. Las nuevas implementaciones de referencia, las plantillas de CI y las lecciones de ejecuciones reales de agentes son especialmente bienvenidas.

## Autoría

AT-ASF fue creado por **Mingyar Silva Cornejo** en **Athanor Tech**.

- Mingyar Silva Cornejo: [LinkedIn](https://www.linkedin.com/in/mingyar-silva-cornejo/)
- Web de AT-ASF: [athanortech.net/at-asf](https://www.athanortech.net/at-asf)
- Athanor Tech: [athanortech.net](https://www.athanortech.net) · [LinkedIn](https://www.linkedin.com/company/athanor-tech-chile/)

## Licencia

[MIT](LICENSE). Copyright 2026 Athanor Tech SpA.
