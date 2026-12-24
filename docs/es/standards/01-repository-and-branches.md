[English](../../../standards/01-repository-and-branches.md) | **Español**

# Repositorio, ramas y revisiones

**Herramienta:** Git, con repositorios en GitHub. Las mismas reglas aplican a otros hosts con funciones equivalentes.

## Reglas
1. **Un repositorio por sistema.** Privado por defecto para el código de producto.
2. **`main` siempre funciona** y es lo que se puede lanzar. Está protegida: nadie escribe en ella directamente.
3. **Una rama por tarea**, creada desde `main`, con un nombre corto: `feat/csv-importer`, `fix/status-indicator`, `docs/readme`. Los agentes de código pueden usar el nombre de rama que genera su herramienta.
4. **Pull request (PR) para integrar.** Todo cambio entra a `main` por un PR que:
   - dice qué hace y qué paquete de trabajo (WP-x) o ítem del backlog (BL-x) resuelve;
   - pasa las pruebas automáticas (CI en verde);
   - es revisado antes de aprobarse por alguien que no lo escribió (el Líder humano, o el Arquitecto IA / Revisor recomendando al Líder humano).
5. **PR pequeños.** Un PR hace una sola cosa. Un PR enorme se divide.
6. **Sin secretos en el repositorio** (ver [`04-security.md`](04-security.md)). Usa `.gitignore` desde el primer commit.
7. **Una etiqueta por versión publicada**: `v1.2.0` (ver [`02-commits-and-versions.md`](02-commits-and-versions.md)).

## Niveles de revisión
El Líder humano aprueba cada merge. **El nivel del cambio decide cuánto se revisa.**

| Nivel | Qué cambios | Qué hace el revisor | Qué recibe el Líder humano |
|---|---|---|---|
| **Rutinario** | Documentación que no cambia reglas; textos; pruebas nuevas que no tocan las de aceptación; actualización menor de dependencias (PATCH) | CI en verde y lista de archivos | Una línea: qué cambió |
| **Normal** | Funcionalidad ya especificada, sin tocar nada crítico | El checklist completo | Un resumen corto: qué hace, cómo se probó y qué riesgo queda |
| **Crítico** | Accesos y permisos; secretos; datos personales; dinero; migraciones o borrado de datos; CI y despliegue; pruebas de aceptación existentes; configuración de las pruebas; reglas que el proyecto marca como críticas | Lee completo el diff crítico y prueba al menos un error a propósito y un caso oculto. Lo hace una sesión que no escribió el cambio | Una explicación en lenguaje simple, qué pasa si falla y cómo volver atrás |

**Cómo se decide el nivel**
1. Lo decide **qué archivos toca** el cambio, no quién lo escribió ni su tamaño.
2. Si toca archivos de varios niveles, vale **el más alto**. Ante la duda, sube.
3. Las rutas críticas son las que aparecen por su nombre en `CODEOWNERS`. Todo lo que figure ahí es crítico, con tres excepciones: documentación que no cambie reglas, una prueba de aceptación nueva idéntica a la del issue, y la línea general `*`, que está para que cada merge necesite al Líder humano.
4. Quien escribe el cambio no puede bajarle el nivel.
5. El revisor dice el nivel al recomendar: "PR 12, rutinario, listo para aprobar".

## Configuración mínima en GitHub
- Protección de la rama `main`: exigir PR, exigir que pasen los checks de CI (ver [`07-automated-controls.md`](07-automated-controls.md)), exigir revisión del dueño del código, exigir al menos una aprobación y anular las aprobaciones cuando se suben commits nuevos.
- **El Líder humano es dueño de todo.** `CODEOWNERS` empieza con `* @human-lead`, y ninguna cuenta de agente es dueña. Sin esa línea, la revisión del dueño solo cubre las rutas de la lista, y una cuenta de agente con permiso Write podría fusionar su propio PR en el resto. La protección no tiene excepciones para cuentas de agentes.
- Sin merge automático para los pull requests de agentes.
- Alertas de Dependabot y escaneo de secretos activados cuando el plan de GitHub los incluye.
- Una plantilla de PR con: qué hace, cómo se probó, qué falta.
