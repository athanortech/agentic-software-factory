[English](../../../../implementations/claude-openhands-github/README.md) | **Español**

# Perfil de referencia: Claude Code como revisor, OpenHands como Agente de código, GitHub como capa de coordinación

> Una forma concreta de operar la fábrica genérica descrita en [`../../factory/`](../../factory/README.md). Otros agentes y plataformas pueden cumplir los mismos roles.

## La idea central en este perfil

Este perfil aplica la idea central de la fábrica: **un modelo diseña, ordena y revisa, y al otro lado uno o más modelos económicos programan y hacen pruebas.**

- **Claude piensa.** Como Arquitecto IA / Revisor, Claude Code diseña, escribe las especificaciones, divide el trabajo en paquetes acotados, escribe o revisa las pruebas de aceptación y revisa cada pull request.
- **OpenHands ejecuta.** Uno o más modelos económicos, trabajando con [OpenHands](https://github.com/OpenHands/OpenHands), toman los paquetes de trabajo desde los issues de GitHub, escriben el código, ejecutan las pruebas y abren pull requests. Puedes empezar con un solo modelo; una división habitual es uno para el código y otro para la revisión automática.
- **Los créditos van donde importa el criterio.** Escribir código se lleva una gran parte de los créditos de un modelo de frontera. Pasarla a modelos económicos deja los créditos de Claude para el diseño, la especificación y la revisión, donde su criterio importa más, y permite que el líder lleve varios proyectos en paralelo.
- **El control se mantiene alto.** La puerta de calidad (pruebas de aceptación protegidas, CI real de punta a punta y aprobación humana del merge) hace mucho más difícil que un trabajo que no cumple la especificación llegue a `main`, sin importar qué modelo lo escribió.

## Qué tienes que construir

Este repositorio documenta el perfil; **no trae la automatización que conecta GitHub con OpenHands.** Instalar OpenHands no basta para tener el flujo de más abajo. Necesitas algo que corra con un horario o con eventos de GitHub y que haga esto:

| Debe | Por qué |
|---|---|
| Tomar los issues con la etiqueta `openhands`, una sola vez cada uno, e iniciar una ejecución del agente por issue | La etiqueta es la puerta de entrada; sin un registro de lo ya tomado, el trabajo se repite |
| Actuar solo con issues etiquetados y comentarios escritos por cuentas con permiso de escritura, e ignorar al resto | En un repositorio público cualquiera puede escribir e intentar darle órdenes al agente ([regla de seguridad 14](../../standards/04-security.md)) |
| Dar a cada ejecución solo credenciales de prueba, nunca secretos de producción | Una ejecución manipulada no puede filtrar lo que no tiene |
| Esperar mientras siga abierto un issue indicado en `Depends on: #<n>` | Mantiene el orden del plan |
| Subir a una rama por issue y abrir un PR en borrador con la cuenta bot | Aprueba y fusiona la persona, nunca el agente |
| Detectar el estado fallido `software-factory/review` y enviar al agente los comentarios del revisor, en la misma rama | Así se devuelve un PR |
| Comentar el motivo y agregar `openhands-failed` cuando una ejecución termina sin PR | Un fallo tiene que verse en GitHub |
| Limitar cuántas ejecuciones están activas a la vez | Protege el presupuesto y los límites de uso del proveedor |
| Opcional: hacer una revisión automática de los PR con la etiqueta `openhands-review` | Una primera pasada antes del Arquitecto IA / Revisor |

OpenHands tiene sus propias integraciones con GitHub, que pueden cubrir parte de esta lista. Revisa su documentación vigente antes de escribir la tuya. Si todavía no quieres construir la automatización, empieza con el método y la puerta de calidad, y lanza el agente a mano para cada issue.

Cómo debe comportarse, paso a paso, y cómo demostrarlo antes de confiar: [`automation-design.md`](../../factory/automation-design.md).

## Asignación de roles

| Rol genérico | En este perfil |
|---|---|
| Líder humano | El dueño del repositorio, que aprueba cada merge en GitHub |
| Arquitecto IA / Revisor | Claude Code |
| Agente de código | OpenHands, ejecutando modelos servidos a través de un gateway de modelos |
| Capa de coordinación | Issues, etiquetas, ramas, pull requests y estados de commit de GitHub |
| Identidad del agente | Una cuenta bot dedicada de GitHub con permiso Write, nunca la cuenta personal del dueño. No figura en `CODEOWNERS` |
| Identidad del revisor | De preferencia una cuenta propia, también fuera de `CODEOWNERS`. Necesita permiso Write para marcar estados de commit. Si Claude Code usa en cambio la sesión del Líder humano, solo una instrucción le impide aprobar o fusionar, así que bloquea `gh pr merge` y `gh pr review --approve` en sus permisos |

Claude Code y OpenHands no conversan directamente. Claude Code deja issues y comentarios de revisión; OpenHands deja ramas y PR.

## Etiquetas

| Etiqueta | Significado |
|---|---|
| `openhands` | Encargo listo para la fábrica. Es el único disparador |
| `openhands-review` | Pide una revisión automática del PR |
| `openhands-failed` | La fábrica terminó sin abrir un PR; el motivo está en un comentario del issue |

## Flujo

1. **Etapa 6 aprobada.** Claude Code divide cada paquete de trabajo en encargos de como máximo unas 400 líneas de diff.
2. **Primero las pruebas de aceptación.** Claude Code escribe pruebas de aceptación cortas dentro del issue, o pide a OpenHands un PR de "solo pruebas". Ese PR se revisa y aprueba, no se fusiona, y sus pruebas se copian en el issue del código (ver [`lead-workflow.md`](../../factory/lead-workflow.md), paso 1).
3. **Issue.** Claude Code abre el issue con el cuerpo de [`issue-template.md`](../../factory/issue-template.md) y la etiqueta `openhands`:

   ```bash
   gh issue create -R <repo> --label openhands \
     --title "WP-<n>: <nombre>" --body-file ./issue_wp_<n>.md
   ```

4. **OpenHands lo toma** en su siguiente ejecución programada y abre un PR en borrador desde una rama como `openhands/issue-<n>`. No fijes un nombre de rama en el issue.
5. **Revisión.** Cuando el Líder humano lo pide, Claude Code revisa con [`review-checklist.md`](../../factory/review-checklist.md): primero la CI, después la lista de archivos, después solo los archivos críticos.
6. **Devolver.** Claude Code comenta la lista concreta de correcciones y marca un estado de commit fallido para que la fábrica reintente en la misma rama:

   ```bash
   gh api repos/<repo>/statuses/<sha> -f state=failure \
     -f context=software-factory/review -f description="Cambios pedidos en el PR"
   ```

   El issue original sigue abierto.
7. **Recomendar.** Si el checklist pasa, Claude Code le dice al Líder humano que el PR está listo, y el Líder humano aprueba y fusiona.

## Configuración de la puerta de calidad

- `.github/CODEOWNERS` con el Líder humano como dueño de todo el repositorio (`*`), y las rutas críticas nombradas una por una: `/.github/`, `/tests/acceptance/`, `/scripts/` y los archivos de configuración de las pruebas.
- Un workflow de CI que ejecuta pruebas unitarias, de integración y de punta a punta con servicios reales en cada PR.
- Protección de rama en `main`: exigir PR, exigir los checks de CI, exigir revisión de los dueños del código y al menos una aprobación, anular las aprobaciones cuando se suben commits nuevos, sin merge automático.
- Compruébalo con:

  ```bash
  bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user> \
    --labels openhands,openhands-review,openhands-failed
  ```

## Notas de configuración propias de este perfil

- **Límites de salida.** Define el máximo de tokens de salida de cada modelo en la configuración de OpenHands o del gateway. Si queda vacío, se aplica un valor por defecto y los modelos que razonan largo pueden cortarse antes de responder.
- **Filtros de contenido.** Algunos proveedores cortan respuestas en código relacionado con seguridad. Prueba el modelo elegido con el issue piloto.
- **Fallos.** Configura la automatización para que una ejecución fallida comente en el issue y agregue `openhands-failed`. Para relanzar, quita y vuelve a poner `openhands`.
- **Credenciales.** Controla el vencimiento de la credencial de la cuenta bot; cuando vence, la fábrica se detiene en todos los repositorios conectados.
- **Estado del runner.** Si la automatización guarda una lista de issues que ya atendió, respáldala antes de recrear la automatización.

La configuración de la fábrica (runners, modelos, horarios) pertenece a la configuración privada de la propia fábrica, guardada en un solo lugar para que haya una única fuente de verdad.
