[English](../../../factory/lead-workflow.md) | **Español**

# Flujo del líder: el ciclo de vida de un paquete de trabajo

> Todo pasa por GitHub con la CLI `gh`. `<repo>` = `owner/name`.

## 0. Antes del primer paquete de trabajo del proyecto
- Confirma la puerta de calidad ([`README.md`](README.md)). En un proyecto nuevo, el primer paquete de trabajo la instala. El Agente de código puede hacer ese paquete, pero el revisor lee su diff completo, una sola vez.
- Ejecuta `bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user>`: informa qué falta. Resuelve lo que falte con [`connecting-a-repo.md`](connecting-a-repo.md).

## 1. Preparar el encargo (Arquitecto IA / Revisor)
1. Divide los WP grandes: **un encargo es uno o dos días de trabajo**, como máximo unas 400 líneas de diff. Los agentes se desvían más mientras más largo es el encargo.
2. Copia el WP desde `06_Plan.md` a `docs/plan/WP-<n>.md` en el repo, completo según la [plantilla de paquete de trabajo](../templates/06-work-package.md). Entra a `main` por un PR abierto por la cuenta del agente o por la cuenta propia del revisor, nunca por la del Líder humano, que lo aprueba. Fusiónalo antes de abrir el issue. Lo mismo vale para `AGENTS.md`, `DECISIONS.md` y la especificación.
3. **Primero las pruebas de aceptación**, de una de dos formas:
   - **a) Las escribe el revisor** cuando son cortas, y van **dentro del issue**, para que el Agente de código las cree exactamente como se entregan en `tests/acceptance/test_wp_<n>.py`. El revisor comprueba antes que hoy fallan. No se suben solas a `main`: eso dejaría la CI en rojo para todos.
   - **b) Las escribe el Agente de código en un issue aparte** ("solo pruebas, sin código"). El revisor lee ese PR completo (es corto) y el Líder humano lo aprueba antes de pedir el código. **Ese PR se aprueba, pero no se fusiona**: sus pruebas fallan mientras no exista el código, así que la CI queda en rojo, como corresponde. Copia las pruebas aprobadas en el issue del código, como en la opción a, y cierra el PR de pruebas.
4. La prueba debe medir el resultado real de punta a punta, nunca un valor inyectado. Ejemplo: "el servicio externo recibe un sustituto y quien llama recibe el valor real", y no "la función devuelve mask cuando se le pasa mask".

## 2. Dejar el encargo
```bash
gh issue create -R <repo> --label agent-ready \
  --title "WP-<n>: <nombre>" --body-file ./issue_wp_<n>.md
```
El cuerpo sale de [`issue-template.md`](issue-template.md). La fábrica lo toma en su siguiente ejecución y abre un PR en borrador. **El revisor no espera ni vigila:** la sesión termina ahí.

## 3. Revisar (cuando el Líder humano pida revisar el trabajo de la fábrica)
```bash
gh pr list -R <repo> --author <bot-user> --state open
gh pr checks <n> -R <repo>                      # 1. ¿La CI está en verde?
gh pr diff <n> -R <repo> --name-only            # 2. ¿Qué archivos tocó?
gh pr view <n> -R <repo> --json body            # 3. El informe del Agente de código
# 4. Solo las partes críticas, una ruta a la vez
gh api repos/<repo>/pulls/<n>/files --paginate \
  --jq '.[] | select(.filename | startswith("<ruta crítica>")) | .filename, .patch'
```
GitHub omite el diff de los archivos muy grandes; ábrelos en la web. Aplica [`review-checklist.md`](review-checklist.md). Si la CI está en rojo, el revisor no lee nada más y devuelve el PR (paso 4).

## 4. Devolver o recomendar
- **Corregir en el mismo PR:** el revisor deja un comentario en el PR con la lista concreta de lo que falla y marca el último commit como rechazado, para que una fábrica que observa el estado de revisión lo retome en su siguiente ejecución y suba la corrección a la misma rama. El issue original debe seguir abierto.
  ```bash
  gh api repos/<repo>/statuses/<sha del último commit> -f state=failure \
    -f context=software-factory/review -f description="Cambios pedidos en el PR"
  ```
  Si no, pide los cambios en el comentario del PR y vuelve a agregar la etiqueta que usa la fábrica para tomar encargos.
- **Sin PR y con la etiqueta de fallo puesta:** lee el comentario del issue y revisa los logs antes de cambiar algo (primero los logs del entorno del agente, después los del gateway de modelos). Corrige la causa, quita la etiqueta de fallo y vuelve a agregar la etiqueta de encargo. Si la misma ejecución sigue fallando por el límite de salida o en un contexto corrupto, reintenta en una sesión nueva.
- **Antes de recomendar el merge:** revisa si fusionar en `main` despliega automáticamente. Si es así, avísale al Líder humano y revisa el despliegue después.
- **Recomendar el merge:** el revisor saca el PR del estado de borrador con `gh pr ready <n> -R <repo>`, porque GitHub no fusiona borradores, y le dice al Líder humano "PR <n>, <nivel>, listo para aprobar" y por qué (ver [niveles de revisión](../standards/01-repository-and-branches.md#niveles-de-revisión)). **El Líder humano aprueba y fusiona en GitHub.** El revisor nunca fusiona.
- **Tercer intento fallido en el mismo WP:** el revisor deja de devolverlo y lo lleva al Líder humano con dos opciones: dividir el WP, o que lo escriba el Arquitecto IA o un desarrollador.

## 5. Cerrar
- Si el trabajo fue sobre la propia fábrica, actualiza el registro de la fábrica: estado, hallazgos, decisiones y pendientes.
- Actualiza el `Backlog.md` del proyecto (WP a Hecho, cuando funcione en staging), anota el número de vueltas de revisión y registra las preguntas que dejó el Agente de código; las decisiones van a `DECISIONS.md`.
- Si un error de la fábrica se repite, agrega una barrera (una prueba, una regla de CI o una línea en `AGENTS.md`) y una lección en [`lessons-learned.md`](lessons-learned.md).
