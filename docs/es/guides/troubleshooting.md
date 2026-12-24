[English](../../../guides/troubleshooting.md) | **Español**

# Solución de problemas

Busca el síntoma. Si el tuyo no está, [abre un issue](https://github.com/athanortech/agentic-software-factory/issues) con el comando, el mensaje completo y lo que esperabas. Quita antes cualquier dato privado.

## Al instalar la puerta

| Síntoma | Causa habitual | Qué hacer |
|---|---|---|
| `Upgrade to GitHub Pro or make this repository public` al proteger `main` | El plan no incluye ramas protegidas en repositorios privados | Haz público el repositorio o cambia de plan. Sin protección, la puerta es solo un acuerdo |
| `Branch not found` al proteger `main` | Todavía no hay ningún commit en `main`, o la rama tiene otro nombre | Sube el primer commit; comprueba el nombre con `git branch` |
| Una comprobación espera para siempre: "Expected — Waiting for status to be reported" | El nombre en la protección no es idéntico al nombre del trabajo | Compáralos: `gh pr checks <n>` contra la lista `contexts` |
| `check-repo.sh` no puede leer la protección | Tu cuenta no es administradora, o el repositorio usa rulesets | Usa una cuenta administradora, o comprueba a mano |
| `CODEOWNERS` parece no tener efecto | Tiene un error, el usuario no tiene permiso Write, o una línea posterior reemplaza a la anterior | Abre el archivo en GitHub: marca los errores. Manda la última línea que coincide |
| "Secrets" encuentra una clave antigua | El control lee toda la historia | Trátala como filtrada: cámbiala. Después registra la excepción |

## Al trabajar con el agente

| Síntoma | Causa habitual | Qué hacer |
|---|---|---|
| No puedes aprobar el PR | Lo abrió tu cuenta | Comprueba la sesión del agente con `GH_CONFIG_DIR="$HOME/.config/gh-agent" gh auth status`; cierra ese PR y haz que el agente abra otro |
| El botón de fusionar está desactivado con todo aprobado | La rama está atrasada respecto de `main`, o el PR es un borrador | "Update branch", y aprueba de nuevo si se anuló la aprobación; o "Ready for review" |
| El agente sube cambios con tu cuenta | Git usa las credenciales guardadas en tu computador | Repite el [paso 6 del primer proyecto](first-project.md#paso-6-dale-al-agente-su-propia-identidad) |
| La CI pasa, pero el producto no funciona | La CI no ejecuta el producto real, o la prueba usa un mock de lo que debía probar | Rompe el código a propósito. Si la CI sigue en verde, corrige la prueba antes de seguir |
| El agente cambió la prueba de aceptación | No pudo cumplirla, o cree que está mal | Rechaza el PR. Si la prueba de verdad está mal, cámbiala en su propio issue |
| Tocó archivos que no debía | El issue no enumeraba los archivos permitidos, o era demasiado grande | Pide que los saque, y mejora el próximo issue |
| El PR vuelve una y otra vez | El encargo es ambiguo | Al tercer intento, detente. Divídelo o reescribe la regla |
| "PR title" está en rojo | El título no sigue Conventional Commits | Cámbialo en GitHub: `feat: ...`, `fix: ...`. La comprobación corre de nuevo |

## Al operar la fábrica

| Síntoma | Causa habitual | Qué hacer |
|---|---|---|
| El issue tiene la etiqueta y no pasa nada | La automatización no ve el repositorio, venció la credencial o ya había registrado ese issue | Mira en ese orden: lista de repositorios, credencial, registro de issues |
| La ejecución se corta a la mitad | Límite de salida, límite de uso del proveedor o filtro de contenido | Lee el log de la última llamada al modelo **antes** de cambiar nada |
| El agente dice que terminó, pero no hay PR | La ejecución terminó sin comprobar el resultado | La automatización debe mirar GitHub, no el mensaje del agente. Ver [diseña la automatización](../factory/automation-design.md) |
| Un issue se construye dos veces | Se perdió el registro de issues, o se leyó mientras se fusionaba su PR | Comprueba si ya existe un PR antes de empezar |
| El costo sube con la misma cantidad de PR | Revisión automática, muchas correcciones o conectores que nadie usa | Mide por parte: programar, clasificar y revisar |
