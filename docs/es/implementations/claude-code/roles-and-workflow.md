[English](../../../../implementations/claude-code/roles-and-workflow.md) | **Español**

# Perfil de referencia: trabajar con Claude, roles y flujo

> Perfil específico de herramienta. Los roles genéricos se asignan así: el Líder humano es la persona dueña del proyecto; Claude en claude.ai actúa como Arquitecto IA en las etapas 1 a 6; Claude Code actúa como constructor (Agente de código) en las etapas 7 a 9. Cuando se usa la fábrica, Claude Code pasa al rol de Arquitecto IA / Revisor y OpenHands escribe el código (ver [`../claude-openhands-github/`](../claude-openhands-github/README.md)).

## Quién hace qué
| Quién | Hace | No hace |
|---|---|---|
| **Líder humano** | Decide qué se construye, aprueba cada etapa, prioriza y acepta el resultado | Programar; resolver detalles técnicos que Claude puede proponer |
| **Claude en claude.ai** (proyecto del sistema) | Diseña: visión, requisitos, prueba funcional, especificación, plan; investiga y verifica datos; mantiene `DECISIONS.md` | Construir el código; decidir por el Líder humano |
| **Claude Code** | Construye: código, pruebas, despliegue, según los paquetes de trabajo | Cambiar el diseño por su cuenta; inventar reglas que no están especificadas |

## Flujo normal
1. Diseño en claude.ai (etapas 1 a 6), escrito en la carpeta de diseño del proyecto.
2. Checklist [Listo para construir](../../checklists/ready-to-build.md).
3. Claude Code recibe un paquete de trabajo (WP-x) con la especificación.
4. Claude Code construye, prueba y abre un PR con un informe.
5. Revisión con la [Definición de terminado](../../checklists/definition-of-done.md). Se aprueba o se devuelve.
6. Si apareció algo no especificado: volver a claude.ai, decidir, actualizar la especificación y recién después construir.

### Qué cuenta abre los pull requests
Dale a Claude Code su propia cuenta de GitHub, con permiso Write y fuera de `CODEOWNERS`. GitHub no deja que nadie apruebe su propio PR: si Claude Code lo abre con la cuenta del Líder humano, la revisión obligatoria bloquea el merge. Con una cuenta aparte, aprueba el Líder humano y nunca Claude Code.

## Dónde vive la memoria de cada uno
| Herramienta | Qué recuerda | Dónde |
|---|---|---|
| Proyecto de claude.ai | Los documentos del proyecto y lo aprendido en ese proyecto | El proyecto de claude.ai y la carpeta de diseño |
| Claude Code | Las instrucciones del repositorio | `CLAUDE.md` en la raíz del repositorio (se carga en cada sesión). Para reglas personales que aplican a todos los proyectos: `~/.claude/CLAUDE.md` |
| Ambos | El método | Este repositorio |

Según la documentación de Claude Code, un `CLAUDE.md` puede importar otros archivos con `@ruta/al/archivo` (si la ruta tiene espacios, cada espacio se escribe como `\ `), y conviene mantener cada `CLAUDE.md` bajo 200 líneas. Estos archivos son contexto, no reglas obligatorias: para bloquear acciones se usan hooks, y para garantizar resultados se usan pruebas, CI y protección de ramas.

### Conectar el método con Claude Code (recomendado)
En `~/.claude/CLAUDE.md`, agrega una línea que importe el resumen del método desde tu copia local de este repositorio:
```
@<ruta-a-tu-clon>/agentic-software-factory/docs/es/METHOD.md
```
Así, cada sesión de Claude Code, en cualquier repositorio, empieza leyendo el resumen de una página. No importes el README: es más largo y gastaría contexto en cada sesión.
