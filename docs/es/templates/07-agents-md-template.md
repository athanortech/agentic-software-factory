# Plantilla de AGENTS.md (o CLAUDE.md) para el repositorio de un proyecto

> Cópiala como `AGENTS.md` en la raíz del repositorio. La mayoría de los agentes de código leen `AGENTS.md`; Claude Code lee `CLAUDE.md`, así que puedes mantener `CLAUDE.md` como copia o como un puntero corto a `AGENTS.md`. Mantenlo corto (menos de 200 líneas es un buen límite).
>
> Estos archivos son contexto para el agente. No son reglas que se hagan cumplir solas. Todo lo que deba cumplirse pase lo que pase va en una prueba, un check de CI, CODEOWNERS o la protección de ramas.

```markdown
# <Proyecto>

## Antes de empezar
- El diseño manda. Lee `docs/DECISIONS.md` y la especificación en `docs/specification/`.
- No inventes: si algo no está especificado, detente y escríbelo como pregunta en el PR.
- Sigue el paquete de trabajo y el issue que recibiste. Trabaja solo dentro de su alcance.

## Cómo se trabaja aquí
- Una rama por tarea desde `main`; los cambios se integran mediante un pull request.
- Los mensajes de commit siguen Conventional Commits (feat:, fix:, docs:...).
- Toda funcionalidad nueva viene con pruebas automáticas.
- Nunca guardes secretos (claves, tokens, contraseñas) en el repositorio.
- Nunca subas datos personales reales. Los datos de prueba son sintéticos y están marcados como tales.

## Rutas protegidas
- `tests/acceptance/`, `.github/`, `scripts/` y la configuración de las pruebas
  (`conftest.py`, `pytest.ini`...) tienen como dueño al Líder humano.
- No modifiques pruebas de aceptación existentes. Si crees que una está mal, dilo en el PR.

## Reglas críticas
<Reglas que nunca deben romperse, por ID, por ejemplo:>
- R-004: <texto corto>
- R-011: <texto corto>

## Datos que nunca se deben escribir
<Por ejemplo: nombres reales, números de identificación nacional, correos electrónicos, credenciales.>

## Comandos
- Instalar: <comando>
- Probar: <comando>
- Ejecutar en local: <comando>
- Verificación completa: <comando>

## Al terminar un paquete de trabajo
- Ejecuta las pruebas y revisa la Definición de terminado.
- Actualiza CHANGELOG.md.
- Informa qué hiciste, qué quedó pendiente y qué decisiones faltan.
```
