[English](../../../factory/README.md) | **Español**

# La fábrica de software con agentes

> Una forma opcional de ejecutar la etapa 7 (Construcción) del método. **No cambia el método base:** las etapas 1 a 6, las plantillas, los estándares y los checklists siguen iguales. Solo cambia **quién escribe el código**.

## Por qué existe

Escribir código se lleva una gran parte de los créditos de un modelo de IA potente. En la fábrica, un Agente de código que corre sobre un modelo más barato o separado escribe el código, mientras el Arquitecto IA / Revisor prepara el trabajo, escribe las pruebas de aceptación y revisa los pull requests con poco esfuerzo. El Líder humano conserva las decisiones y cada merge.

## Una sola fábrica para todos los proyectos

La fábrica es **una sola configuración**: los mismos runners, la misma cuenta de agente y los mismos modelos atienden todos los repositorios. **Un proyecto nuevo no crea otra fábrica: se conecta a esta** ([`connecting-a-repo.md`](connecting-a-repo.md)).

| Es de la fábrica (igual para todos) | Es de cada proyecto (vive en su repo) |
|---|---|
| Runners y horarios, modelos, cuenta de agente, etiquetas, aviso de fallo | `AGENTS.md`: qué es el proyecto, comandos, estilo, datos que no se pueden escribir |
| Flujo del líder, plantilla de issue y checklist de revisión | CI, `CODEOWNERS` y `tests/acceptance/` |
| Configuración de la fábrica | Plan (etapa 6) y encargos |

Regla: nada en la fábrica lleva el nombre de un proyecto. Una mejora hecha para un proyecto se guarda en la fábrica y sirve a todos.

## Cuándo se usa

- El repositorio del proyecto está conectado a la fábrica ([`connecting-a-repo.md`](connecting-a-repo.md)).
- La etapa 6 está aprobada: hay paquetes de trabajo (WP) con criterios de aceptación.
- Existe la **puerta de calidad** (ver abajo). Mientras no exista, la fábrica solo recibe el piloto y el paquete de trabajo que instala la puerta.

## Roles

| Rol | Hace | No hace |
|---|---|---|
| **Líder humano** | Decide; aprueba cada merge en GitHub; opera la infraestructura de la fábrica si hace falta | Escribir código |
| **Arquitecto IA / Revisor** | Convierte cada WP en un encargo para el Agente de código; escribe o revisa primero las pruebas de aceptación; abre el issue; revisa el PR con poco esfuerzo; recomienda aprobar o pide cambios | Escribir el código del WP; aprobar o fusionar un PR; tomar decisiones que no estén en `DECISIONS.md` |
| **Agente de código** | Toma el issue, escribe el código y sus pruebas unitarias, abre el PR con la cuenta de agente y corrige lo que pide la revisión | Cambiar pruebas de aceptación protegidas; tocar algo fuera del alcance; decidir |

El Arquitecto IA / Revisor y el Agente de código no conversan directamente: **se encuentran en GitHub.** Uno deja issues y comentarios; el otro deja ramas y PR. El revisor no necesita acceso a la máquina ni a la interfaz del agente.

## La puerta de calidad (obligatoria)

Lo que diga el informe del Agente de código no cuenta como evidencia. Lo que cuenta:

1. **Una CI que prueba de verdad:** las pruebas de punta a punta, con base de datos real cuando la hay, corren en cada PR y bloquean el merge si fallan.
2. **Pruebas de aceptación protegidas:** viven en una ruta de `CODEOWNERS` (por ejemplo `/tests/acceptance/`). Si el Agente de código cambia una existente, el revisor rechaza el PR, salvo que el issue se haya abierto para cambiar esa prueba. La configuración de las pruebas (`conftest.py`, `pytest.ini`...) se protege igual, porque puede anularlas sin tocarlas.
3. **Protección de `main`:** sin merge automático; cada merge lo aprueba el Líder humano, que figura como dueño de todo el repositorio en `CODEOWNERS`.

> Por qué existe la puerta: en uno de nuestros proyectos, la fábrica entregó pasos vacíos y pruebas que inyectaban a mano el resultado esperado, con la CI en verde. Ver [`lessons-learned.md`](lessons-learned.md).

## Requisitos aprendidos al operar la fábrica

- **Un modelo sin filtro de contenido agresivo.** Los repositorios de seguridad o gobernanza (claves, firmas, datos personales sintéticos) pueden activar los filtros de algunos proveedores: el agente razona bien y el proveedor corta la respuesta por "contenido sensible". Elige modelos de programación y de revisión que puedan trabajar con el dominio del proyecto, y confírmalo con el issue piloto.
- **Define explícitamente el límite de salida de cada modelo.** Si el campo queda vacío, el entorno del agente puede usar un valor por defecto (por ejemplo 16.384 tokens), y un modelo que razona largo puede quedarse sin espacio antes de responder.
- **Un fallo tiene que verse en GitHub.** El runner comenta el motivo en el issue y agrega una etiqueta de fallo; sin eso, el revisor no puede distinguir un fallo de un trabajo en curso.
- **Conserva el estado al recrear un runner.** Si un runner guarda un registro de los issues que ya tomó, respáldalo antes de recrearlo y restáuralo después.
- **El informe del agente no basta.** Más de una vez, un agente dio por aprobadas pruebas que no cubrían el error. El revisor revisa las partes críticas del código y pide que cada prueba nueva falle con el código anterior.
- **Revisar puede costar más que programar.** La clasificación y la revisión automática también llaman a un modelo, muchas veces con más contexto. Elige esos modelos con el mismo cuidado que el de programación y mide cada parte ([`metrics.md`](metrics.md)).
- **Carga solo las herramientas que la ejecución necesita.** Cada servidor de herramientas conectado agrega sus definiciones al contexto de cada llamada.
- **Controla el vencimiento de credenciales.** Si vence la credencial de la cuenta de agente, la fábrica se detiene en todos los proyectos. Renuévala con anticipación.
- **Ningún runner usa la credencial personal del Líder humano.** Con ella, un agente podría aprobar y fusionar en nombre de la persona.

## Archivos de esta carpeta

| Archivo | Contenido |
|---|---|
| [`lead-workflow.md`](lead-workflow.md) | El ciclo de vida de un paquete de trabajo, paso a paso, con comandos |
| [`issue-template.md`](issue-template.md) | El texto del issue que recibe el Agente de código |
| [`review-checklist.md`](review-checklist.md) | El checklist corto para revisar un PR sin leerlo entero |
| [`cost-control.md`](cost-control.md) | Reglas para mantener bajo el gasto del revisor |
| [`automation-design.md`](automation-design.md) | Cómo debe comportarse la automatización, y diez casos para demostrarlo |
| [`metrics.md`](metrics.md) | Tres números al mes: aceptados a la primera, cortes y costo por PR |
| [`connecting-a-repo.md`](connecting-a-repo.md) | Cómo conectar un repositorio, paso a paso |
| [`lessons-learned.md`](lessons-learned.md) | Lecciones de ejecuciones reales de agentes, anonimizadas |

Una configuración concreta con Claude Code, OpenHands y GitHub se describe en [`../implementations/claude-openhands-github/`](../implementations/claude-openhands-github/README.md).
