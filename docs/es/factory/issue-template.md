[English](../../../factory/issue-template.md) | **Español**

# Plantilla: issue para el Agente de código

> Se copia en el cuerpo de un issue con la etiqueta que usa la fábrica para tomar encargos (por ejemplo `agent-ready`). El Agente de código no ve la conversación de diseño ni la carpeta de diseño: **todo lo que necesita debe estar en el issue o en el repo.**

```
## Paquete
WP-<n>: <nombre>. Lee AGENTS.md antes de empezar.

## Qué hay que lograr
<2 a 4 líneas en lenguaje simple: el resultado visible, no la implementación.>

## Reglas que implementa
<IDs y texto corto de cada regla, copiados de la especificación: R-xxx ...>

## Prueba de aceptación
Crea tests/acceptance/test_wp_<n>.<ext> con **exactamente** este contenido.
Hoy falla; el encargo termina cuando pasa sin modificarla y la CI queda en
verde. Si crees que está mal, dilo en el PR; no la cambies.
<código completo de la prueba>

## Archivos que puedes tocar
<lista de rutas o módulos, más README.md y CHANGELOG.md>

## Fuera del alcance (no tocar)
<lista: otros módulos, migraciones existentes, pruebas de aceptación existentes, configuración de las pruebas (conftest.py, pytest.ini...), CI>

## Prohibido
- Dejar funciones vacías, stubs o TODO en lo que pide este WP.
- Hacer que una prueba pase inyectando el resultado o simulando con mocks el código bajo prueba.
- Saltar, desactivar o borrar pruebas.
- Decidir algo que no esté especificado: si falta algo, escríbelo como pregunta en el PR.
- Escribir datos personales o secretos (ver AGENTS.md).

## Entrega
Un PR con: qué hiciste, la salida del comando de verificación del repositorio,
qué quedó pendiente y las preguntas que tengas.
```

**Notas para el revisor:**
- No fijes un nombre de rama en el issue: la fábrica usa el suyo (por ejemplo `agent/issue-<n>`), y pedirle otro la confunde.
- Para ordenar encargos, agrega `Depends on: #<n>` en el cuerpo: la fábrica espera a que ese issue esté cerrado.
- La única puerta para que la fábrica tome un issue es la etiqueta de encargo. Las etiquetas de triaje (`ready-for-dev`, `priority:*`) solo ordenan la cola.
