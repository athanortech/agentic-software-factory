[English](../../../factory/connecting-a-repo.md) | **Español**

# Conectar un repositorio a la fábrica

> Sirve para cualquier repositorio y lenguaje. No se crea una fábrica nueva. `<repo>` = `owner/name`.

| # | Paso | Quién |
|---|---|---|
| 1 | Ejecutar `bash scripts/check-repo.sh --repo <repo> --bot-user <bot-user>` y ver qué falta | Arquitecto IA / Revisor |
| 2 | Invitar la cuenta de agente al repo con permiso Write (no admin) y aceptar la invitación | Líder humano |
| 3 | Crear las etiquetas (comando abajo) | Arquitecto IA / Revisor |
| 4 | Tener un `AGENTS.md`: qué es el proyecto, comandos de prueba, partes críticas y datos que no se pueden escribir | El revisor lo redacta; el Líder humano lo aprueba |
| 5 | Agregar el repo a la lista de repositorios que atiende la fábrica, sin crear runners, perfiles ni secretos nuevos, y sin quitar repos ya atendidos | Operador de la fábrica |
| 6 | Lanzar un **issue piloto**: una corrección pequeña y real, con una prueba. Si el repo todavía no tiene CI, haz primero el paso 7 | Arquitecto IA / Revisor |
| 7 | Instalar la puerta de calidad como primer paquete de trabajo (abajo) | Agente de código; el revisor lee el diff completo |
| 8 | Registrar el proyecto en la lista de proyectos conectados de la fábrica | Arquitecto IA / Revisor |

## Paso 3: etiquetas

Los nombres de las etiquetas son un ejemplo; usa los nombres que escucha tu fábrica. `agent-ready` inicia el trabajo y `agent-failed` avisa de un fallo. `agent-review` solo se usa si tienes una revisión automática; si no la tienes, créala igual o pasa tu propia lista a `check-repo.sh` con `--labels`.

```bash
gh label create agent-ready -R <repo> --color 0E8A16 --description "Encargo listo para la fábrica"
gh label create agent-review -R <repo> --color 1D76DB --description "Pide revisión automática del PR"
gh label create agent-failed -R <repo> --color B60205 --description "La fábrica terminó sin PR"
```

## Paso 5: solicitud al operador de la fábrica
```
Agrega el repositorio <repo> a la fábrica. No crees runners, perfiles ni secretos nuevos.
1. Comprueba que la cuenta de agente puede leerlo y subir ramas.
2. Agrégalo a la lista de repositorios de los runners activos, sin quitar los que ya están
   y sin perder el registro de issues ya tomados.
3. Confirma la lista final de repositorios de cada runner.
No tomes ningún issue sin la etiqueta agent-ready.
```

## Paso 7: puerta de calidad mínima
Adáptala al lenguaje del proyecto; las exigencias no cambian. Los archivos para copiar y los comandos están en [Instala la puerta de calidad](../guides/quality-gate-setup.md).

1. **Protección:** `CODEOWNERS` deja al Líder humano como dueño de todo el repositorio (`*`) y nombra una por una las rutas críticas: `.github/`, `/tests/acceptance/`, la configuración de las pruebas (`conftest.py`, `pytest.ini`...) y los scripts de verificación. `main` exige CI en verde, revisión del dueño y al menos una aprobación, que se anula cuando llegan commits nuevos (ver [configuración mínima](../standards/01-repository-and-branches.md#configuración-mínima-en-github)).
2. **CI real:** las pruebas corren con los servicios que usa el producto (base de datos incluida). Una prueba saltada no cuenta como verde.
3. **De punta a punta:** la CI levanta el producto y prueba su recorrido principal. Lo que todavía no funciona va en una lista visible que solo cambia con aprobación del Líder humano.
4. **Despliegue:** solo desde `main`. Si hay un runner propio, aplica el bloqueo también en el servidor, porque el agente puede editar los workflows en su rama.
5. **Controles automáticos:** los de [`../standards/07-automated-controls.md`](../standards/07-automated-controls.md), exigidos en `main`.

Un ejemplo completo de especificación, su prueba protegida y su issue está en [`../examples/sample-work-package/`](../examples/sample-work-package/README.md).

## Listo cuando
- `scripts/check-repo.sh` no informa elementos faltantes, y cada aviso (`NOTICE`) está resuelto o explicado. El script no lee los rulesets: si el repositorio los usa, revisa los mismos puntos a mano.
- El piloto llegó como PR con la CI en verde.
